<?php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\MessageController;
use App\Http\Controllers\Api\TicketController;
use Illuminate\Support\Facades\Route;

// API routes
Route::middleware('api')->prefix('api')->group(function () {
    Route::post('/register', [AuthController::class, 'register']);
    Route::post('/login', [AuthController::class, 'login']);

    Route::middleware('auth:sanctum')->group(function () {
        Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/conversations', [MessageController::class, 'conversationList']);
    Route::get('/tickets/{ticket}/messages', [MessageController::class, 'messages']);
    Route::post('/tickets/{ticket}/messages', [MessageController::class, 'sendMessage']);

        Route::get('/admin', function () {
            return response()->json(['message' => 'Welcome Admin']);
        })->middleware('role:admin');

        Route::get('/customer', function () {
            return response()->json(['message' => 'Welcome Customer']);
        })->middleware('role:customer');
            // Tickets
        Route::get('/tickets', [TicketController::class, 'index']);
        Route::post('/tickets', [TicketController::class, 'store']);
        Route::get('/tickets/{ticket}', [TicketController::class, 'show']);
        Route::put('/tickets/{ticket}', [TicketController::class, 'update']);
        Route::delete('/tickets/{ticket}', [TicketController::class, 'destroy']);

            // Comments
        Route::get('/tickets/{ticket}/comments', [TicketController::class, 'comments']);
        Route::post('/tickets/{ticket}/comments', [TicketController::class, 'addComment']);
        Route::delete('/tickets/{ticket}/comments/{comment}', [TicketController::class, 'deleteComment']);

    });
});

// Catch-all for Vue SPA
Route::get('/{any}', function () {
    return view('welcome');
})->where('any', '.*');
