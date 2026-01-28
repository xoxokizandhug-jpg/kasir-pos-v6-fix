<?php

namespace App\Http\Controllers;

use App\Models\Transaction;
use App\Models\Expense;
use Illuminate\Http\Request;
use Carbon\Carbon;

class ReportController extends Controller
{
    private function getSalesData(Request $request)
    {
        $startDate = $request->input('start_date', Carbon::now()->startOfMonth()->toDateString());
        $endDate = $request->input('end_date', Carbon::now()->endOfMonth()->toDateString());
        $year = $request->input('year', Carbon::now()->year);
        $resolution = $request->input('resolution', 'day'); // day|week|month
        $days = (int) $request->input('days', 0);

        if ($days > 0) {
            $endDate = Carbon::now()->toDateString();
            $startDate = Carbon::now()->subDays($days - 1)->toDateString();
        }

        $transactions = Transaction::whereBetween('created_at', [
            $startDate . ' 00:00:00',
            $endDate . ' 23:59:59'
        ])->latest()->get();

        $totalRevenue = $transactions->sum('total_amount');
        $totalTransactions = $transactions->count();

        if ($resolution === 'week') {
            $weekly = [];
            foreach ($transactions as $t) {
                $weekStart = Carbon::parse($t->created_at)->startOfWeek(Carbon::MONDAY)->format('Y-m-d');
                if (!isset($weekly[$weekStart])) $weekly[$weekStart] = 0;
                $weekly[$weekStart] += $t->total_amount;
            }
            ksort($weekly);
            $chartDates = array_keys($weekly);
            $chartTotals = array_values($weekly);
        } elseif ($resolution === 'month') {
            $monthly = [];
            foreach ($transactions as $t) {
                $monthKey = Carbon::parse($t->created_at)->format('Y-m');
                if (!isset($monthly[$monthKey])) $monthly[$monthKey] = 0;
                $monthly[$monthKey] += $t->total_amount;
            }
            ksort($monthly);
            $chartDates = array_keys($monthly);
            $chartTotals = array_values($monthly);
        } else {
            $dailyStats = $transactions->groupBy(function($date) {
                return Carbon::parse($date->created_at)->format('Y-m-d');
            })->map(function ($row) {
                return $row->sum('total_amount');
            });
            $chartDates = $dailyStats->keys()->toArray();
            $chartTotals = $dailyStats->values()->toArray();
        }

        $months = [];
        $monthlyTotals = [];
        for ($m = 1; $m <= 12; $m++) {
            $months[] = Carbon::createFromDate($year, $m, 1)->locale('id')->isoFormat('MMM');
            $monthStart = Carbon::createFromDate($year, $m, 1)->startOfMonth();
            $monthEnd = Carbon::createFromDate($year, $m, 1)->endOfMonth();
            $sum = Transaction::whereBetween('created_at', [$monthStart, $monthEnd])->sum('total_amount');
            $monthlyTotals[] = $sum;
        }

        return compact(
            'transactions',
            'startDate',
            'endDate',
            'year',
            'resolution',
            'days',
            'totalRevenue',
            'totalTransactions',
            'chartDates',
            'chartTotals',
            'months',
            'monthlyTotals'
        );
    }
    public function index(Request $request)
    {
        $data = $this->getSalesData($request);
        return view('reports.index', $data);
    }
    
    public function profit(Request $request)
    {
        $startDate = $request->input('start_date', Carbon::now()->startOfMonth()->toDateString());
        $endDate = $request->input('end_date', Carbon::now()->endOfMonth()->toDateString());

        // 1. Calculate Revenue (Omset)
        $transactions = Transaction::with('items.product')->whereBetween('created_at', [
            $startDate . ' 00:00:00',
            $endDate . ' 23:59:59'
        ])->get();

        $totalRevenue = $transactions->sum('total_amount');

        // 2. Calculate COGS (Modal)
        // We need to sum (quantity * product->buy_price) for all items in these transactions
        $totalCOGS = 0;
        foreach ($transactions as $trx) {
            foreach ($trx->items as $item) {
                // If buy_price is 0 (old data), fallback to current product buy_price
                $buyPrice = $item->buy_price;
                if ($buyPrice == 0 && $item->product) {
                    $buyPrice = $item->product->buy_price;
                }
                $totalCOGS += ($item->quantity * $buyPrice);
            }
        }

        // 3. Calculate Expenses (Biaya Operasional)
        $totalExpenses = Expense::whereBetween('date', [$startDate, $endDate])->sum('amount');

        // 4. Net Profit
        $netProfit = $totalRevenue - $totalCOGS - $totalExpenses;

        return view('profit.index', compact(
            'startDate', 
            'endDate', 
            'totalRevenue', 
            'totalCOGS', 
            'totalExpenses', 
            'netProfit'
        ));
    }

