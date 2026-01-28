@extends('layouts.app')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h1>Sampah Pengguna (Deleted)</h1>
    <a href="{{ route('users.index') }}" class="btn btn-secondary">Kembali ke Users</a>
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
        @forelse($users as $user)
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
                <form action="{{ route('users.restore', $user->id) }}" method="POST" class="d-inline">
                    @csrf
                    <button type="submit" class="btn btn-sm btn-success">Restore</button>
                </form>
                <form action="{{ route('users.force_delete', $user->id) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin ingin menghapus PERMANEN? Data tidak bisa dikembalikan!')">
                    @csrf
                    @method('DELETE')
                    <button type="submit" class="btn btn-sm btn-danger">Hapus Permanen</button>
                </form>
            </td>
        </tr>
        @empty
        <tr>
            <td colspan="5" class="text-center">Tidak ada user di sampah.</td>
        </tr>
        @endforelse
    </tbody>
</table>
@endsection
