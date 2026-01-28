@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header bg-white">
        <h3>Laporan Penjualan</h3>
    </div>
    <div class="card-body">
        <form action="{{ route('reports.index') }}" method="GET" class="row g-3 mb-4">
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
                <input type="number" min="0" class="form-control" id="days" name="days" value="{{ $days }}" placeholder="0 = gunakan tanggal">
            </div>
            <div class="col-auto">
                <label for="resolution" class="col-form-label">Resolusi</label>
            </div>
            <div class="col-auto">
                <select class="form-control" id="resolution" name="resolution">
                    <option value="day" {{ $resolution === 'day' ? 'selected' : '' }}>Harian</option>
                    <option value="week" {{ $resolution === 'week' ? 'selected' : '' }}>Mingguan</option>
                    <option value="month" {{ $resolution === 'month' ? 'selected' : '' }}>Bulanan</option>
                </select>
            </div>
            <div class="col-auto">
                <button type="submit" class="btn btn-primary">Filter</button>
            </div>
        </form>

        <div class="row mb-3">
            <div class="col-md-6">
                <div class="alert alert-info">
                    <strong>Total Transaksi:</strong> {{ $totalTransactions }}
                </div>
            </div>
            <div class="col-md-6">
                <div class="alert alert-success">
                    <strong>Total Pendapatan:</strong> Rp {{ number_format($totalRevenue, 0, ',', '.') }}
                </div>
            </div>
        </div>

        <div class="d-flex gap-2 mb-3">
            <a href="{{ route('reports.print', ['start_date' => $startDate, 'end_date' => $endDate, 'year' => $year, 'resolution' => $resolution, 'days' => $days]) }}" target="_blank" class="btn btn-outline-secondary">Print Diagram Bar</a>
            <a href="{{ route('reports.pdf', ['start_date' => $startDate, 'end_date' => $endDate, 'year' => $year, 'resolution' => $resolution, 'days' => $days]) }}" target="_blank" class="btn btn-outline-danger">Export PDF (Diagram Bar)</a>
            <a href="{{ route('reports.excel', ['start_date' => $startDate, 'end_date' => $endDate, 'year' => $year, 'resolution' => $resolution, 'days' => $days]) }}" class="btn btn-outline-success">Export Excel (Diagram Bar)</a>
        </div>

        <div class="card mb-4">
            <div class="card-header">Grafik Keuangan Bulanan ({{ $year }})</div>
            <div class="card-body">
                <div id="monthlyChart" style="width: 100%; height: 300px;"></div>
                <small class="text-muted d-block mt-2">Klik bar untuk melihat detail bulan tersebut.</small>
            </div>
        </div>

        <div class="card mb-4">
            <div class="card-header">Grafik Penjualan (Sesuai Resolusi)</div>
            <div class="card-body">
                <div id="salesChart" style="width: 100%; height: 300px;"></div>
            </div>
        </div>

        <div class="table-responsive">
            <table class="table table-bordered table-striped">
                <thead>
                    <tr>
                        <th>No Transaksi</th>
                        <th>Waktu</th>
                        <th>Total</th>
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
                        <td>{{ ucfirst($transaction->payment_method) }}</td>
                        <td>
                            <a href="{{ route('pos.print', $transaction->id) }}" target="_blank" class="btn btn-sm btn-secondary">Cetak</a>
                        </td>
                    </tr>
                    @empty
                    <tr>
                        <td colspan="5" class="text-center">Tidak ada transaksi pada periode ini.</td>
                    </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>
</div>
@endsection

@section('scripts')
<script src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        var chartDom = document.getElementById('salesChart');
        var myChart = echarts.init(chartDom);
        var option;

        const dates = @json($chartDates);
        const totals = @json($chartTotals);
        const months = @json($months);
        const monthlyTotals = @json($monthlyTotals);
        const currentYear = {{ $year }};

        var monthlyDom = document.getElementById('monthlyChart');
        var monthlyChart = echarts.init(monthlyDom);
        var monthlyOption = {
            tooltip: { trigger: 'axis' },
            xAxis: { type: 'category', data: months },
            yAxis: { type: 'value' },
            series: [{
                data: monthlyTotals,
                type: 'bar',
                itemStyle: { color: '#0d6efd' }
            }]
        };
        monthlyChart.setOption(monthlyOption);

        monthlyChart.on('click', function (params) {
            var monthIndex = params.dataIndex + 1;
            var startDate = new Date(currentYear, monthIndex - 1, 1);
            var endDate = new Date(currentYear, monthIndex, 0);
            var startStr = startDate.toISOString().slice(0,10);
            var endStr = endDate.toISOString().slice(0,10);
            document.getElementById('start_date').value = startStr;
            document.getElementById('end_date').value = endStr;
            document.querySelector('form[action="{{ route('reports.index') }}"]').submit();
        });

        option = {
            tooltip: {
                trigger: 'axis'
            },
            xAxis: {
                type: 'category',
                data: dates
            },
            yAxis: {
                type: 'value'
            },
            series: [
                {
                    data: totals,
                    type: 'line',
                    smooth: true,
                    areaStyle: {}
                }
            ]
        };

        option && myChart.setOption(option);
    });
</script>
@endsection
