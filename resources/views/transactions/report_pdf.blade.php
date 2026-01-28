<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>PDF Laporan Transaksi</title>
    <style>
        body { font-family: DejaVu Sans, sans-serif; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
    </style>
<?php /* Avoid comments per repo rules; minimal styling */ ?>
</head>
<body>
    <h3>Laporan Transaksi</h3>
    <p>Periode: {{ $startDate }} s/d {{ $endDate }}</p>
    <p>Total Transaksi: {{ $count }} | Total Pendapatan: Rp {{ number_format($totalRevenue,0,',','.') }}</p>
    <table>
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
                <td>{{ $trx->total_amount }}</td>
                <td>{{ ucfirst($trx->payment_method) }}</td>
            </tr>
            @endforeach
        </tbody>
    </table>
</body>
</html>
