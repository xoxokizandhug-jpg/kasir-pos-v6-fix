@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header">Print Laporan Penjualan (Diagram Batang)</div>
    <div class="card-body">
        <div id="barChart" style="width:100%;height:420px;"></div>
        <div class="mt-3">
            <button onclick="window.print()" class="btn btn-primary no-print">Print</button>
        </div>
    </div>
@endsection

@section('scripts')
<script src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
<script>
    const dates = @json($chartDates);
    const totals = @json($chartTotals);
    var chart = echarts.init(document.getElementById('barChart'));
    chart.setOption({
        title: { text: 'Penjualan Harian' },
        tooltip: {},
        xAxis: { type: 'category', data: dates },
        yAxis: { type: 'value' },
        series: [{ type: 'bar', data: totals }]
    });
</script>
@endsection