    public function profitPrint(Request $request)
    {
        $startDate = $request->input('start_date', Carbon::now()->startOfMonth()->toDateString());
        $endDate = $request->input('end_date', Carbon::now()->endOfMonth()->toDateString());

        $transactions = Transaction::with('items.product')->whereBetween('created_at', [
            $startDate . ' 00:00:00',
            $endDate . ' 23:59:59'
        ])->get();

        $totalRevenue = $transactions->sum('total_amount');
        $totalCOGS = 0;
        foreach ($transactions as $trx) {
            foreach ($trx->items as $item) {
                $buyPrice = $item->buy_price ?: ($item->product->buy_price ?? 0);
                $totalCOGS += ($item->quantity * $buyPrice);
            }
        }
        $totalExpenses = \App\Models\Expense::whereBetween('date', [$startDate, $endDate])->sum('amount');
        $netProfit = $totalRevenue - $totalCOGS - $totalExpenses;

        return view('profit.print', compact('totalRevenue','totalCOGS','totalExpenses','netProfit'));
    }

    public function profitPdf(Request $request)
    {
        $startDate = $request->input('start_date', Carbon::now()->startOfMonth()->toDateString());
        $endDate = $request->input('end_date', Carbon::now()->endOfMonth()->toDateString());

        $transactions = Transaction::with('items.product')->whereBetween('created_at', [
            $startDate . ' 00:00:00',
            $endDate . ' 23:59:59'
        ])->get();

        $totalRevenue = $transactions->sum('total_amount');
        $totalCOGS = 0;
        foreach ($transactions as $trx) {
            foreach ($trx->items as $item) {
                $buyPrice = $item->buy_price ?: ($item->product->buy_price ?? 0);
                $totalCOGS += ($item->quantity * $buyPrice);
            }
        }
        $totalExpenses = \App\Models\Expense::whereBetween('date', [$startDate, $endDate])->sum('amount');
        $netProfit = $totalRevenue - $totalCOGS - $totalExpenses;

        $pdf = \Barryvdh\DomPDF\Facade\Pdf::loadView('profit.pdf', compact('totalRevenue','totalCOGS','totalExpenses','netProfit'));
        return $pdf->download('laporan-keuangan-bar.pdf');
    }

    public function profitExcel(Request $request)
    {
        $startDate = $request->input('start_date', Carbon::now()->startOfMonth()->toDateString());
        $endDate = $request->input('end_date', Carbon::now()->endOfMonth()->toDateString());

        $transactions = Transaction::with('items.product')->whereBetween('created_at', [
            $startDate . ' 00:00:00',
            $endDate . ' 23:59:59'
        ])->get();

        $totalRevenue = $transactions->sum('total_amount');
        $totalCOGS = 0;
        foreach ($transactions as $trx) {
            foreach ($trx->items as $item) {
                $buyPrice = $item->buy_price ?: ($item->product->buy_price ?? 0);
                $totalCOGS += ($item->quantity * $buyPrice);
            }
        }
        $totalExpenses = \App\Models\Expense::whereBetween('date', [$startDate, $endDate])->sum('amount');
        $netProfit = $totalRevenue - $totalCOGS - $totalExpenses;

        $html = view('profit.excel', compact('totalRevenue','totalCOGS','totalExpenses','netProfit'))->render();
        $filename = "laporan-keuangan-bar.xls";
        return response($html, 200, [
            'Content-Type' => 'application/vnd.ms-excel; charset=UTF-8',
            'Content-Disposition' => "attachment; filename={$filename}",
        ]);
    }

    public function salesPrint(Request $request)
    {
        $data = $this->getSalesData($request);
        return view('reports.print', $data);
    }

    public function salesPdf(Request $request)
    {
        $data = $this->getSalesData($request);
        $pdf = \Barryvdh\DomPDF\Facade\Pdf::loadView('reports.pdf', $data);
        return $pdf->download('laporan-penjualan.pdf');
    }

    public function salesExcel(Request $request)
    {
        $data = $this->getSalesData($request);
        $html = view('reports.excel', $data)->render();
        $filename = "laporan-penjualan.xls";
        return response($html, 200, [
            'Content-Type' => 'application/vnd.ms-excel; charset=UTF-8',
            'Content-Disposition' => "attachment; filename={$filename}",
        ]);
    }

