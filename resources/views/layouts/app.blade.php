<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Aplikasi Kasir</title>
    <link rel="stylesheet" href="{{ asset('assets/css/bootstrap.min.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/css/style.css') }}">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <style>
        /* Custom Overrides if needed, otherwise relying on style.css */
        body { 
            /* Background image is handled by style.css */
            min-height: 100vh;
        }
        .navbar {
            background: rgba(255, 255, 255, 0.9) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 15px 0;
        }
        .navbar-brand {
            font-weight: bold;
            color: #234ce3 !important;
            font-size: 24px;
        }
        .nav-link {
            font-weight: 600;
            color: #555 !important;
            padding: 10px 15px !important;
        }
        .nav-link:hover, .nav-link.active {
            color: #234ce3 !important;
        }
        .content-wrapper {
            padding: 30px 0;
            min-height: calc(100vh - 80px);
        }
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            background: rgba(255, 255, 255, 0.9);
            margin-bottom: 20px;
        }
        .barcode-print { display: none; }
        @media print {
            .no-print { display: none; }
            .barcode-print { display: block; }
            .content-wrapper { padding: 0; }
        }
    </style>
</head>
<body>
    @php
        $appSetting = \App\Models\Setting::first();
        $appName = $appSetting->app_name ?? 'Aplikasi Kasir';
        $appLogo = $appSetting && $appSetting->app_logo ? asset($appSetting->app_logo) : asset('assets/img/logo-icon.png');
    @endphp
    <nav class="navbar navbar-expand-lg navbar-light fixed-top no-print">
        <div class="container">
            <a class="navbar-brand" href="{{ route('dashboard') }}">
                <img src="{{ $appLogo }}" alt="Logo" height="30" class="d-inline-block align-text-top me-2">
                {{ $appName }}
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    @php
                        $user = auth()->user();
                    @endphp

                    @if($user->hasPermission('dashboard'))
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('dashboard') || request()->routeIs('dashboard.staff') ? 'active' : '' }}" href="{{ route('dashboard') }}">Dashboard</a>
                    </li>
                    @endif

                    @if($user->hasPermission('pos'))
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('pos.index') ? 'active' : '' }}" href="{{ route('pos.index') }}">Kasir</a>
                    </li>
                    @endif
                    
                    @if($user->hasPermission('products'))
                        <li class="nav-item">
                            <a class="nav-link {{ request()->routeIs('products.*') ? 'active' : '' }}" href="{{ route('products.index') }}">Produk</a>
                        </li>
                    @endif
                    
                    @if($user->hasPermission('transactions_history'))
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('transactions.history') ? 'active' : '' }}" href="{{ route('transactions.history') }}">Riwayat</a>
                    </li>
                    @endif

                    @if($user->hasPermission('users'))
                        <li class="nav-item">
                            <a class="nav-link {{ request()->routeIs('users.*') ? 'active' : '' }}" href="{{ route('users.index') }}">Users</a>
                        </li>
                    @endif

                    @if($user->hasPermission('settings') || $user->hasPermission('menu_access') || $user->hasPermission('log_all') || $user->hasPermission('categories') || $user->hasPermission('payment_methods') || $user->hasPermission('inventory'))
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle {{ request()->routeIs('settings.*') || request()->routeIs('menu_access.*') || request()->routeIs('activity_logs.*') || request()->routeIs('categories.*') || request()->routeIs('payment_methods.*') || request()->routeIs('inventory.*') ? 'active' : '' }}" href="#" id="systemDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            System
                        </a>
                        <ul class="dropdown-menu">
                            @if($user->hasPermission('settings'))
                            <li><a class="dropdown-item" href="{{ route('settings.index') }}">Pengaturan Aplikasi</a></li>
                            @endif
                            @if($user->hasPermission('menu_access'))
                            <li><a class="dropdown-item" href="{{ route('menu_access.index') }}">Hak Akses</a></li>
                            @endif
                            @if($user->hasPermission('log_all'))
                            <li><a class="dropdown-item" href="{{ route('activity_logs.index') }}">Log All</a></li>
                            @endif
                            @if($user->hasPermission('categories'))
                            <li><a class="dropdown-item" href="{{ route('categories.index') }}">Kategori Produk</a></li>
                            @endif
                            @if($user->hasPermission('payment_methods'))
                            <li><a class="dropdown-item" href="{{ route('payment_methods.index') }}">Metode Pembayaran</a></li>
                            @endif
                            @if($user->hasPermission('inventory'))
                            <li><a class="dropdown-item" href="{{ route('inventory.index') }}">Gudang: Barang Masuk</a></li>
                            @endif
                        </ul>
                    </li>
                    @endif

                    @if($user->hasPermission('reports'))
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle {{ request()->routeIs('reports.*') || request()->routeIs('profit.*') || request()->routeIs('financial.*') ? 'active' : '' }}" href="#" id="reportDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            Laporan
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="{{ route('reports.index') }}">Laporan Penjualan</a></li>
                            <li><a class="dropdown-item" href="{{ route('profit.index') }}">Laporan Laba/Rugi</a></li>
                            @if($user->hasPermission('financial'))
                            <li><a class="dropdown-item" href="{{ route('financial.index') }}">Laporan Keuangan</a></li>
                            @endif
                        </ul>
                    </li>
                    @endif

                    @if($user->hasPermission('log'))
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('activity_logs.my') ? 'active' : '' }}" href="{{ route('activity_logs.my') }}">Log Saya</a>
                    </li>
                    @endif
                </ul>
                
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            @if(auth()->check() && auth()->user()->photo)
                                <img src="{{ asset(auth()->user()->photo) }}" alt="User" width="30" height="30" class="rounded-circle me-1" style="object-fit: cover;">
                            @else
                                <img src="{{ asset('assets/img/user.jpg') }}" alt="User" width="30" height="30" class="rounded-circle me-1">
                            @endif
                            {{ Auth::user()->name ?? 'User' }}
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="navbarDropdown">
                            <li><a class="dropdown-item" href="#">Profile</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <form action="{{ route('logout') }}" method="POST">
                                    @csrf
                                    <button type="submit" class="dropdown-item">Logout</button>
                                </form>
                            </li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="content-wrapper" style="padding-top: 100px;">
        <div class="container">
            @if(session('success'))
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    {{ session('success') }}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            @endif
            @if(session('error'))
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    {{ session('error') }}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            @endif
            @yield('content')
        </div>
    </div>

    <script src="{{ asset('assets/js/jquery-3.6.0.min.js') }}"></script>
    <script src="{{ asset('assets/js/bootstrap.bundle.min.js') }}"></script>
    @yield('scripts')
</body>
</html>
