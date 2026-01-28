<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\RolePermission;
use Illuminate\Http\Request;

class MenuAccessController extends Controller
{
    public function index()
    {
        // Define roles to be managed (exclude superadmin as they have full access)
        $roles = [
            User::ROLE_ADMIN,
            User::ROLE_LEADER_KASIR,
            User::ROLE_KASIR,
            User::ROLE_MANAJER,
        ];

        // Define available permissions based on features
        $menus = [
            'dashboard' => 'Dashboard',
            'pos' => 'POS (Kasir)',
            'products' => 'Gudang (Lihat Produk)',
            'products_manage' => 'Gudang (Kelola: Tambah/Edit)',
            'categories' => 'Kategori',
            'payment_methods' => 'Metode Pembayaran',
            'inventory' => 'Stok Masuk (Inventory)',
            'transactions_history' => 'Riwayat Transaksi',
            'reports' => 'Laporan (Penjualan/Laba Rugi)',
            'financial' => 'Laporan Keuangan',
            'users' => 'Kelola Pengguna',
            'settings' => 'Pengaturan Aplikasi',
            'menu_access' => 'Hak Akses',
            'log_all' => 'Log Aktivitas (All)',
            'log' => 'Log Saya',
        ];

        // Fetch existing permissions for roles
        $rolePermissions = RolePermission::whereIn('role_name', $roles)->get()->keyBy('role_name');

        return view('menu_access.index', compact('roles', 'menus', 'rolePermissions'));
    }

    public function update(Request $request)
    {
        $permissions = $request->input('permissions', []);

        foreach ($permissions as $roleName => $rolePerms) {
            RolePermission::updateOrCreate(
                ['role_name' => $roleName],
                ['permissions' => array_keys($rolePerms)] // Store only the checked keys
            );
        }

        // Handle roles that might have all permissions unchecked (not in request)
        $allRoles = [
            User::ROLE_ADMIN,
            User::ROLE_LEADER_KASIR,
            User::ROLE_KASIR,
            User::ROLE_MANAJER,
        ];
        
        foreach ($allRoles as $role) {
            if (!isset($permissions[$role])) {
                RolePermission::updateOrCreate(
                    ['role_name' => $role],
                    ['permissions' => []]
                );
            }
        }

        return redirect()->back()->with('success', 'Hak akses berhasil disimpan.');
    }
}
