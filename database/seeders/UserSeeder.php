<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Superadmin
        User::updateOrCreate(
            ['email' => 'superadmin@gmail.com'],
            [
                'name' => 'Superadmin',
                'password' => Hash::make('password'),
                'role' => User::ROLE_SUPERADMIN,
                'permissions' => [
                    'dashboard.view' => true,
                    'kasir.access' => true,
                    'produk.view' => true,
                    'produk.create' => true,
                    'produk.edit' => true,
                    'produk.delete' => true, // Soft delete allowed
                    'users.manage' => true,
                    'reports.view' => true,
                    'settings.manage' => true,
                ],
            ]
        );

        // Admin
        User::updateOrCreate(
            ['email' => 'admin@gmail.com'],
            [
                'name' => 'Administrator',
                'password' => Hash::make('password'),
                'role' => User::ROLE_ADMIN,
                'permissions' => [
                    'dashboard.view' => true,
                    'kasir.access' => true,
                    'produk.view' => true,
                    'produk.create' => true,
                    'produk.edit' => true,
                    'produk.delete' => false, // Cannot soft delete
                    'users.manage' => true,
                    'reports.view' => true,
                    'settings.manage' => true,
                ],
            ]
        );

        // Leader Kasir
        User::updateOrCreate(
            ['email' => 'leaderkasir@gmail.com'],
            [
                'name' => 'Leader Kasir',
                'password' => Hash::make('password'),
                'role' => User::ROLE_LEADER_KASIR,
                'permissions' => [
                    'dashboard.view' => false,
                    'kasir.access' => true,
                    'kasir.void' => true, // Can void
                    'produk.view' => false,
                    'users.manage' => false,
                    'reports.view' => false,
                ],
            ]
        );

        // Kasir Biasa
        User::updateOrCreate(
            ['email' => 'kasir@gmail.com'],
            [
                'name' => 'Kasir',
                'password' => Hash::make('password'),
                'role' => User::ROLE_KASIR,
                'permissions' => [
                    'dashboard.view' => false,
                    'kasir.access' => true,
                    'kasir.void' => false, // Cannot void
                    'produk.view' => false,
                    'users.manage' => false,
                    'reports.view' => false,
                ],
            ]
        );

        // Manajer
        User::updateOrCreate(
            ['email' => 'manajer@gmail.com'],
            [
                'name' => 'Manajer',
                'password' => Hash::make('password'),
                'role' => User::ROLE_MANAJER,
                'permissions' => [
                    'dashboard.view' => true,
                    'kasir.access' => false,
                    'produk.view' => false,
                    'users.manage' => false,
                    'reports.view' => true,
                    'inventory.read' => true,
                    'inventory.create' => true,
                ],
            ]
        );
    }
}
