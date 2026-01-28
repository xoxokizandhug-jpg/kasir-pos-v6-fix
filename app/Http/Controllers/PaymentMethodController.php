<?php

namespace App\Http\Controllers;

use App\Models\PaymentMethod;
use Illuminate\Http\Request;

class PaymentMethodController extends Controller
{
    public function __construct()
    {
        $this->middleware(function ($request, $next) {
            if (!auth()->user()->hasPermission('payment_methods')) {
                abort(403, 'Unauthorized. Anda tidak memiliki hak akses metode pembayaran.');
            }
            return $next($request);
        });
    }

    public function index()
    {
        $methods = PaymentMethod::orderBy('name')->paginate(10);
        return view('payment_methods.index', compact('methods'));
    }

    public function create()
    {
        return view('payment_methods.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255|unique:payment_methods,name',
            'code' => 'nullable|string|max:50',
            'is_active' => 'boolean',
        ]);
        PaymentMethod::create([
            'name' => $request->name,
            'code' => $request->code,
            'is_active' => $request->boolean('is_active', true),
        ]);
        return redirect()->route('payment_methods.index')->with('success', 'Metode pembayaran ditambahkan');
    }

    public function edit(PaymentMethod $payment_method)
    {
        return view('payment_methods.edit', ['method' => $payment_method]);
    }

    public function update(Request $request, PaymentMethod $payment_method)
    {
        $request->validate([
            'name' => 'required|string|max:255|unique:payment_methods,name,' . $payment_method->id,
            'code' => 'nullable|string|max:50',
            'is_active' => 'boolean',
        ]);
        $payment_method->update([
            'name' => $request->name,
            'code' => $request->code,
            'is_active' => $request->boolean('is_active', true),
        ]);
        return redirect()->route('payment_methods.index')->with('success', 'Metode pembayaran diperbarui');
    }

    public function destroy(PaymentMethod $payment_method)
    {
        $payment_method->delete();
        return redirect()->route('payment_methods.index')->with('success', 'Metode pembayaran dihapus');
    }
}
