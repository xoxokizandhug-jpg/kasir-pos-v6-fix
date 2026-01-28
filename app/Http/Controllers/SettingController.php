<?php

namespace App\Http\Controllers;

use App\Models\Setting;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class SettingController extends Controller
{
    public function index()
    {
        $setting = Setting::first();
        if (!$setting) {
            $setting = Setting::create([
                'app_name' => 'POS Application',
            ]);
        }
        return view('settings.index', compact('setting'));
    }

    public function update(Request $request)
    {
        $request->validate([
            'app_name' => 'required|string|max:255',
            'app_logo' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            'address' => 'nullable|string',
            'phone' => 'nullable|string',
        ]);

        $setting = Setting::first();
        if (!$setting) {
            $setting = new Setting();
        }

        $input = $request->except(['app_logo']);

        if ($request->hasFile('app_logo')) {
            // Delete old logo
            if ($setting->app_logo && file_exists(public_path($setting->app_logo))) {
                unlink(public_path($setting->app_logo));
            }

            $imageName = time().'.'.$request->app_logo->extension();  
            $request->app_logo->move(public_path('images/settings'), $imageName);
            $input['app_logo'] = 'images/settings/' . $imageName;
        }

        $setting->fill($input);
        $setting->save();

        return redirect()->route('settings.index')->with('success', 'Pengaturan berhasil disimpan.');
    }
}
