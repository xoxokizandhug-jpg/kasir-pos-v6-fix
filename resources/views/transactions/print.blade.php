<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Struk #{{ $transaction->transaction_code }}</title>
    <style>
        body {
            font-family: 'Courier New', Courier, monospace;
            font-size: 10px;
            margin: 0;
            padding: 5px;
            width: 58mm; /* Standard thermal paper width */
            box-sizing: border-box;
        }
        .text-center { text-align: center; }
        .text-right { text-align: right; }
        .text-left { text-align: left; }
        .bold { font-weight: bold; }
        .dashed-line {
            border-top: 1px dashed black;
            margin: 5px 0;
            width: 100%;
        }
        .header {
            margin-bottom: 5px;
        }
        .store-name {
            font-size: 14px;
            font-weight: bold;
            margin-bottom: 2px;
        }
        .meta-info {
            display: flex;
            justify-content: space-between;
            font-size: 9px;
        }
        .item-row {
            margin-bottom: 2px;
        }
        .item-name {
            display: block;
            width: 100%;
        }
        .item-details {
            display: flex;
            justify-content: space-between;
        }
        .col-qty { width: 15%; text-align: center; }
        .col-price { width: 40%; text-align: right; }
        .col-total { width: 45%; text-align: right; }
        
        .totals-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 2px;
        }
        .footer {
            margin-top: 10px;
            text-align: center;
            font-size: 9px;
        }
        
        @media screen {
            html {
                background: #f0f0f0;
                display: flex;
                justify-content: center;
                padding-top: 20px;
            }
            body {
                background: #fff;
                box-shadow: 0 0 10px rgba(0,0,0,0.1);
            }
        }

        @media print {
            @page { margin: 0; size: auto; }
            body { padding: 0 5px; width: 58mm; }
            html { background: none; }
        }
    </style>
</head>
<body onload="window.print()">
    @php
        $setting = \App\Models\Setting::first();
    @endphp
    <!-- Header -->
    <div class="header text-center">
        @if($setting && $setting->app_logo)
            <img src="{{ asset($setting->app_logo) }}" alt="Logo" style="max-width: 50px; max-height: 50px; margin-bottom: 5px;">
        @endif
        <div class="store-name">{{ $setting->app_name ?? 'POS Application' }}</div>
        <div>{{ $setting->address ?? 'Alamat Toko Belum Diatur' }}</div>
        <div>{{ $setting->phone ?? '' }}</div>
    </div>

    <div class="dashed-line"></div>

    <!-- Transaction Meta -->
    <div class="meta-info">
        <span>{{ $transaction->created_at->format('d.m.y-H:i') }}</span>
        <span>{{ substr($transaction->transaction_code, -10) }}</span>
        <span>KASIR-01</span>
    </div>

    <div class="dashed-line"></div>

    <!-- Items -->
    @foreach($transaction->items as $item)
    <div class="item-row">
        <div class="item-name">{{ $item->product->name }}</div>
        <div class="item-details">
            <div class="col-qty">{{ $item->quantity }}</div>
            <div class="col-price">{{ number_format($item->price, 0, ',', '.') }}</div>
            <div class="col-total">{{ number_format($item->subtotal, 0, ',', '.') }}</div>
        </div>
    </div>
    @endforeach

    <div class="dashed-line"></div>

    <!-- Totals -->
    <div class="totals-row">
        <span>HARGA JUAL :</span>
        <span>{{ number_format($transaction->total_amount, 0, ',', '.') }}</span>
    </div>
    <!-- Since no discount, Total is same as Harga Jual -->
    <div class="dashed-line"></div>
    
    <div class="totals-row bold">
        <span>TOTAL      :</span>
        <span>{{ number_format($transaction->total_amount, 0, ',', '.') }}</span>
    </div>
    
    <div class="totals-row">
        <span>{{ strtoupper($transaction->payment_method) }}      :</span>
        <span>{{ number_format($transaction->pay_amount, 0, ',', '.') }}</span>
    </div>
    
    <div class="totals-row">
        <span>KEMBALI    :</span>
        <span>{{ number_format($transaction->change_amount, 0, ',', '.') }}</span>
    </div>

    <div class="totals-row">
        <span>PPN        :</span>
        <span>DPP={{ number_format($transaction->total_amount / 1.11, 0, ',', '.') }} PPN={{ number_format($transaction->total_amount - ($transaction->total_amount / 1.11), 0, ',', '.') }}</span>
    </div>

    <!-- Footer -->
    <div class="footer">
        <div>BCA PASPOR/SOLITAIRE-TRXID:{{ rand(100000,999999) }}</div>
        <div>NO: ************1234 PURCHASE:{{ number_format($transaction->total_amount, 0, ',', '.') }}</div>
        <br>
        <div>TERIMA KASIH. SELAMAT BELANJA KEMBALI</div>
        <div>LAYANAN KONSUMEN CHOWE'S MARKET</div>
        <div>SMS 0812 3456 7890 CALL 1500 888</div>
        <div>EMAIL: KONTAK@CHOWESMARKET.COM</div>
    </div>
</body>
</html>