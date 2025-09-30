<?php

use App\Http\Controllers\Api\AuthController;
use Illuminate\Support\Facades\Route;

// API routes
Route::middleware('api')->prefix('api')->group(function () {
    Route::post('/register', [AuthController::class, 'register']);
    Route::post('/login', [AuthController::class, 'login']);

    Route::middleware('auth:sanctum')->group(function () {
        Route::post('/logout', [AuthController::class, 'logout']);

        Route::get('/admin', function () {
            return response()->json(['message' => 'Welcome Admin']);
        })->middleware('role:admin');

        Route::get('/customer', function () {
            return response()->json(['message' => 'Welcome Customer']);
        })->middleware('role:customer');
            // Tickets
        Route::get('/tickets', [TicketController::class, 'index']); // List tickets
        Route::post('/tickets', [TicketController::class, 'store']); // Create
        Route::get('/tickets/{ticket}', [TicketController::class, 'show']); // View
        Route::put('/tickets/{ticket}', [TicketController::class, 'update']); // Update
        Route::delete('/tickets/{ticket}', [TicketController::class, 'destroy']); // Delete

        // Comments
        Route::get('/tickets/{ticket}/comments', [CommentController::class, 'index']);
        Route::post('/tickets/{ticket}/comments', [CommentController::class, 'store']);
    });
});

// Catch-all for Vue SPA
Route::get('/{any}', function () {
    return view('welcome');
})->where('any', '.*');
