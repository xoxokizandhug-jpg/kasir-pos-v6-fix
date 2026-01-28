<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\PaymentMethod;

class PaymentMethodSeeder extends Seeder
{
    public function run(): void
    {
        $data = [
            ['name' => 'Cash', 'code' => 'cash', 'is_active' => true],
            ['name' => 'QRIS', 'code' => 'qris', 'is_active' => true],
            ['name' => 'Bank Mandiri', 'code' => 'mandiri', 'is_active' => true],
            ['name' => 'BCA', 'code' => 'bca', 'is_active' => true],
        ];
        foreach ($data as $d) {
            PaymentMethod::updateOrCreate(['code' => $d['code']], $d);
        }
    }
}
