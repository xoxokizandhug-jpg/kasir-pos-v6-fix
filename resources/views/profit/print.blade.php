@extends('layouts.print')

@section('content')
<div class="card border-0 shadow-none">
    <div class="card-header bg-white border-0 text-center">
        <h3>Laporan Keuntungan (Profit)</h3>
    </div>
    <div class="card-body">
        <div id="barChart" style="width:100%;height:420px;"></div>
    </div>
</div>
@endsection

@section('scripts')
<script src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
<script>
    const totalRevenue = {{ $totalRevenue }};
    const totalCOGS = {{ $totalCOGS }};
    const totalExpenses = {{ $totalExpenses }};
    const netProfit = {{ $netProfit }};
    var chart = echarts.init(document.getElementById('barChart'));
    chart.setOption({
        animation: false, // Disable animation for print
        title: { text: 'Bar Keuangan', left: 'center' },
        tooltip: {},
        xAxis: { data: ['Omset', 'Modal (COGS)', 'Biaya', 'Profit'] },
        yAxis: {},
        series: [{ 
            type: 'bar', 
            data: [
                {value: totalRevenue, itemStyle: {color: '#0d6efd'}},
                {value: totalCOGS, itemStyle: {color: '#ffc107'}},
                {value: totalExpenses, itemStyle: {color: '#dc3545'}},
                {value: netProfit, itemStyle: {color: '#198754'}}
            ],
            label: {
                show: true,
                position: 'top',
                formatter: function(params) {
                    return 'Rp ' + params.value.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
                }
            }
        }]
    });
</script>
@endsection
