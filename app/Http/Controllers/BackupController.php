<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Symfony\Component\HttpFoundation\StreamedResponse;

class BackupController extends Controller
{
    public function downloadSql(Request $request)
    {
        $driver = DB::connection()->getDriverName();
        $database = config('database.connections.' . $driver . '.database');
        $filename = 'backup-' . date('Ymd-His') . '.sql';
        $path = 'backups/' . $filename;

        $sql = $this->generateSqlDump($driver, $database);

        Storage::disk('local')->makeDirectory('backups');
        Storage::disk('local')->put($path, $sql);
        $fullPath = Storage::disk('local')->path($path);

        return response()->download($fullPath, $filename)->deleteFileAfterSend(true);
    }

    private function generateSqlDump(string $driver, ?string $database): string
    {
        $header = "-- Database Backup\n"
            . "-- Driver: {$driver}\n"
            . "-- Generated at: " . date('c') . "\n\n";

        if (in_array($driver, ['mysql', 'mariadb'])) {
            return $header . $this->dumpMysql();
        }

        if ($driver === 'sqlite') {
            return $header . $this->dumpSqlite();
        }

        throw new \RuntimeException('Unsupported database driver for SQL backup: ' . $driver);
    }

    private function dumpMysql(): string
    {
        $pdo = DB::getPdo();
        $tables = [];
        $stmt = $pdo->query('SHOW TABLES');
        while ($row = $stmt->fetch(\PDO::FETCH_NUM)) {
            $tables[] = $row[0];
        }

        $output = "SET NAMES utf8mb4;\nSET FOREIGN_KEY_CHECKS=0;\n\n";

        foreach ($tables as $table) {
            $createStmt = DB::select("SHOW CREATE TABLE `{$table}`");
            $createSql = $createStmt[0]->{'Create Table'};
            $output .= "DROP TABLE IF EXISTS `{$table}`;\n{$createSql};\n\n";

            $rows = DB::table($table)->get();
            if ($rows->isEmpty()) {
                continue;
            }

            $columns = array_keys((array) $rows->first());
            $colList = implode('`, `', $columns);
            $output .= "INSERT INTO `{$table}` (`{$colList}`) VALUES\n";

            $rowSqls = [];
            foreach ($rows as $row) {
                $values = [];
                foreach ($columns as $col) {
                    $values[] = $this->sqlValue((array) $row, $col);
                }
                $rowSqls[] = '(' . implode(', ', $values) . ')';
            }
            $output .= implode(",\n", $rowSqls) . ";\n\n";
        }

        $output .= "SET FOREIGN_KEY_CHECKS=1;\n";
        return $output;
    }

    private function dumpSqlite(): string
    {
        $pdo = DB::getPdo();
        $output = "PRAGMA foreign_keys=OFF;\nBEGIN TRANSACTION;\n\n";

        $tables = DB::select("SELECT name, sql FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name");
        foreach ($tables as $tbl) {
            $table = $tbl->name;
            $createSql = $tbl->sql;
            if (!$createSql) {
                continue;
            }
            $output .= "DROP TABLE IF EXISTS \"{$table}\";\n{$createSql};\n\n";

            $rows = DB::table($table)->get();
            if ($rows->isEmpty()) {
                continue;
            }

            $columns = array_keys((array) $rows->first());
            $colList = implode('", "', $columns);
            $output .= "INSERT INTO \"{$table}\" (\"{$colList}\") VALUES\n";

            $rowSqls = [];
            foreach ($rows as $row) {
                $values = [];
                foreach ($columns as $col) {
                    $values[] = $this->sqlValue((array) $row, $col);
                }
                $rowSqls[] = '(' . implode(', ', $values) . ')';
            }
            $output .= implode(",\n", $rowSqls) . ";\n\n";
        }

        $output .= "COMMIT;\n";
        return $output;
    }

    private function sqlValue(array $row, string $col): string
    {
        $value = $row[$col] ?? null;
        if ($value === null) {
            return 'NULL';
        }
        if (is_bool($value)) {
            return $value ? '1' : '0';
        }
        if (is_numeric($value)) {
            return (string) $value;
        }
        $escaped = str_replace(["\\", "\0", "\n", "\r", "\x1a"], ["\\\\", "\\0", "\\n", "\\r", "\\Z"], (string) $value);
        $escaped = str_replace(["'", '"'], ["\\'", '\\"'], $escaped);
        return "'" . $escaped . "'";
    }
}
