@extends('layouts.app')

@section('content')
<h1>Tambah User</h1>
<form action="{{ route('users.store') }}" method="POST" enctype="multipart/form-data">
    @csrf
    <div class="row">
        <div class="col-md-6">
            <div class="mb-3">
                <label>Nama</label>
                <input type="text" name="name" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Email</label>
                <input type="email" name="email" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Hak Akses (Role)</label>
                <select name="role" class="form-control" required>
                    <option value="kasir">Kasir</option>
                    <option value="leader_kasir">Leader Kasir</option>
                    <option value="admin">Admin</option>
                    <option value="manajer">Manajer</option>
                    @if(auth()->user()->role === 'superadmin')
                        <option value="superadmin">Superadmin</option>
                    @endif
                </select>
            </div>
            <div class="mb-3">
                <label>Foto Profil</label>
                <input type="file" name="photo" class="form-control">
            </div>
        </div>
        <div class="col-md-6">
            <label>Permissions</label>
            <div class="card p-3" style="max-height: 400px; overflow-y: auto;">
                @php
                    $permissions = [
                        'dashboard.view',
                        'kasir.access',
                        'produk.view',
                        'produk.create',
                        'produk.edit',
                        'produk.delete',
                        'users.manage'
                    ];
                @endphp
                @foreach($permissions as $perm)
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="permissions[]" value="{{ $perm }}" id="perm_{{ $perm }}">
                    <label class="form-check-label" for="perm_{{ $perm }}">
                        {{ $perm }}
                    </label>
                </div>
                @endforeach
            </div>
        </div>
    </div>
    
    <button type="submit" class="btn btn-primary mt-3">Simpan</button>
    <a href="{{ route('users.index') }}" class="btn btn-secondary mt-3">Batal</a>
</form>
@endsection
