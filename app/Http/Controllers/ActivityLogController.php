<?php

namespace App\Http\Controllers;

use App\Models\ActivityLog;
use Illuminate\Http\Request;

class ActivityLogController extends Controller
{
    public function index()
    {
        $logs = ActivityLog::with('user')->latest()->paginate(20);
        return view('activity_logs.index', compact('logs'));
    }

    public function myLogs()
    {
        $logs = ActivityLog::where('user_id', auth()->id())
            ->latest()
            ->paginate(20);
            
        return view('activity_logs.index', compact('logs'));
    }
}
