<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Excel Diagram Bar Keuangan</title>
    <style>
        body { font-family: DejaVu Sans, Arial, sans-serif; }
        table { border-collapse: collapse; width: 100%; max-width: 800px; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        .bar-wrap { width: 100%; background: #f5f5f5; }
        .bar { height: 18px; display: inline-block; }
        .bar-omset { background: #0d6efd; }
        .bar-cogs { background: #ffc107; }
        .bar-biaya { background: #dc3545; }
        .bar-profit { background: #198754; }
    </style>
</head>
<body>
@php
    $max = max($totalRevenue, $totalCOGS, $totalExpenses, $netProfit);
    $w = function($val) use ($max) { return $max > 0 ? round(($val / $max) * 100) : 0; };
@endphp
<h3>Laporan Keuangan (Diagram Batang)</h3>
<table>
    <thead>
        <tr>
            <th>Kategori</th>
            <th>Nilai (Rp)</th>
            <th>Diagram</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>Omset</td>
            <td>{{ $totalRevenue }}</td>
            <td>
                <div class="bar-wrap">
                    <span class="bar bar-omset" style="width: {{ $w($totalRevenue) }}%;"></span>
                </div>
            </td>
        </tr>
        <tr>
            <td>Modal (COGS)</td>
            <td>{{ $totalCOGS }}</td>
            <td>
                <div class="bar-wrap">
                    <span class="bar bar-cogs" style="width: {{ $w($totalCOGS) }}%;"></span>
                </div>
            </td>
        </tr>
        <tr>
            <td>Biaya Operasional</td>
            <td>{{ $totalExpenses }}</td>
            <td>
                <div class="bar-wrap">
                    <span class="bar bar-biaya" style="width: {{ $w($totalExpenses) }}%;"></span>
                </div>
            </td>
        </tr>
        <tr>
            <td>Profit</td>
            <td>{{ $netProfit }}</td>
            <td>
                <div class="bar-wrap">
                    <span class="bar bar-profit" style="width: {{ $w($netProfit) }}%;"></span>
                </div>
            </td>
        </tr>
    </tbody>
</table>
</body>
</html>
