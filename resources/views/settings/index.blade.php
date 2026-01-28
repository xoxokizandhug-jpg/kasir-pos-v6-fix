@extends('layouts.app')

@section('content')
<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card">
            <div class="card-header">Pengaturan Aplikasi</div>
            <div class="card-body">
                @if(session('success'))
                    <div class="alert alert-success">{{ session('success') }}</div>
                @endif

                <form action="{{ route('settings.update') }}" method="POST" enctype="multipart/form-data">
                    @csrf
                    <div class="mb-3">
                        <label>Nama Aplikasi</label>
                        <input type="text" name="app_name" class="form-control" value="{{ old('app_name', $setting->app_name) }}" required>
                    </div>

                    <div class="mb-3">
                        <label>Logo Aplikasi</label>
                        @if($setting->app_logo)
                            <div class="mb-2">
                                <img src="{{ asset($setting->app_logo) }}" alt="Logo" style="max-height: 100px;">
                            </div>
                        @endif
                        <input type="file" name="app_logo" class="form-control">
                        <small class="text-muted">Format: JPG, PNG. Max: 2MB.</small>
                    </div>

                    <div class="mb-3">
                        <label>Alamat Toko</label>
                        <textarea name="address" class="form-control" rows="3">{{ old('address', $setting->address) }}</textarea>
                    </div>

                    <div class="mb-3">
                        <label>Nomor Telepon</label>
                        <input type="text" name="phone" class="form-control" value="{{ old('phone', $setting->phone) }}">
                    </div>

                    <button type="submit" class="btn btn-primary">Simpan Pengaturan</button>
                    @if(auth()->user() && auth()->user()->role === \App\Models\User::ROLE_SUPERADMIN)
                        <a href="{{ route('backup.sql') }}" class="btn btn-outline-secondary ms-2">Backup Database (.sql)</a>
                    @endif
                </form>
            </div>
        </div>
    </div>
</div>
@endsection
