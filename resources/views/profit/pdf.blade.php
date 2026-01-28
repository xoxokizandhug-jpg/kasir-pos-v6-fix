<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>PDF Diagram Bar Keuangan</title>
    <style>
        body { font-family: DejaVu Sans, sans-serif; }
        .bar-container { width: 100%; max-width: 700px; }
        .bar { height: 24px; margin: 8px 0; color:#fff; padding:4px; }
        .label { width: 180px; display: inline-block; }
        .bar-omset { background: #0d6efd; }
        .bar-cogs { background: #ffc107; color:#000; }
        .bar-biaya { background: #dc3545; }
        .bar-profit { background: #198754; }
    </style>
</head>
<body>
    <h3>Diagram Bar Keuangan</h3>
    @php
        $max = max($totalRevenue, $totalCOGS, $totalExpenses, $netProfit);
        $w = function($val) use ($max) { return $max > 0 ? round(($val / $max) * 100) : 0; };
    @endphp
    <div class="bar-container">
        <div><span class="label">Omset</span>
            <span class="bar bar-omset" style="width: {{ $w($totalRevenue) }}%;">Rp {{ number_format($totalRevenue,0,',','.') }}</span>
        </div>
        <div><span class="label">Modal (COGS)</span>
            <span class="bar bar-cogs" style="width: {{ $w($totalCOGS) }}%;">Rp {{ number_format($totalCOGS,0,',','.') }}</span>
        </div>
        <div><span class="label">Biaya Ops</span>
            <span class="bar bar-biaya" style="width: {{ $w($totalExpenses) }}%;">Rp {{ number_format($totalExpenses,0,',','.') }}</span>
        </div>
        <div><span class="label">Profit</span>
            <span class="bar bar-profit" style="width: {{ $w($netProfit) }}%;">Rp {{ number_format($netProfit,0,',','.') }}</span>
        </div>
    </div>
</body>
</html>
