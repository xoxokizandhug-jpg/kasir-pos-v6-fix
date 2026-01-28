<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('transactions', function (Blueprint $table) {
            if (!Schema::hasColumn('transactions', 'pay_amount')) {
                $table->integer('pay_amount')->default(0)->after('total_amount');
            }
            if (!Schema::hasColumn('transactions', 'change_amount')) {
                $table->integer('change_amount')->default(0)->after('pay_amount');
            }
        });
    }

    public function down(): void
    {
        Schema::table('transactions', function (Blueprint $table) {
            if (Schema::hasColumn('transactions', 'change_amount')) {
                $table->dropColumn('change_amount');
            }
            if (Schema::hasColumn('transactions', 'pay_amount')) {
                $table->dropColumn('pay_amount');
            }
        });
    }
};
