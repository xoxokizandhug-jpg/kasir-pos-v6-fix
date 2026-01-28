@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header bg-white">
        <h3>Print Laporan Transaksi</h3>
    </div>
    <div class="card-body">
        <p>Periode: {{ $startDate }} s/d {{ $endDate }}</p>
        <p>Total Transaksi: {{ $count }} | Total Pendapatan: Rp {{ number_format($totalRevenue,0,',','.') }}</p>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Kode</th>
                    <th>Tanggal</th>
                    <th>Total</th>
                    <th>Metode</th>
                </tr>
            </thead>
            <tbody>
                @foreach($transactions as $trx)
                <tr>
                    <td>{{ $trx->transaction_code }}</td>
                    <td>{{ $trx->created_at->format('d M Y H:i') }}</td>
                    <td>Rp {{ number_format($trx->total_amount,0,',','.') }}</td>
                    <td>{{ ucfirst($trx->payment_method) }}</td>
                </tr>
                @endforeach
            </tbody>
        </table>
        <button onclick="window.print()" class="btn btn-primary no-print">Print</button>
    </div>
</div>
@endsection
