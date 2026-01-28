@extends('layouts.app')

@section('content')
<div class="row mb-4">
    <div class="col-md-12">
        <h2>Dashboard</h2>
        <p class="text-muted">Selamat datang kembali, {{ Auth::user()->name }}!</p>
    </div>
</div>

<div class="row">
    <div class="col-md-3">
        <div class="card bg-primary text-white">
            <div class="card-body">
                <h5 class="card-title">Penjualan Hari Ini</h5>
                <h2 class="mb-0">{{ $todayTransactions }}</h2>
                <small>Transaksi</small>
            </div>
        </div>
    </div>
    @if(auth()->user()->role === 'admin')
    <div class="col-md-3">
        <div class="card bg-success text-white">
            <div class="card-body">
                <h5 class="card-title">Omset Hari Ini</h5>
                <h2 class="mb-0">Rp {{ number_format($todayRevenue, 0, ',', '.') }}</h2>
                <small>Rupiah</small>
            </div>
        </div>
    </div>
    @endif
    <div class="col-md-3">
        <div class="card bg-warning text-white">
            <div class="card-body">
                <h5 class="card-title">Total Produk</h5>
                <h2 class="mb-0">{{ $totalProducts }}</h2>
                <small>Item</small>
            </div>
        </div>
    </div>
    @if(auth()->user()->role === 'admin')
    <div class="col-md-3">
        <div class="card bg-info text-white">
            <div class="card-body">
                <h5 class="card-title">Total User</h5>
                <h2 class="mb-0">{{ $totalUsers }}</h2>
                <small>Pengguna</small>
            </div>
        </div>
    </div>
    @endif
</div>

<div class="row mt-4">
    <div class="col-md-12">
        <div class="card">
            <div class="card-header bg-white">
                <h5 class="mb-0">Akses Cepat</h5>
            </div>
            <div class="card-body">
                <div class="d-grid gap-2 d-md-block">
                    <a href="{{ route('pos.index') }}" class="btn btn-primary btn-lg"><i class="feather icon-shopping-cart"></i> Kasir / POS</a>
                    @if(auth()->user()->role === 'admin')
                    <a href="{{ route('products.index') }}" class="btn btn-secondary btn-lg"><i class="feather icon-box"></i> Kelola Produk</a>
                    @endif
                    <a href="{{ route('transactions.history') }}" class="btn btn-info btn-lg text-white"><i class="feather icon-file-text"></i> Riwayat Transaksi</a>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
