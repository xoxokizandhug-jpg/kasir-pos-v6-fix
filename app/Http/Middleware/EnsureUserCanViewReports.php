<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use App\Models\User;

class EnsureUserCanViewReports
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $user = auth()->user();

        if (!$user) {
            abort(403);
        }

        // Allow Superadmin, Admin, and Manajer OR User with explicit 'reports' permission
        if (in_array($user->role, [User::ROLE_SUPERADMIN, User::ROLE_ADMIN, User::ROLE_MANAJER])) {
            return $next($request);
        }

        if ($user->hasPermission('reports') || $user->hasPermission('financial')) {
             return $next($request);
        }

        abort(403, 'Unauthorized action. You do not have permission to view reports.');
    }
}
