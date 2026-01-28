@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header bg-white">
        <h3>Laporan Keuntungan (Profit)</h3>
    </div>
    <div class="card-body">
        <form action="{{ route('profit.index') }}" method="GET" class="row g-3 mb-4">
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
                <button type="submit" class="btn btn-primary">Filter</button>
            </div>
        </form>

        <div class="row">
            <div class="col-md-3">
                <div class="card text-white bg-primary mb-3">
                    <div class="card-header">Pendapatan Kotor (Omset)</div>
                    <div class="card-body">
                        <h4 class="card-title">Rp {{ number_format($totalRevenue, 0, ',', '.') }}</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-white bg-warning mb-3">
                    <div class="card-header">Modal Barang (COGS)</div>
                    <div class="card-body">
                        <h4 class="card-title">Rp {{ number_format($totalCOGS, 0, ',', '.') }}</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-white bg-danger mb-3">
                    <div class="card-header">Biaya Operasional</div>
                    <div class="card-body">
                        <h4 class="card-title">Rp {{ number_format($totalExpenses, 0, ',', '.') }}</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-white bg-success mb-3">
                    <div class="card-header">Keuntungan Bersih (Profit)</div>
                    <div class="card-body">
                        <h4 class="card-title">Rp {{ number_format($netProfit, 0, ',', '.') }}</h4>
                    </div>
                </div>
            </div>
        </div>

        <div class="d-flex gap-2 mt-3">
            <a href="{{ route('profit.print', ['start_date' => $startDate, 'end_date' => $endDate]) }}" target="_blank" class="btn btn-outline-secondary">Print Diagram Bar</a>
            <a href="{{ route('profit.pdf', ['start_date' => $startDate, 'end_date' => $endDate]) }}" target="_blank" class="btn btn-outline-danger">Export PDF (Diagram Bar)</a>
            <a href="{{ route('profit.excel', ['start_date' => $startDate, 'end_date' => $endDate]) }}" class="btn btn-outline-success">Export Excel (CSV)</a>
        </div>

        <div class="alert alert-light border mt-3">
            <strong>Rumus:</strong> Keuntungan Bersih = Pendapatan Kotor - Modal Barang - Biaya Operasional
        </div>
    </div>
</div>
@endsection

@section('scripts')
@endsection
