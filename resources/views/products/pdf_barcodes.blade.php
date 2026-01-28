<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Print Barcodes</title>
    <style>
        body {
            font-family: sans-serif;
            text-align: center;
        }
        .barcode-container {
            display: inline-block;
            width: 45%; /* 2 per row */
            margin: 10px;
            padding: 10px;
            border: 1px dashed #ccc;
            text-align: center;
            page-break-inside: avoid;
        }
        .product-name {
            font-weight: bold;
            font-size: 12px;
            margin-bottom: 5px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .barcode-img {
            width: 100%;
            height: auto;
            max-height: 50px;
        }
        .barcode-text {
            font-size: 10px;
            letter-spacing: 2px;
        }
        .price {
            font-size: 12px;
            margin-top: 5px;
        }
        @page {
            margin: 1cm;
        }
    </style>
</head>
<body>
    @foreach($products as $product)
        <div class="barcode-container">
            <div class="product-name">{{ $product->name }}</div>
            <img src="data:image/png;base64,{{ $product->barcode_image }}" class="barcode-img">
            <div class="barcode-text">{{ $product->barcode }}</div>
            <div class="price">Rp {{ number_format($product->price, 0, ',', '.') }}</div>
        </div>
    @endforeach
</body>
</html>
