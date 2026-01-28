@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h1>Gudang: Log Stok</h1>
    <a href="{{ route('inventory.create') }}" class="btn btn-primary">Barang Masuk</a>
</div>

<div class="card">
    <div class="card-body">
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Waktu</th>
                    <th>Produk</th>
                    <th>Jenis</th>
                    <th>Qty</th>
                    <th>Ref</th>
                    <th>Catatan</th>
                </tr>
            </thead>
            <tbody>
                @forelse($movements as $m)
                    <tr>
                        <td>{{ $m->created_at }}</td>
                        <td>{{ $m->product->name }}</td>
                        <td>
                            <span class="badge {{ $m->type === 'in' ? 'bg-success' : 'bg-danger' }}">
                                {{ strtoupper($m->type) }}
                            </span>
                        </td>
                        <td>{{ $m->quantity }}</td>
                        <td>{{ $m->reference_type ? ($m->reference_type.' #'.$m->reference_id) : '-' }}</td>
                        <td>{{ $m->note }}</td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="6" class="text-center">Belum ada data pergerakan stok.</td>
                    </tr>
                @endforelse
            </tbody>
        </table>
        <div class="mt-2">
            {{ $movements->links() }}
        </div>
    </div>
@endsection
