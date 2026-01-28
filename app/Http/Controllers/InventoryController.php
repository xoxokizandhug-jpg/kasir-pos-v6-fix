<?php

namespace App\Http\Controllers;

use App\Models\Product;
use App\Models\StockMovement;
use Illuminate\Http\Request;
use App\Models\User;

class InventoryController extends Controller
{
    public function __construct()
    {
        $this->middleware(function ($request, $next) {
            $user = auth()->user();
            if (!(
                $user->role === User::ROLE_LEADER_KASIR ||
                $user->role === User::ROLE_MANAJER ||
                $user->hasPermission('inventory.read')
            )) {
                abort(403, 'Unauthorized. Anda tidak memiliki hak akses melihat gudang barang masuk.');
            }
            return $next($request);
        })->only(['index']);

        $this->middleware(function ($request, $next) {
            if (!auth()->user()->hasPermission('inventory.create')) {
                abort(403, 'Unauthorized. Anda tidak memiliki hak akses membuat barang masuk.');
            }
            return $next($request);
        })->only(['create', 'store']);
    }

    public function index()
    {
        $movements = StockMovement::latest()->paginate(15);
        return view('inventory.index', compact('movements'));
    }

    public function create()
    {
        $products = Product::orderBy('name')->get();
        return view('inventory.create', compact('products'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'product_id' => 'required|exists:products,id',
            'quantity' => 'required|integer|min:1',
            'note' => 'nullable|string',
        ]);

        $product = Product::findOrFail($request->product_id);
        $product->increment('stock', $request->quantity);

        StockMovement::create([
            'product_id' => $product->id,
            'type' => 'in',
            'quantity' => $request->quantity,
            'reference_type' => null,
            'reference_id' => null,
            'note' => $request->note,
        ]);

        return redirect()->route('inventory.index')->with('success', 'Barang masuk berhasil dicatat');
    }
}
