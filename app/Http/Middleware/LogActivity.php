<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use App\Models\ActivityLog;
use Illuminate\Support\Facades\Auth;

class LogActivity
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $response = $next($request);

        // Log POST, PUT, DELETE, PATCH requests
        // Also log login/logout specifically if handled by controllers, but usually those are POST
        if (in_array($request->method(), ['POST', 'PUT', 'PATCH', 'DELETE'])) {
            $user = Auth::user();
            
            // For login requests, user might not be authenticated yet in the request flow if this runs after, 
            // but usually middleware runs before controller, and after response is generated.
            // If it's a login attempt, we might want to log it differently or rely on events.
            // For simplicity, we log authenticated actions.
            
            if ($user) {
                $path = $request->path();
                $action = $request->method();
                
                // Try to get a more descriptive module name
                $module = $this->getModuleName($path);
                
                // Filter sensitive data
                $data = $request->except(['password', 'password_confirmation', '_token']);
                $description = !empty($data) ? json_encode($data) : 'No data';
                
                // Truncate description if too long
                if (strlen($description) > 65000) {
                    $description = substr($description, 0, 65000) . '...';
                }

                ActivityLog::create([
                    'user_id' => $user->id,
                    'action' => $action,
                    'module' => $module,
                    'description' => $description,
                    'ip_address' => $request->ip(),
                    'user_agent' => $request->userAgent(),
                ]);
            }
        }

        return $response;
    }

    private function getModuleName($path)
    {
        $segments = explode('/', $path);
        if (isset($segments[0])) {
            return ucfirst($segments[0]);
        }
        return 'General';
    }
}
