@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h1>Manajemen User</h1>
    <div>
        @if(auth()->user()->role === \App\Models\User::ROLE_SUPERADMIN)
            <a href="{{ route('users.trash') }}" class="btn btn-warning me-2">Lihat Sampah</a>
        @endif
        <a href="{{ route('users.create') }}" class="btn btn-primary">Tambah User</a>
    </div>
</div>

<table class="table table-bordered">
    <thead>
        <tr>
            <th>Foto</th>
            <th>Nama</th>
            <th>Email</th>
            <th>Role</th>
            <th>Aksi</th>
        </tr>
    </thead>
    <tbody>
        @foreach($users as $user)
        <tr>
            <td>
                @if($user->photo)
                    <img src="{{ asset($user->photo) }}" alt="Foto Profil" width="50" height="50" class="rounded-circle">
                @else
                    <span class="text-muted">No Photo</span>
                @endif
            </td>
            <td>{{ $user->name }}</td>
            <td>{{ $user->email }}</td>
            <td>
                <span class="badge {{ $user->role == 'admin' ? 'bg-danger' : 'bg-success' }}">
                    {{ ucfirst($user->role) }}
                </span>
            </td>
            <td>
                <a href="{{ route('users.edit', $user->id) }}" class="btn btn-sm btn-warning">Edit</a>
                @if(auth()->user()->role === \App\Models\User::ROLE_SUPERADMIN && auth()->id() != $user->id)
                    <form action="{{ route('users.destroy', $user->id) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin ingin menghapus user ini?')">
                        @csrf
                        @method('DELETE')
                        <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                    </form>
                @endif
            </td>
        </tr>
        @endforeach
    </tbody>
</table>
@endsection
