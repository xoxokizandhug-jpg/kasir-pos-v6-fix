@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header">Barang Masuk</div>
    <div class="card-body">
        <form method="POST" action="{{ route('inventory.store') }}">
            @csrf
            <div class="mb-3">
                <label>Produk</label>
                <select name="product_id" class="form-control" required>
                    @foreach($products as $p)
                        <option value="{{ $p->id }}">{{ $p->name }} (Stok: {{ $p->stock }})</option>
                    @endforeach
                </select>
            </div>
            <div class="mb-3">
                <label>Jumlah</label>
                <input type="number" name="quantity" class="form-control" min="1" required>
            </div>
            <div class="mb-3">
                <label>Catatan</label>
                <input type="text" name="note" class="form-control">
            </div>
            <button type="submit" class="btn btn-primary">Simpan</button>
            <a href="{{ route('inventory.index') }}" class="btn btn-secondary">Batal</a>
        </form>
    </div>
@endsection
