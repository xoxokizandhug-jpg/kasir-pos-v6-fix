<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use App\Models\User;

class EnsureUserCanAccessPos
{
    public function handle(Request $request, Closure $next): Response
    {
        $user = auth()->user();

        if (!$user) {
            abort(403);
        }

        if (in_array($user->role, [
            User::ROLE_SUPERADMIN,
            User::ROLE_ADMIN,
            User::ROLE_LEADER_KASIR,
            User::ROLE_KASIR,
        ])) {
            return $next($request);
        }

        if ($user->hasPermission('pos')) {
            return $next($request);
        }

        abort(403, 'Unauthorized action. Hanya kasir/leader/admin yang bisa akses POS.');
    }
}
