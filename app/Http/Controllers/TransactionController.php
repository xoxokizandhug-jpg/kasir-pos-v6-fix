<?php

namespace App\Http\Controllers;

use App\Models\Product;
use App\Models\Transaction;
use App\Models\TransactionItem;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

use App\Models\User;
use Illuminate\Support\Facades\Hash;
use App\Models\StockMovement;
use App\Models\PaymentMethod;

class TransactionController extends Controller
{
    public function index()
    {
        // Get users who can authorize void (Superadmin, Admin, Leader Kasir)
        $supervisors = User::whereIn('role', [User::ROLE_SUPERADMIN, User::ROLE_ADMIN, User::ROLE_LEADER_KASIR])->get(['id', 'name']);
        $paymentMethods = PaymentMethod::where('is_active', true)->orderBy('name')->get();
        return view('pos.index', compact('supervisors', 'paymentMethods'));
    }

    public function verifyVoid(Request $request)
    {
        $request->validate([
            'user_id' => 'required|exists:users,id',
            'password' => 'required',
        ]);

        $user = User::find($request->user_id);

        if (!$user || !Hash::check($request->password, $user->password)) {
            return response()->json(['status' => 'error', 'message' => 'Password salah!'], 401);
        }

        // Check permission just in case
        if (!in_array($user->role, [User::ROLE_SUPERADMIN, User::ROLE_ADMIN, User::ROLE_LEADER_KASIR])) {
             return response()->json(['status' => 'error', 'message' => 'User tidak memiliki akses void!'], 403);
        }

        return response()->json(['status' => 'success']);
    }

    public function search(Request $request)
    {
        $query = $request->get('query');
        // Exact match for barcode
        $product = Product::where('barcode', $query)->first();
        
        if (!$product) {
             // Partial match for name
             $products = Product::where('name', 'like', "%{$query}%")->limit(10)->get();
             if ($products->count() > 0) {
                 return response()->json(['status' => 'multiple', 'data' => $products]);
             }
             return response()->json(['status' => 'not_found']);
        }

        return response()->json(['status' => 'success', 'data' => $product]);
    }

    public function store(Request $request)
    {
        $request->validate([
            'cart' => 'required|array',
            'total_amount' => 'required|numeric',
            'pay_amount' => 'required|numeric',
            'payment_method' => 'required',
        ]);

        try {
            $outOfStock = [];
            $transaction = DB::transaction(function () use ($request, &$outOfStock) {
                $change_amount = $request->pay_amount - $request->total_amount;
                
                $transaction = Transaction::create([
                    'transaction_code' => 'TRX-' . strtoupper(Str::random(10)),
                    'total_amount' => $request->total_amount,
                    'pay_amount' => $request->pay_amount,
                    'change_amount' => $change_amount,
                    'payment_method' => $request->payment_method,
                ]);
    
                foreach ($request->cart as $item) {
                    $product = Product::find($item['id']);
                    if ($product) {
                        if ($product->stock < $item['qty']) {
                            throw new \Exception("Stok tidak cukup untuk produk: " . $product->name);
                        }
                        
                        TransactionItem::create([
                            'transaction_id' => $transaction->id,
                            'product_id' => $product->id,
                            'quantity' => $item['qty'],
                            'price' => $product->price,
                            'buy_price' => $product->buy_price,
                            'subtotal' => $item['qty'] * $product->price,
                        ]);
                        
                        $newStock = $product->stock - $item['qty'];
                        if ($newStock <= 0) {
                            $outOfStock[] = [
                                'id' => $product->id,
                                'name' => $product->name,
                                'barcode' => $product->barcode,
                            ];
                        }
                        // Decrease stock
                        $product->decrement('stock', $item['qty']);

                        // Log stock movement (out)
                        StockMovement::create([
                            'product_id' => $product->id,
                            'type' => 'out',
                            'quantity' => $item['qty'],
                            'reference_type' => 'transaction',
                            'reference_id' => $transaction->id,
                            'note' => 'Penjualan ' . $transaction->transaction_code,
                        ]);
                    }
                }
                
                return $transaction;
            });
            
            return response()->json([
                'status' => 'success', 
                'redirect_url' => route('pos.print', $transaction->id),
                'out_of_stock' => $outOfStock,
            ]);
        } catch (\Exception $e) {
            return response()->json(['status' => 'error', 'message' => $e->getMessage()], 500);
        }
    }

    public function print(Transaction $transaction)
    {
        return view('transactions.print', compact('transaction'));
    }

    public function history()
    {
        if (!auth()->user()->hasPermission('transactions_history')) {
            abort(403, 'Unauthorized. Anda tidak memiliki hak akses riwayat transaksi.');
        }

        $transactions = Transaction::latest()->paginate(10);
        return view('transactions.history', compact('transactions'));
    }

    private function getTransactionsReportData(Request $request)
    {
        $startDate = $request->input('start_date', \Carbon\Carbon::now()->startOfMonth()->toDateString());
        $endDate = $request->input('end_date', \Carbon\Carbon::now()->endOfMonth()->toDateString());
        $transactions = Transaction::whereBetween('created_at', [
            $startDate . ' 00:00:00',
            $endDate . ' 23:59:59'
        ])->orderBy('created_at')->get();
        $totalRevenue = $transactions->sum('total_amount');
        $count = $transactions->count();
        return compact('transactions', 'startDate', 'endDate', 'totalRevenue', 'count');
    }

    public function reportPrint(Request $request)
    {
        $data = $this->getTransactionsReportData($request);
        return view('transactions.report_print', $data);
    }

    public function reportPdf(Request $request)
    {
        $data = $this->getTransactionsReportData($request);
        $pdf = \Barryvdh\DomPDF\Facade\Pdf::loadView('transactions.report_pdf', $data);
        return $pdf->download('laporan-transaksi.pdf');
    }

    public function reportExcel(Request $request)
    {
        $data = $this->getTransactionsReportData($request);
        $html = view('transactions.report_excel', $data)->render();
        return response($html, 200, [
            'Content-Type' => 'application/vnd.ms-excel; charset=UTF-8',
            'Content-Disposition' => "attachment; filename=laporan-transaksi.xls",
        ]);
    }
}
