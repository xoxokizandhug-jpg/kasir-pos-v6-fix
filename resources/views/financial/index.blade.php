@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header bg-white">
        <h3>Laporan Keuangan</h3>
    </div>
    <div class="card-body">
        <form action="{{ route('financial.index') }}" method="GET" class="row g-3 mb-4">
            <div class="col-auto">
                <label for="start_date" class="col-form-label">Dari Tanggal</label>
            </div>
            <div class="col-auto">
                <input type="date" class="form-control" id="start_date" name="start_date" value="{{ $startDate }}">
            </div>
            <div class="col-auto">
                <label for="end_date" class="col-form-label">Sampai Tanggal</label>
            </div>
            <div class="col-auto">
                <input type="date" class="form-control" id="end_date" name="end_date" value="{{ $endDate }}">
            </div>
            <div class="col-auto">
                <label for="days" class="col-form-label">Jumlah Hari</label>
            </div>
            <div class="col-auto">
                <input type="number" min="0" class="form-control" id="days" name="days" value="{{ $days ?? 0 }}" placeholder="0 = gunakan tanggal">
            </div>
            <div class="col-auto">
                <label for="resolution" class="col-form-label">Resolusi Grafik</label>
            </div>
            <div class="col-auto">
                <select class="form-control" id="resolution" name="resolution">
                    <option value="day" {{ $resolution === 'day' ? 'selected' : '' }}>Harian</option>
                    <option value="week" {{ $resolution === 'week' ? 'selected' : '' }}>Mingguan</option>
                    <option value="month" {{ $resolution === 'month' ? 'selected' : '' }}>Bulanan</option>
                    <option value="year" {{ $resolution === 'year' ? 'selected' : '' }}>Tahunan</option>
                </select>
            </div>
            <div class="col-auto">
                <button type="submit" class="btn btn-primary">Filter</button>
            </div>
        </form>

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

        <!-- Export Buttons -->
        <div class="d-flex gap-2 mb-4">
            <a href="{{ route('financial.print', ['start_date' => $startDate, 'end_date' => $endDate, 'resolution' => $resolution, 'days' => $days ?? 0]) }}" target="_blank" class="btn btn-outline-secondary">
                <i class="fas fa-print"></i> Print
            </a>
            <a href="{{ route('financial.pdf', ['start_date' => $startDate, 'end_date' => $endDate, 'resolution' => $resolution, 'days' => $days ?? 0]) }}" class="btn btn-outline-danger">
                <i class="fas fa-file-pdf"></i> Export PDF
            </a>
            <a href="{{ route('financial.excel', ['start_date' => $startDate, 'end_date' => $endDate, 'resolution' => $resolution, 'days' => $days ?? 0]) }}" class="btn btn-outline-success">
                <i class="fas fa-file-excel"></i> Export Excel
            </a>
        </div>

        <!-- Charts Section -->
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">Grafik Pendapatan</div>
                    <div class="card-body">
                        <div id="revenueChart" style="width: 100%; height: 300px;"></div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">Grafik Laba/Rugi</div>
                    <div class="card-body">
                        <div id="profitChart" style="width: 100%; height: 300px;"></div>
                    </div>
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
<script src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        const periods = @json($chartPeriods);
        const revenues = @json($chartRevenues);
        const profits = @json($chartProfits);
        const cogs = @json($chartCOGS);
        
        // Revenue vs Capital Chart (Modal vs Penjualan)
        var revenueDom = document.getElementById('revenueChart');
        var revenueChart = echarts.init(revenueDom);
        var revenueOption = {
            title: {
                text: 'Modal vs Penjualan',
                left: 'center'
            },
            tooltip: { 
                trigger: 'axis',
                axisPointer: { type: 'shadow' }
            },
            legend: {
                data: ['Modal (COGS)', 'Penjualan'],
                top: 'bottom'
            },
            grid: {
                left: '3%',
                right: '4%',
                bottom: '10%',
                containLabel: true
            },
            xAxis: { 
                type: 'category', 
                data: periods 
            },
            yAxis: { type: 'value' },
            series: [
                {
                    name: 'Modal (COGS)',
                    data: cogs,
                    type: 'bar',
                    itemStyle: { color: '#ffc107' }
                },
                {
                    name: 'Penjualan',
                    data: revenues,
                    type: 'bar',
                    itemStyle: { color: '#0d6efd' }
                }
            ]
        };
        revenueChart.setOption(revenueOption);

        // Profit Chart
        var profitDom = document.getElementById('profitChart');
        var profitChart = echarts.init(profitDom);
        var profitOption = {
            title: {
                text: 'Laba Bersih',
                left: 'center'
            },
            tooltip: { trigger: 'axis' },
            xAxis: { type: 'category', data: periods },
            yAxis: { type: 'value' },
            series: [{
                name: 'Laba Bersih',
                data: profits,
                type: 'bar',
                itemStyle: { 
                    color: function(params) {
                        return params.value >= 0 ? '#198754' : '#dc3545';
                    }
                },
                label: {
                    show: true,
                    position: 'top'
                }
            }]
        };
        profitChart.setOption(profitOption);

        // Responsive charts
        window.addEventListener('resize', function() {
            revenueChart.resize();
            profitChart.resize();
        });
    });
</script>
@endsection
