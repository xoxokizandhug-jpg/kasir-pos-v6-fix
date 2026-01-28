<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Barryvdh\DomPDF\Facade\Pdf;
use Picqer\Barcode\BarcodeGeneratorPNG;
use App\Models\Category;

class ProductController extends Controller
{
    public function __construct()
    {
        $this->middleware(function ($request, $next) {
            if (!auth()->user()->hasPermission('products')) {
                abort(403, 'Unauthorized. Anda tidak memiliki hak akses melihat produk.');
            }
            return $next($request);
        })->only(['index', 'printBarcodes', 'printBarcode']);

        $this->middleware(function ($request, $next) {
            if (!auth()->user()->hasPermission('products_manage')) {
                abort(403, 'Unauthorized. Anda tidak memiliki hak akses mengelola produk.');
            }
            return $next($request);
        })->only(['create', 'store', 'edit', 'update', 'destroy', 'trash', 'restore', 'forceDelete']);
    }

    public function index()
    {
        $products = Product::all();
        return view('products.index', compact('products'));
    }

    public function create()
    {
        $categories = Category::orderBy('name')->get();
        return view('products.create', compact('categories'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required',
            'price' => 'required|numeric',
            'buy_price' => 'required|numeric',
            'stock' => 'required|integer',
            'barcode' => 'nullable|unique:products',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            'category_id' => 'nullable|exists:categories,id',
        ]);

        $barcode = $request->barcode ?? strtoupper(Str::random(10));
        $input = $request->only(['name','price','buy_price','stock','barcode','image','description','category_id']);
        $input['barcode'] = $barcode;

        if ($request->hasFile('image')) {
            $imageName = time().'.'.$request->image->extension();  
            $request->image->move(public_path('images/products'), $imageName);
            $input['image'] = 'images/products/' . $imageName;
        }

        Product::create($input);

        return redirect()->route('products.index')->with('success', 'Product created successfully.');
    }
    
    public function edit(Product $product)
    {
        $categories = Category::orderBy('name')->get();
        return view('products.edit', compact('product','categories'));
    }

    public function update(Request $request, Product $product)
    {
        $request->validate([
            'name' => 'required',
            'price' => 'required|numeric',
            'buy_price' => 'required|numeric',
            'stock' => 'required|integer',
            'barcode' => 'required|unique:products,barcode,' . $product->id,
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            'category_id' => 'nullable|exists:categories,id',
        ]);

        $input = $request->only(['name','price','buy_price','stock','barcode','image','description','category_id']);

        if ($request->hasFile('image')) {
            // Delete old image
            if ($product->image && file_exists(public_path($product->image))) {
                unlink(public_path($product->image));
            }

            $imageName = time().'.'.$request->image->extension();  
            $request->image->move(public_path('images/products'), $imageName);
            $input['image'] = 'images/products/' . $imageName;
        }

        $product->update($input);

        return redirect()->route('products.index')->with('success', 'Product updated successfully.');
    }

    public function destroy(Product $product)
    {
        // Only Superadmin can delete
        if (auth()->user()->role !== \App\Models\User::ROLE_SUPERADMIN) {
             return redirect()->route('products.index')->with('error', 'Hanya Superadmin yang bisa menghapus produk.');
        }

        // Soft delete
        $product->delete();
        return redirect()->route('products.index')->with('success', 'Product moved to trash successfully.');
    }

    public function trash()
    {
        if (auth()->user()->role !== \App\Models\User::ROLE_SUPERADMIN) {
            abort(403, 'Unauthorized action.');
        }

        $products = Product::onlyTrashed()->get();
        return view('products.trash', compact('products'));
    }

    public function restore($id)
    {
        if (auth()->user()->role !== \App\Models\User::ROLE_SUPERADMIN) {
            abort(403, 'Unauthorized action.');
        }

        $product = Product::onlyTrashed()->findOrFail($id);
        $product->restore();

        return redirect()->route('products.trash')->with('success', 'Product restored successfully.');
    }

    public function forceDelete($id)
    {
        if (auth()->user()->role !== \App\Models\User::ROLE_SUPERADMIN) {
            abort(403, 'Unauthorized action.');
        }

        $product = Product::onlyTrashed()->findOrFail($id);
        
        // Delete image if exists
        if ($product->image && file_exists(public_path($product->image))) {
           unlink(public_path($product->image));
        }

        $product->forceDelete();

        return redirect()->route('products.trash')->with('success', 'Product permanently deleted.');
    }

    public function printBarcodes(Request $request)
    {
        $ids = $request->input('ids'); // Array of product IDs
        if ($ids) {
            $products = Product::whereIn('id', $ids)->get();
        } else {
            $products = Product::all();
        }

        $generator = new BarcodeGeneratorPNG();
        foreach ($products as $product) {
            $product->barcode_image = base64_encode($generator->getBarcode($product->barcode, $generator::TYPE_CODE_128));
        }

        $pdf = Pdf::loadView('products.pdf_barcodes', compact('products'));
        return $pdf->stream('barcodes.pdf');
    }

    public function printBarcode(Product $product)
    {
        $generator = new BarcodeGeneratorPNG();
        $product->barcode_image = base64_encode($generator->getBarcode($product->barcode, $generator::TYPE_CODE_128));
        
        $products = collect([$product]);
        $pdf = Pdf::loadView('products.pdf_barcodes', compact('products'));
        return $pdf->stream('barcode-' . $product->barcode . '.pdf');
    }

    public function quickStore(Request $request)
    {
        $request->validate([
            'name' => 'required',
            'price' => 'required|numeric',
            'stock' => 'nullable|integer',
            'barcode' => 'nullable|unique:products',
        ]);

        $barcode = $request->barcode ?? strtoupper(Str::random(10));

        $product = Product::create([
            'name' => $request->name,
            'barcode' => $barcode,
            'price' => $request->price,
            'stock' => $request->stock ?? 0,
            'description' => $request->description,
        ]);

        return response()->json(['status' => 'success', 'data' => $product]);
    }
}
