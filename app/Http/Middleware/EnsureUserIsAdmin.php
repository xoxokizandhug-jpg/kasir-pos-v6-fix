<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use App\Models\User;

class EnsureUserIsAdmin
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        // Allow Superadmin and Admin
        if (!auth()->check() || !in_array(auth()->user()->role, [User::ROLE_SUPERADMIN, User::ROLE_ADMIN])) {
            abort(403, 'Unauthorized action. Only Admin/Superadmin can access this.');
        }
        return $next($request);
    }
}
