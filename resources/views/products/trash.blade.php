@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h1>Sampah Produk (Deleted)</h1>
    <a href="{{ route('products.index') }}" class="btn btn-secondary">Kembali ke Produk</a>
</div>

<table class="table table-bordered">
    <thead>
        <tr>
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
        @forelse($products as $product)
        <tr>
            <td>
                @if($product->image)
                    <img src="{{ asset($product->image) }}" alt="{{ $product->name }}" width="50">
                @else
                    <span class="text-muted">No Img</span>
                @endif
            </td>
            <td>{{ $product->barcode }}</td>
            <td>{{ $product->name }}</td>
            <td>Rp {{ number_format($product->buy_price, 0, ',', '.') }}</td>
            <td>Rp {{ number_format($product->price, 0, ',', '.') }}</td>
            <td>{{ $product->stock }}</td>
            <td>
                <form action="{{ route('products.restore', $product->id) }}" method="POST" class="d-inline">
                    @csrf
                    <button type="submit" class="btn btn-sm btn-success">Restore</button>
                </form>
                <form action="{{ route('products.force_delete', $product->id) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin ingin menghapus PERMANEN? Data tidak bisa dikembalikan!')">
                    @csrf
                    @method('DELETE')
                    <button type="submit" class="btn btn-sm btn-danger">Hapus Permanen</button>
                </form>
            </td>
        </tr>
        @empty
        <tr>
            <td colspan="7" class="text-center">Tidak ada produk di sampah.</td>
        </tr>
        @endforelse
    </tbody>
</table>
@endsection
