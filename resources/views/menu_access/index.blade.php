@extends('layouts.app')

@section('content')
<div class="container-fluid">
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3>Hak Akses Menu</h3>
                    <p class="text-muted mb-0">Sistem Pengaduan Bullying — Administrator (Admin)</p>
                </div>
                <div class="card-body">
                    @if(session('success'))
                        <div class="alert alert-success">{{ session('success') }}</div>
                    @endif

                    <form action="{{ route('menu_access.update') }}" method="POST">
                        @csrf
                        <div class="table-responsive">
                            <h5 class="mb-3">Pengaturan Hak Akses Menu</h5>
                            <table class="table table-bordered table-striped text-center align-middle">
                                <thead class="table-light">
                                    <tr>
                                        <th class="text-start">Level</th>
                                        @foreach($menus as $key => $label)
                                            <th>{{ $label }}</th>
                                        @endforeach
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach($roles as $role)
                                    <tr>
                                        <td class="text-start fw-bold">{{ ucfirst(str_replace('_', ' ', $role)) }}</td>
                                        @foreach($menus as $key => $label)
                                            @php
                                                $isChecked = false;
                                                if(isset($rolePermissions[$role])) {
                                                    $isChecked = in_array($key, $rolePermissions[$role]->permissions ?? []);
                                                }
                                            @endphp
                                            <td>
                                                <input class="form-check-input" type="checkbox" 
                                                       name="permissions[{{ $role }}][{{ $key }}]" 
                                                       value="1" 
                                                       {{ $isChecked ? 'checked' : '' }}>
                                            </td>
                                        @endforeach
                                    </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </div>
                        
                        <div class="mt-3">
                            <p class="text-muted fst-italic">Centang menu untuk mengaktifkan akses pada level terkait.</p>
                            <div class="text-end">
                                <button type="submit" class="btn btn-primary px-4">Simpan Hak Akses</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
