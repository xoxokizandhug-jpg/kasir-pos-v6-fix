<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cetak Barcode</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            background: #fff;
            margin: 0;
            padding: 20px;
        }
        .barcode-container {
            display: inline-block;
            margin: 15px;
            padding: 10px;
            text-align: center;
            border: 1px dashed #ccc; /* Helper for cutting, optional */
            page-break-inside: avoid;
        }
        .product-name {
            font-weight: bold;
            font-size: 12px;
            margin-bottom: 5px;
            max-width: 150px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .price {
            font-size: 12px;
            margin-top: 2px;
        }
        
        /* Screen Only Elements */
        .screen-controls {
            margin-bottom: 20px;
            padding: 20px;
            background: #f8f9fa;
            border-bottom: 1px solid #ddd;
        }
        .btn {
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border: none;
            border-radius: 5px;
            color: white;
            text-decoration: none;
            display: inline-block;
            margin: 0 5px;
        }
        .btn-print { background-color: #007bff; }
        .btn-back { background-color: #6c757d; }

        @media print {
            .screen-controls { display: none !important; }
            body { padding: 0; margin: 0; }
            .barcode-container { 
                border: none; /* Remove border for final print if desired, or keep */
                margin: 10px;
            }
            @page {
                margin: 1cm;
            }
        }
    </style>
    <script src="{{ asset('assets/js/JsBarcode.all.min.js') }}"></script>
</head>
<body>
    <div class="screen-controls">
        <h3>Preview Cetak Barcode</h3>
        <p>Gunakan fitur "Save as PDF" di dialog print untuk menyimpan sebagai PDF.</p>
        <button onclick="window.print()" class="btn btn-print">Cetak / Simpan PDF</button>
        <a href="{{ route('products.index') }}" class="btn btn-back">Kembali</a>
    </div>

    <div id="barcode-area">
    @foreach($products as $product)
        <div class="barcode-container">
            <div class="product-name">{{ $product->name }}</div>
            <svg class="barcode"
                 jsbarcode-format="CODE128"
                 jsbarcode-value="{{ $product->barcode }}"
                 jsbarcode-textmargin="0"
                 jsbarcode-fontoptions="bold"
                 jsbarcode-height="40"
                 jsbarcode-width="1.5"
                 jsbarcode-displayValue="true">
            </svg>
            <div class="price">Rp {{ number_format($product->price, 0, ',', '.') }}</div>
        </div>
    @endforeach
    </div>

    <script>
        JsBarcode(".barcode").init();
    </script>
</body>
</html>
