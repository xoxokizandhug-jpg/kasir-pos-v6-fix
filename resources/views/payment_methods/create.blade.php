@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header">Tambah Metode Pembayaran</div>
    <div class="card-body">
        <form method="POST" action="{{ route('payment_methods.store') }}">
            @csrf
            <div class="mb-3">
                <label>Nama</label>
                <input type="text" name="name" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Kode (opsional)</label>
                <input type="text" name="code" class="form-control">
            </div>
            <div class="form-check mb-3">
                <input class="form-check-input" type="checkbox" name="is_active" id="isActive" checked>
                <label class="form-check-label" for="isActive">Aktif</label>
            </div>
            <button type="submit" class="btn btn-primary">Simpan</button>
            <a href="{{ route('payment_methods.index') }}" class="btn btn-secondary">Batal</a>
        </form>
    </div>
@endsection
