@extends('layouts.print')

@section('content')
<div class="card shadow-none border-0">
    <div class="card-header bg-white border-0 ps-0">
        <h3>Laporan Keuangan</h3>
        <small>Periode: {{ $startDate }} s/d {{ $endDate }}</small>
    </div>
    <div class="card-body ps-0 pe-0">
        <!-- Summary Cards -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="alert alert-info">
                    <strong>Total Transaksi:</strong> {{ $totalTransactions }}
                </div>
            </div>
            <div class="col-md-3">
                <div class="alert alert-success">
                    <strong>Total Pendapatan:</strong> <br>Rp {{ number_format($totalRevenue, 0, ',', '.') }}
                </div>
            </div>
            <div class="col-md-3">
                <div class="alert alert-warning">
                    <strong>Total Modal (COGS):</strong> <br>Rp {{ number_format($totalCOGS, 0, ',', '.') }}
                </div>
            </div>
            <div class="col-md-3">
                <div class="alert alert-{{ $netProfit >= 0 ? 'success' : 'danger' }}">
                    <strong>Laba Bersih:</strong> <br>Rp {{ number_format($netProfit, 0, ',', '.') }}
                </div>
            </div>
        </div>

        

        <!-- Financial Table -->
        <div class="card">
            <div class="card-header">Tabel Detail Keuangan</div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-bordered table-striped">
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
                                <td class="text-end">Rp {{ number_format($data['revenue'], 0, ',', '.') }}</td>
                                <td class="text-end">Rp {{ number_format($data['cogs'], 0, ',', '.') }}</td>
                                <td class="text-end">Rp {{ number_format($data['gross_profit'], 0, ',', '.') }}</td>
                                <td class="text-end">Rp {{ number_format($data['expenses'], 0, ',', '.') }}</td>
                                <td class="text-end {{ $data['net_profit'] >= 0 ? 'text-success' : 'text-danger' }}">
                                    Rp {{ number_format($data['net_profit'], 0, ',', '.') }}
                                </td>
                            </tr>
                            @empty
                            <tr>
                                <td colspan="7" class="text-center">Tidak ada data keuangan pada periode ini.</td>
                            </tr>
                            @endforelse
                        </tbody>
                        <tfoot>
                            <tr class="table-primary fw-bold">
                                <td>TOTAL</td>
                                <td>{{ $totalTransactions }}</td>
                                <td class="text-end">Rp {{ number_format($totalRevenue, 0, ',', '.') }}</td>
                                <td class="text-end">Rp {{ number_format($totalCOGS, 0, ',', '.') }}</td>
                                <td class="text-end">Rp {{ number_format($totalRevenue - $totalCOGS, 0, ',', '.') }}</td>
                                <td class="text-end">Rp {{ number_format($totalExpenses, 0, ',', '.') }}</td>
                                <td class="text-end {{ $netProfit >= 0 ? 'text-success' : 'text-danger' }}">
                                    Rp {{ number_format($netProfit, 0, ',', '.') }}
                                </td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
        </div>

    </div>
</div>
@endsection

@section('scripts')

<style>
    @media print {
        .no-print {
            display: none !important;
        }
        .card {
            page-break-inside: avoid;
        }
        .table {
            page-break-inside: auto;
        }
        .table tr {
            page-break-inside: avoid;
            page-break-after: auto;
        }
    }
</style>
@endsection
