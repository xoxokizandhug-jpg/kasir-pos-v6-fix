@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h1>Gudang / Produk</h1>
    <div>
        @if(auth()->user()->role === \App\Models\User::ROLE_SUPERADMIN)
            <a href="{{ route('products.trash') }}" class="btn btn-warning me-2">Lihat Sampah</a>
        @endif
        <button type="button" class="btn btn-secondary" onclick="submitPrintForm()">Print Selected Barcodes</button>
        @if(auth()->user()->hasPermission('products_manage'))
            <a href="{{ route('products.create') }}" class="btn btn-primary">Tambah Produk</a>
        @endif
    </div>
</div>

<div class="card mb-3">
    <div class="card-body">
        <label for="barcodeScanner" class="form-label"><strong>Scan Barcode (Quick Action)</strong></label>
        <input type="text" id="barcodeScanner" class="form-control" placeholder="Scan barcode di sini... Jika produk belum ada, otomatis ke halaman tambah produk." autofocus>
        <small class="text-muted">Tekan Enter setelah scan (biasanya otomatis oleh scanner).</small>
    </div>
</div>

<form id="printForm" action="{{ route('products.print_barcodes') }}" method="POST" target="_blank">
    @csrf
<table class="table table-bordered">
    <thead>
        <tr>
            <th width="10"><input type="checkbox" id="selectAll"></th>
            <th>Gambar</th>
            <th>Barcode</th>
            <th>Nama</th>
            <th>Harga Beli</th>
            <th>Harga Jual</th>
            <th>Stok</th>
            <th>Aksi</th>
        </tr>
    </thead>
    <tbody>
        @foreach($products as $product)
        <tr>
            <td><input type="checkbox" name="ids[]" value="{{ $product->id }}" class="product-checkbox"></td>
            <td>
                @if($product->image)
                    <img src="{{ asset($product->image) }}" alt="{{ $product->name }}" width="50">
                @else
                    <span class="text-muted">No Img</span>
                @endif
            </td>
            <td>
                <svg class="barcode"
                     jsbarcode-format="CODE128"
                     jsbarcode-value="{{ $product->barcode }}"
                     jsbarcode-textmargin="0"
                     jsbarcode-fontoptions="bold"
                     jsbarcode-height="30"
                     jsbarcode-width="1"
                     jsbarcode-displayValue="true">
                </svg>
            </td>
            <td>{{ $product->name }}</td>
            <td>Rp {{ number_format($product->buy_price, 0, ',', '.') }}</td>
            <td>Rp {{ number_format($product->price, 0, ',', '.') }}</td>
            <td>{{ $product->stock }}</td>
            <td>
                @if(auth()->user()->hasPermission('products_manage'))
                    <a href="{{ route('products.edit', $product->id) }}" class="btn btn-sm btn-warning">Edit</a>
                @endif
                @if(auth()->user()->role === \App\Models\User::ROLE_SUPERADMIN)
                    <form action="{{ route('products.destroy', $product->id) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin ingin menghapus produk ini?')">
                        @csrf
                        @method('DELETE')
                        <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                    </form>
                @endif
                <a href="{{ route('products.print_barcode', $product->id) }}" class="btn btn-sm btn-info text-white" target="_blank" title="Cetak Barcode">Barcode</a>
            </td>
        </tr>
        @endforeach
    </tbody>
</table>
</form>

@endsection

@section('scripts')
<script src="{{ asset('assets/js/JsBarcode.all.min.js') }}"></script>
<script>
    // Initialize all barcodes
    function initBarcodes() {
        JsBarcode(".barcode").init();
    }
    initBarcodes();

    document.getElementById('selectAll').onclick = function() {
        var checkboxes = document.querySelectorAll('.product-checkbox');
        for (var checkbox of checkboxes) {
            checkbox.checked = this.checked;
        }
    }

    function submitPrintForm() {
        document.getElementById('printForm').submit();
    }

    // Quick Scan Logic
    document.getElementById('barcodeScanner').addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            e.preventDefault();
            var barcode = this.value;
            if (barcode) {
                // Check if product exists via POS Search API
                fetch(`{{ route('pos.search') }}?query=${barcode}`)
                    .then(response => response.json())
                    .then(data => {
                        if (data.status === 'success') {
                            // Product exists -> Redirect to Edit
                            window.location.href = `/products/${data.data.id}/edit`;
                        } else {
                            // Product not found -> Redirect to Create with barcode
                            window.location.href = `{{ route('products.create') }}?barcode=${barcode}`;
                        }
                    })
                    .catch(error => console.error('Error:', error));
            }
        }
    });
</script>
@endsection
