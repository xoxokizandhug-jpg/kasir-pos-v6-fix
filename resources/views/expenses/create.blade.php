@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header bg-white">
        <h3>Tambah Biaya Operasional</h3>
    </div>
    <div class="card-body">
        <form action="{{ route('expenses.store') }}" method="POST">
            @csrf
            <div class="mb-3">
                <label class="form-label">Tanggal</label>
                <input type="date" name="date" class="form-control" value="{{ date('Y-m-d') }}" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Judul Pengeluaran</label>
                <input type="text" name="title" class="form-control" placeholder="Contoh: Bayar Listrik" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Jumlah (Rp)</label>
                <input type="number" name="amount" class="form-control" placeholder="0" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Keterangan (Opsional)</label>
                <textarea name="description" class="form-control" rows="3"></textarea>
            </div>
            <button type="submit" class="btn btn-primary">Simpan</button>
            <a href="{{ route('expenses.index') }}" class="btn btn-secondary">Batal</a>
        </form>
    </div>
</div>
@endsection
