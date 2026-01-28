<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;

class UserController extends Controller
{
    public function index()
    {
        // If logged in user is NOT superadmin, hide superadmin users
        if (auth()->user()->role !== User::ROLE_SUPERADMIN) {
            $users = User::where('role', '!=', User::ROLE_SUPERADMIN)->get();
        } else {
            $users = User::all();
        }
        return view('users.index', compact('users'));
    }

    public function create()
    {
        return view('users.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required',
            'email' => 'required|email|unique:users',
            'password' => 'required|min:6',
            'role' => 'required',
            'photo' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
        ]);

        $input = $request->all();
        $input['password'] = Hash::make($request->password);
        
        if ($request->hasFile('photo')) {
            $imageName = time().'.'.$request->photo->extension();  
            $request->photo->move(public_path('images/users'), $imageName);
            $input['photo'] = 'images/users/' . $imageName;
        }
        
        // Handle permissions
        if ($request->has('permissions')) {
            // Checkboxes send array of values if checked.
            // We need to map them to boolean true
            $perms = [];
            foreach ($request->permissions as $perm) {
                $perms[$perm] = true;
            }
            $input['permissions'] = $perms;
        }

        User::create($input);

        return redirect()->route('users.index')->with('success', 'User created successfully.');
    }

    public function edit(User $user)
    {
        return view('users.edit', compact('user'));
    }

    public function update(Request $request, User $user)
    {
        $request->validate([
            'name' => 'required',
            'email' => 'required|email|unique:users,email,'.$user->id,
            'role' => 'required',
            'photo' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
        ]);

        $input = $request->except(['password', 'permissions', 'photo']);

        if ($request->filled('password')) {
            $input['password'] = Hash::make($request->password);
        }

        if ($request->hasFile('photo')) {
            // Delete old photo if exists
            if ($user->photo && file_exists(public_path($user->photo))) {
                unlink(public_path($user->photo));
            }

            $imageName = time().'.'.$request->photo->extension();  
            $request->photo->move(public_path('images/users'), $imageName);
            $input['photo'] = 'images/users/' . $imageName;
        }

        // Handle permissions
        // Reset permissions or merge? usually full replace on edit
        $perms = [];
        if ($request->has('permissions')) {
            foreach ($request->permissions as $perm) {
                $perms[$perm] = true;
            }
        }
        $input['permissions'] = $perms;

        $user->update($input);

        return redirect()->route('users.index')->with('success', 'User updated successfully.');
    }

    public function destroy(User $user)
    {
        if (auth()->user()->role !== User::ROLE_SUPERADMIN) {
            abort(403);
        }
        
        $user->delete(); // Soft delete
        return redirect()->route('users.index')->with('success', 'User moved to trash successfully.');
    }

    public function trash()
    {
        if (auth()->user()->role !== User::ROLE_SUPERADMIN) {
            abort(403);
        }

        $users = User::onlyTrashed()->get();
        return view('users.trash', compact('users'));
    }

    public function restore($id)
    {
        if (auth()->user()->role !== User::ROLE_SUPERADMIN) {
            abort(403);
        }

        $user = User::onlyTrashed()->findOrFail($id);
        $user->restore();

        return redirect()->route('users.trash')->with('success', 'User restored successfully.');
    }

    public function forceDelete($id)
    {
        if (auth()->user()->role !== User::ROLE_SUPERADMIN) {
            abort(403);
        }

        $user = User::onlyTrashed()->findOrFail($id);

        if ($user->photo && file_exists(public_path($user->photo))) {
            unlink(public_path($user->photo));
        }

        $user->forceDelete();

        return redirect()->route('users.trash')->with('success', 'User permanently deleted.');
    }
}
