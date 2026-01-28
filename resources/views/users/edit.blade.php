@extends('layouts.app')

@section('content')
<div class="card">
    <div class="card-header bg-primary text-white">
        Edit Pengguna
    </div>
    <div class="card-body">
        <form action="{{ route('users.update', $user->id) }}" method="POST" enctype="multipart/form-data">
            @csrf
            @method('PUT')
            <div class="row">
                <div class="col-md-6">
                    <div class="mb-3">
                        <label>Nama</label>
                        <input type="text" name="name" class="form-control" value="{{ $user->name }}" required>
                    </div>
                    <div class="mb-3">
                        <label>Email</label>
                        <input type="email" name="email" class="form-control" value="{{ $user->email }}" required>
                    </div>
                    <div class="mb-3">
                        <label>Password (Kosongkan jika tidak diubah)</label>
                        <input type="password" name="password" class="form-control">
                    </div>
                    <div class="mb-3">
                        <label>Hak Akses (Role)</label>
                        <select name="role" class="form-control" required>
                            <option value="kasir" {{ $user->role == 'kasir' ? 'selected' : '' }}>Kasir</option>
                            <option value="leader_kasir" {{ $user->role == 'leader_kasir' ? 'selected' : '' }}>Leader Kasir</option>
                            <option value="admin" {{ $user->role == 'admin' ? 'selected' : '' }}>Admin</option>
                            <option value="manajer" {{ $user->role == 'manajer' ? 'selected' : '' }}>Manajer</option>
                            @if(auth()->user()->role === 'superadmin')
                                <option value="superadmin" {{ $user->role == 'superadmin' ? 'selected' : '' }}>Superadmin</option>
                            @endif
                        </select>
                    </div>
                    <div class="mb-3">
                        <label>Foto Profil</label>
                        <input type="file" name="photo" class="form-control">
                        @if($user->photo)
                            <div class="mt-2">
                                <img src="{{ asset($user->photo) }}" alt="Current Photo" width="100" class="rounded-circle">
                            </div>
                        @endif
                    </div>
                </div>
                <div class="col-md-6">
                    <label>Permissions</label>
                    <div class="card p-3 bg-dark text-white" style="max-height: 400px; overflow-y: auto;">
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
                            $userPerms = $user->permissions ?? [];
                        @endphp
                        @foreach($permissions as $perm)
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="permissions[]" value="{{ $perm }}" id="perm_{{ $perm }}" 
                                {{ isset($userPerms[$perm]) && $userPerms[$perm] ? 'checked' : '' }}>
                            <label class="form-check-label" for="perm_{{ $perm }}">
                                {{ $perm }}
                            </label>
                        </div>
                        @endforeach
                    </div>
                </div>
            </div>
            
            <button type="submit" class="btn btn-primary mt-3">Update</button>
            <a href="{{ route('users.index') }}" class="btn btn-secondary mt-3">Batal</a>
        </form>
    </div>
</div>
@endsection
