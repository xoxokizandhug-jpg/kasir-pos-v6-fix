<?php

use App\Http\Controllers\ProductController;
use App\Http\Controllers\TransactionController;
use Illuminate\Support\Facades\Route;

use App\Http\Controllers\UserController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\ReportController;
use App\Http\Controllers\ExpenseController;
use App\Http\Controllers\SettingController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\PaymentMethodController;
use App\Http\Controllers\InventoryController;
use App\Http\Controllers\MenuAccessController;
use App\Http\Controllers\ActivityLogController;
use App\Http\Controllers\BackupController;

Route::get('/', function () {
    return redirect()->route('login');
});

Route::get('/login', [AuthController::class, 'showLogin'])->name('login');
Route::post('/login', [AuthController::class, 'login'])->name('login.perform');
Route::post('/logout', [AuthController::class, 'logout'])->name('logout');

Route::middleware(['auth', 'admin'])->group(function () {
    // User Trash Routes
    Route::get('users/trash', [UserController::class, 'trash'])->name('users.trash')->middleware('auth'); 
    // Note: Middleware auth is redundant but safe. Role check is in controller.
    
    Route::post('users/{id}/restore', [UserController::class, 'restore'])->name('users.restore');
    Route::delete('users/{id}/force-delete', [UserController::class, 'forceDelete'])->name('users.force_delete');

    Route::resource('users', UserController::class);
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');
    Route::resource('expenses', ExpenseController::class);

    Route::get('/settings', [SettingController::class, 'index'])->name('settings.index');
    Route::post('/settings', [SettingController::class, 'update'])->name('settings.update');

    Route::get('/menu-access', [MenuAccessController::class, 'index'])->name('menu_access.index');
    Route::post('/menu-access', [MenuAccessController::class, 'update'])->name('menu_access.update');
    Route::get('/activity-logs', [ActivityLogController::class, 'index'])->name('activity_logs.index');
});

Route::middleware(['auth', 'superadmin'])->group(function () {
    Route::get('/backup/sql', [BackupController::class, 'downloadSql'])->name('backup.sql');
});

Route::middleware(['auth'])->group(function () {
    Route::resource('categories', CategoryController::class);
    Route::resource('payment_methods', PaymentMethodController::class)->parameters([
        'payment_methods' => 'payment_method'
    ]);
    Route::get('/inventory', [InventoryController::class, 'index'])->name('inventory.index');
    Route::get('/inventory/create', [InventoryController::class, 'create'])->name('inventory.create');
    Route::post('/inventory', [InventoryController::class, 'store'])->name('inventory.store');
});

Route::middleware(['auth', 'can_view_reports'])->group(function () {
    Route::get('/reports', [ReportController::class, 'index'])->name('reports.index');
    Route::get('/reports/print', [ReportController::class, 'salesPrint'])->name('reports.print');
    Route::get('/reports/pdf', [ReportController::class, 'salesPdf'])->name('reports.pdf');
    Route::get('/reports/excel', [ReportController::class, 'salesExcel'])->name('reports.excel');
    Route::get('/profit', [ReportController::class, 'profit'])->name('profit.index');
    Route::get('/profit/print', [ReportController::class, 'profitPrint'])->name('profit.print');
    Route::get('/profit/pdf', [ReportController::class, 'profitPdf'])->name('profit.pdf');
    Route::get('/profit/excel', [ReportController::class, 'profitExcel'])->name('profit.excel');
    Route::get('/financial', [ReportController::class, 'financialIndex'])->name('financial.index');
    Route::get('/financial/print', [ReportController::class, 'financialPrint'])->name('financial.print');
    Route::get('/financial/pdf', [ReportController::class, 'financialPdf'])->name('financial.pdf');
    Route::get('/financial/excel', [ReportController::class, 'financialExcel'])->name('financial.excel');
    Route::get('/warehouse', [ProductController::class, 'index'])->name('warehouse.index');
});

Route::match(['get', 'post'], 'products/print-barcodes', [ProductController::class, 'printBarcodes'])->name('products.print_barcodes')->middleware(['auth']);
Route::get('products/{product}/print-barcode', [ProductController::class, 'printBarcode'])->name('products.print_barcode')->middleware(['auth']);

// Product Trash Routes (Must be before resource)
Route::get('products/trash', [ProductController::class, 'trash'])->name('products.trash')->middleware(['auth']);
Route::post('products/{id}/restore', [ProductController::class, 'restore'])->name('products.restore')->middleware(['auth']);
Route::delete('products/{id}/force-delete', [ProductController::class, 'forceDelete'])->name('products.force_delete')->middleware(['auth']);

Route::resource('products', ProductController::class)->middleware(['auth']);

Route::middleware(['auth'])->group(function () {
    Route::get('/my-logs', [ActivityLogController::class, 'myLogs'])->name('activity_logs.my');
    // If user is not admin, they might still need dashboard access or redirect to POS
    Route::get('/dashboard-staff', [DashboardController::class, 'index'])->name('dashboard.staff');
});

Route::middleware(['auth', 'can_access_pos'])->group(function () {
    Route::get('/pos', [TransactionController::class, 'index'])->name('pos.index');
    Route::get('/pos/search', [TransactionController::class, 'search'])->name('pos.search');
    Route::post('/pos/verify-void', [TransactionController::class, 'verifyVoid'])->name('pos.verifyVoid');
    Route::post('/pos/store', [TransactionController::class, 'store'])->name('pos.store');
    
    Route::post('/pos/products/quick-store', [ProductController::class, 'quickStore'])->name('pos.quickStore');
});

Route::middleware(['auth'])->group(function () {
    Route::get('/transactions/history', [TransactionController::class, 'history'])->name('transactions.history');
    Route::get('/transactions/{transaction}/print', [TransactionController::class, 'print'])->name('pos.print');
    Route::get('/transactions/report/print', [TransactionController::class, 'reportPrint'])->name('transactions.report.print');
    Route::get('/transactions/report/pdf', [TransactionController::class, 'reportPdf'])->name('transactions.report.pdf');
    Route::get('/transactions/report/excel', [TransactionController::class, 'reportExcel'])->name('transactions.report.excel');
});
