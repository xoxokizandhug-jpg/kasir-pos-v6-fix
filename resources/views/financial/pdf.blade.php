<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Laporan Keuangan</title>
    <style>
        body { 
            font-family: DejaVu Sans, sans-serif; 
            font-size: 12px;
            margin: 20px;
        }
        .header {
            text-align: center;
            margin-bottom: 30px;
            border-bottom: 2px solid #333;
            padding-bottom: 10px;
        }
        .summary {
            margin-bottom: 20px;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 5px;
        }
        .summary-label {
            font-weight: bold;
        }
        table { 
            border-collapse: collapse; 
            width: 100%; 
            margin-top: 20px;
        }
        th, td { 
            border: 1px solid #ccc; 
            padding: 8px; 
            text-align: left; 
        }
        th {
            background-color: #f8f9fa;
            font-weight: bold;
        }
        .text-end {
            text-align: right;
        }
        .text-success {
            color: #198754;
        }
        .text-danger {
            color: #dc3545;
        }
        .total-row {
            background-color: #e9ecef;
            font-weight: bold;
        }
        .footer {
            margin-top: 30px;
            text-align: center;
            font-size: 10px;
            color: #666;
        }
    </style>
</head>
<body>
    <div class="header">
        <h2>LAPORAN KEUANGAN</h2>
        <p>Periode: {{ $startDate }} s/d {{ $endDate }}</p>
        <p>Resolusi: {{ $resolution === 'day' ? 'Harian' : ($resolution === 'week' ? 'Mingguan' : ($resolution === 'month' ? 'Bulanan' : 'Tahunan')) }}</p>
    </div>

    <div class="summary">
        <h3>Ringkasan Keuangan</h3>
        <div class="summary-row">
            <span class="summary-label">Total Transaksi:</span>
            <span>{{ $totalTransactions }}</span>
        </div>
        <div class="summary-row">
            <span class="summary-label">Total Pendapatan:</span>
            <span>Rp {{ number_format($totalRevenue,0,',','.') }}</span>
        </div>
        <div class="summary-row">
            <span class="summary-label">Total Modal (COGS):</span>
            <span>Rp {{ number_format($totalCOGS,0,',','.') }}</span>
        </div>
        <div class="summary-row">
            <span class="summary-label">Total Biaya Operasional:</span>
            <span>Rp {{ number_format($totalExpenses,0,',','.') }}</span>
        </div>
        <div class="summary-row">
            <span class="summary-label">Laba Bersih:</span>
            <span class="{{ $netProfit >= 0 ? 'text-success' : 'text-danger' }}">
                Rp {{ number_format($netProfit,0,',','.') }}
            </span>
        </div>
    </div>

    

    <div class="table-section">
        <h3>Tabel Detail Keuangan</h3>
        <table>
            <thead>
                <tr>
                    <th>Periode</th>
                    <th>Jumlah Transaksi</th>
                    <th>Pendapatan</th>
                    <th>Modal (COGS)</th>
                    <th>Laba Kotor</th>
                    <th>Biaya Operasional</th>
                    <th>Laba Bersih</th>
                </tr>
            </thead>
            <tbody>
                @forelse($financialData as $data)
                <tr>
                    <td>{{ $data['period'] }}</td>
                    <td>{{ $data['transaction_count'] }}</td>
                    <td class="text-end">Rp {{ number_format($data['revenue'],0,',','.') }}</td>
                    <td class="text-end">Rp {{ number_format($data['cogs'],0,',','.') }}</td>
                    <td class="text-end">Rp {{ number_format($data['gross_profit'],0,',','.') }}</td>
                    <td class="text-end">Rp {{ number_format($data['expenses'],0,',','.') }}</td>
                    <td class="text-end {{ $data['net_profit'] >= 0 ? 'text-success' : 'text-danger' }}">
                        Rp {{ number_format($data['net_profit'],0,',','.') }}
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="7" class="text-center">Tidak ada data keuangan pada periode ini.</td>
                </tr>
                @endforelse
            </tbody>
            <tfoot>
                <tr class="total-row">
                    <td>TOTAL</td>
                    <td>{{ $totalTransactions }}</td>
                    <td class="text-end">Rp {{ number_format($totalRevenue,0,',','.') }}</td>
                    <td class="text-end">Rp {{ number_format($totalCOGS,0,',','.') }}</td>
                    <td class="text-end">Rp {{ number_format($totalRevenue - $totalCOGS,0,',','.') }}</td>
                    <td class="text-end">Rp {{ number_format($totalExpenses,0,',','.') }}</td>
                    <td class="text-end {{ $netProfit >= 0 ? 'text-success' : 'text-danger' }}">
                        Rp {{ number_format($netProfit,0,',','.') }}
                    </td>
                </tr>
            </tfoot>
        </table>
    </div>

    <div class="footer">
        <p>Laporan ini dicetak pada tanggal: {{ \Carbon\Carbon::now()->format('d F Y H:i') }}</p>
    </div>
</body>
</html>