    private function getFinancialData(Request $request)
    {
        $startDate = $request->input('start_date', Carbon::now()->startOfMonth()->toDateString());
        $endDate = $request->input('end_date', Carbon::now()->endOfMonth()->toDateString());
        $resolution = $request->input('resolution', 'day');
        $days = (int) $request->input('days', 0);

        if ($days > 0) {
            $endDate = Carbon::now()->toDateString();
            $startDate = Carbon::now()->subDays($days - 1)->toDateString();
        }

        $transactions = Transaction::with('items.product')->whereBetween('created_at', [
            $startDate . ' 00:00:00',
            $endDate . ' 23:59:59'
        ])->get();

        $totalRevenue = $transactions->sum('total_amount');
        $totalTransactions = $transactions->count();

        // Calculate COGS
        $totalCOGS = 0;
        foreach ($transactions as $trx) {
            foreach ($trx->items as $item) {
                $buyPrice = $item->buy_price;
                if ($buyPrice == 0 && $item->product) {
                    $buyPrice = $item->product->buy_price;
                }
                $totalCOGS += ($item->quantity * $buyPrice);
            }
        }

        // Calculate Expenses
        $totalExpenses = Expense::whereBetween('date', [$startDate, $endDate])->sum('amount');
        $netProfit = $totalRevenue - $totalCOGS - $totalExpenses;

        // Group data by resolution
        $financialData = [];
        $chartPeriods = [];
        $chartRevenues = [];
        $chartProfits = [];
        $chartCOGS = [];

        if ($resolution === 'year') {
            $yearlyData = [];
            foreach ($transactions as $t) {
                $yearKey = Carbon::parse($t->created_at)->format('Y');
                
                if (!isset($yearlyData[$yearKey])) {
                    $yearlyData[$yearKey] = [
                        'revenue' => 0,
                        'cogs' => 0,
                        'transaction_count' => 0,
                        'year_start' => Carbon::parse($t->created_at)->startOfYear()->toDateString(),
                        'year_end' => Carbon::parse($t->created_at)->endOfYear()->toDateString()
                    ];
                }
                
                $yearlyData[$yearKey]['revenue'] += $t->total_amount;
                $yearlyData[$yearKey]['transaction_count']++;
                
                foreach ($t->items as $item) {
                    $buyPrice = $item->buy_price ?: ($item->product->buy_price ?? 0);
                    $yearlyData[$yearKey]['cogs'] += ($item->quantity * $buyPrice);
                }
            }

            foreach ($yearlyData as $year => $data) {
                $expenses = Expense::whereBetween('date', [$data['year_start'], $data['year_end']])->sum('amount');
                $grossProfit = $data['revenue'] - $data['cogs'];
                $netProfit = $grossProfit - $expenses;
                
                $financialData[] = [
                    'period' => 'Tahun ' . $year,
                    'transaction_count' => $data['transaction_count'],
                    'revenue' => $data['revenue'],
                    'cogs' => $data['cogs'],
                    'gross_profit' => $grossProfit,
                    'expenses' => $expenses,
                    'net_profit' => $netProfit
                ];
                
                $chartPeriods[] = 'Tahun ' . $year;
                $chartRevenues[] = $data['revenue'];
                $chartProfits[] = $netProfit;
                $chartCOGS[] = $data['cogs'];
            }
        } elseif ($resolution === 'month') {
            $monthlyData = [];
            foreach ($transactions as $t) {
                $monthKey = Carbon::parse($t->created_at)->format('Y-m');
                $monthName = Carbon::parse($t->created_at)->locale('id')->isoFormat('MMMM Y');
                
                if (!isset($monthlyData[$monthKey])) {
                    $monthlyData[$monthKey] = [
                        'revenue' => 0,
                        'cogs' => 0,
                        'transaction_count' => 0,
                        'month_start' => Carbon::parse($t->created_at)->startOfMonth()->toDateString(),
                        'month_end' => Carbon::parse($t->created_at)->endOfMonth()->toDateString(),
                        'month_name' => $monthName
                    ];
                }
                
                $monthlyData[$monthKey]['revenue'] += $t->total_amount;
                $monthlyData[$monthKey]['transaction_count']++;
                
                foreach ($t->items as $item) {
                    $buyPrice = $item->buy_price ?: ($item->product->buy_price ?? 0);
                    $monthlyData[$monthKey]['cogs'] += ($item->quantity * $buyPrice);
                }
            }

            foreach ($monthlyData as $period => $data) {
                $expenses = Expense::whereBetween('date', [$data['month_start'], $data['month_end']])->sum('amount');
                $grossProfit = $data['revenue'] - $data['cogs'];
                $netProfit = $grossProfit - $expenses;
                
                $financialData[] = [
                    'period' => $data['month_name'],
                    'transaction_count' => $data['transaction_count'],
                    'revenue' => $data['revenue'],
                    'cogs' => $data['cogs'],
                    'gross_profit' => $grossProfit,
                    'expenses' => $expenses,
                    'net_profit' => $netProfit
                ];
                
                $chartPeriods[] = $data['month_name'];
                $chartRevenues[] = $data['revenue'];
                $chartProfits[] = $netProfit;
                $chartCOGS[] = $data['cogs'];
            }
        } elseif ($resolution === 'week') {
            $weeklyData = [];
            foreach ($transactions as $t) {
                $weekStart = Carbon::parse($t->created_at)->startOfWeek(Carbon::MONDAY)->format('Y-m-d');
                $weekEnd = Carbon::parse($t->created_at)->endOfWeek(Carbon::SUNDAY)->format('Y-m-d');
                $weekKey = $weekStart . ' s/d ' . $weekEnd;
                
                if (!isset($weeklyData[$weekKey])) {
                    $weeklyData[$weekKey] = [
                        'revenue' => 0,
                        'cogs' => 0,
                        'transaction_count' => 0,
                        'start_date' => $weekStart,
                        'end_date' => $weekEnd
                    ];
                }
                
                $weeklyData[$weekKey]['revenue'] += $t->total_amount;
                $weeklyData[$weekKey]['transaction_count']++;
                
                foreach ($t->items as $item) {
                    $buyPrice = $item->buy_price ?: ($item->product->buy_price ?? 0);
                    $weeklyData[$weekKey]['cogs'] += ($item->quantity * $buyPrice);
                }
            }

            foreach ($weeklyData as $period => $data) {
                $expenses = Expense::whereBetween('date', [$data['start_date'], $data['end_date']])->sum('amount');
                $grossProfit = $data['revenue'] - $data['cogs'];
                $netProfit = $grossProfit - $expenses;
                
                $financialData[] = [
                    'period' => $period,
                    'transaction_count' => $data['transaction_count'],
                    'revenue' => $data['revenue'],
                    'cogs' => $data['cogs'],
                    'gross_profit' => $grossProfit,
                    'expenses' => $expenses,
                    'net_profit' => $netProfit
                ];
                
                $chartPeriods[] = $period;
                $chartRevenues[] = $data['revenue'];
                $chartProfits[] = $netProfit;
                $chartCOGS[] = $data['cogs'];
            }
        } else {
            $dailyData = $transactions->groupBy(function($date) {
                return Carbon::parse($date->created_at)->format('Y-m-d');
            });

            foreach ($dailyData as $date => $dayTransactions) {
                $revenue = $dayTransactions->sum('total_amount');
                $transactionCount = $dayTransactions->count();
                $cogs = 0;
                
                foreach ($dayTransactions as $trx) {
                    foreach ($trx->items as $item) {
                        $buyPrice = $item->buy_price ?: ($item->product->buy_price ?? 0);
                        $cogs += ($item->quantity * $buyPrice);
                    }
                }
                
                $expenses = Expense::whereDate('date', $date)->sum('amount');
                $grossProfit = $revenue - $cogs;
                $netProfit = $grossProfit - $expenses;
                
                $dateFormatted = Carbon::parse($date)->format('d M Y');
                
                $financialData[] = [
                    'period' => $dateFormatted,
                    'transaction_count' => $transactionCount,
                    'revenue' => $revenue,
                    'cogs' => $cogs,
                    'gross_profit' => $grossProfit,
                    'expenses' => $expenses,
                    'net_profit' => $netProfit
                ];
                
                $chartPeriods[] = $dateFormatted;
                $chartRevenues[] = $revenue;
                $chartProfits[] = $netProfit;
                $chartCOGS[] = $cogs;
            }
        }

        return compact(
            'startDate',
            'endDate',
            'resolution',
            'days',
            'totalRevenue',
            'totalCOGS',
            'totalExpenses',
            'netProfit',
            'totalTransactions',
            'financialData',
            'chartPeriods',
            'chartRevenues',
            'chartProfits',
            'chartCOGS'
        );
    }

    public function financialIndex(Request $request)
    {
        $data = $this->getFinancialData($request);
        return view('financial.index', $data);
    }

    public function financialPrint(Request $request)
    {
        $data = $this->getFinancialData($request);
        return view('financial.print', $data);
    }

    public function financialPdf(Request $request)
    {
        $data = $this->getFinancialData($request);
        $pdf = \Barryvdh\DomPDF\Facade\Pdf::loadView('financial.pdf', $data);
        return $pdf->download('laporan-keuangan.pdf');
    }

    public function financialExcel(Request $request)
    {
        $data = $this->getFinancialData($request);
        $html = view('financial.excel', $data)->render();
        $filename = "laporan-keuangan.xls";
        return response($html, 200, [
            'Content-Type' => 'application/vnd.ms-excel; charset=UTF-8',
            'Content-Disposition' => "attachment; filename={$filename}",
        ]);
    }
}
