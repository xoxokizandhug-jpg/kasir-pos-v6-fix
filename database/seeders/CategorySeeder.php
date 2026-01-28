<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Category;

class CategorySeeder extends Seeder
{
    public function run(): void
    {
        $defaults = ['Makanan', 'Minuman', 'ATK', 'Kebutuhan Rumah Tangga'];
        foreach ($defaults as $name) {
            Category::firstOrCreate(['name' => $name], ['description' => null]);
        }
    }
}
