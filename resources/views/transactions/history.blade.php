@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header bg-white">
        <h3>Riwayat Transaksi</h3>
    </div>
    <div class="card-body">
        <div class="mb-3 d-flex gap-2">
            <a href="{{ route('transactions.report.print') }}" target="_blank" class="btn btn-outline-secondary">Print Laporan</a>
            <a href="{{ route('transactions.report.pdf') }}" target="_blank" class="btn btn-outline-danger">Export PDF</a>
            <a href="{{ route('transactions.report.excel') }}" class="btn btn-outline-success">Export Excel</a>
        </div>
        <table class="table table-striped">
            <thead>
                <tr>
                    <th>Kode Transaksi</th>
                    <th>Tanggal</th>
                    <th>Total Belanja</th>
                    <th>Dibayar</th>
                    <th>Metode</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($transactions as $transaction)
                <tr>
                    <td>{{ $transaction->transaction_code }}</td>
                    <td>{{ $transaction->created_at->format('d M Y H:i') }}</td>
                    <td>Rp {{ number_format($transaction->total_amount, 0, ',', '.') }}</td>
                    <td>Rp {{ number_format($transaction->pay_amount, 0, ',', '.') }}</td>
                    <td>{{ ucfirst($transaction->payment_method) }}</td>
                    <td>
                        <a href="{{ route('pos.print', ['transaction' => $transaction->id]) }}" target="_blank" class="btn btn-sm btn-secondary">
                            Cetak Struk
                        </a>
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="6" class="text-center">Belum ada transaksi.</td>
                </tr>
                @endforelse
            </tbody>
        </table>
        
        <div class="mt-3">
            {{ $transactions->links() }}
        </div>
    </div>
</div>
@endsection
