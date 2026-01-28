<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>PDF Laporan Penjualan</title>
    <style>
        body { font-family: DejaVu Sans, sans-serif; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        .bar-wrap { width: 100%; background: #f5f5f5; }
        .bar { height: 18px; display: inline-block; }
        .bar-sales { background: #0d6efd; }
    </style>
</head>
<body>
    <h3>Laporan Keuangan Penjualan</h3>
    <p>Periode: {{ $startDate }} s/d {{ $endDate }}</p>
    <p>Total Transaksi: {{ $totalTransactions }} | Omset: Rp {{ number_format($totalRevenue,0,',','.') }}</p>
    @php
        $max = 0;
        foreach ($chartTotals as $val) { if ($val > $max) $max = $val; }
        $w = function($val) use ($max) { return $max > 0 ? round(($val / $max) * 100) : 0; };
    @endphp
    @foreach($chartDates as $i => $d)
        <div style="margin:6px 0;">
            <div style="margin-bottom:2px;"><strong>{{ $d }}</strong> — Rp {{ number_format($chartTotals[$i],0,',','.') }}</div>
            <div class="bar-wrap">
                <span class="bar bar-sales" style="width: {{ $w($chartTotals[$i]) }}%;"></span>
            </div>
        </div>
    @endforeach
</body>
</html>
