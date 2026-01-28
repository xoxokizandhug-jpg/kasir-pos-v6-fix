@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h1>Metode Pembayaran</h1>
    <a href="{{ route('payment_methods.create') }}" class="btn btn-primary">Tambah Metode</a>
</div>

<div class="card">
    <div class="card-body">
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Nama</th>
                    <th>Kode</th>
                    <th>Status</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($methods as $method)
                    <tr>
                        <td>{{ $method->name }}</td>
                        <td>{{ $method->code }}</td>
                        <td>
                            <span class="badge {{ $method->is_active ? 'bg-success' : 'bg-secondary' }}">
                                {{ $method->is_active ? 'Aktif' : 'Nonaktif' }}
                            </span>
                        </td>
                        <td class="text-end">
                            <a href="{{ route('payment_methods.edit', $method->id) }}" class="btn btn-sm btn-warning">Edit</a>
                            <form action="{{ route('payment_methods.destroy', $method->id) }}" method="POST" class="d-inline" onsubmit="return confirm('Hapus metode pembayaran ini?')">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                            </form>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="4" class="text-center">Belum ada metode pembayaran.</td>
                    </tr>
                @endforelse
            </tbody>
        </table>
        <div class="mt-2">
            {{ $methods->links() }}
        </div>
    </div>
@endsection
