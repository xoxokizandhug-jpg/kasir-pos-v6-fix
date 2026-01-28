<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Transaction;
use App\Models\Product;
use App\Models\User;

class DashboardController extends Controller
{
    public function index()
    {
        $todayTransactions = Transaction::whereDate('created_at', today())->count();
        $todayRevenue = Transaction::whereDate('created_at', today())->sum('total_amount');
        $totalProducts = Product::count();
        $totalUsers = User::count();

        return view('dashboard.index', compact('todayTransactions', 'todayRevenue', 'totalProducts', 'totalUsers'));
    }
}
