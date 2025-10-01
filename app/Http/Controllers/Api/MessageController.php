<?php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Message;
use App\Models\Ticket;
use Illuminate\Http\Request;
use Pusher\Pusher;

class MessageController extends Controller
{
     public function conversationList(Request $request)
    {
        $user = $request->user();

        $tickets = $user->role === 'admin'
            ? Ticket::with(['messages' => fn($q) => $q->latest()])->latest()->get()
            : Ticket::where('user_id', $user->id)->with(['messages' => fn($q) => $q->latest()])->latest()->get();

        $data = $tickets->map(fn($ticket) => [
            'ticket_id' => $ticket->id,
            'subject' => $ticket->subject,
            'status' => $ticket->status,
            'last_message' => $ticket->messages->first()
                ? [
                    'id' => $ticket->messages->first()->id,
                    'message' => $ticket->messages->first()->message,
                    'user_name' => $ticket->messages->first()->user->name,
                    'created_at' => $ticket->messages->first()->created_at,
                ]
                : null
        ]);

        return response()->json($data);
    }

    public function messages(Request $request, Ticket $ticket)
    {
        $user = $request->user();

        if ($user->role !== 'admin' && $ticket->user_id !== $user->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $ticket->load(['messages.user']);
        return response()->json($ticket->messages);
    }

    public function sendMessage(Request $request, Ticket $ticket)
    {
        $user = $request->user();

        if ($user->role !== 'admin' && $ticket->user_id !== $user->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $data = $request->validate([
            'message' => 'required|string',
        ]);

        $message = Message::create([
            'ticket_id' => $ticket->id,
            'user_id' => $user->id,
            'message' => $data['message'],
        ]);

        $message->load('user');

        $pusher = new Pusher(
            env('PUSHER_APP_KEY'),
            env('PUSHER_APP_SECRET'),
            env('PUSHER_APP_ID'),
            [
                'cluster' => env('PUSHER_APP_CLUSTER'),
                'useTLS' => true,
            ]
        );

        $channelName = "ticket.{$ticket->id}";
        $pusher->trigger($channelName, 'new-message', [
            'ticket_id' => $ticket->id,
            'user_id' => $user->id,
            'user_name' => $user->name,
            'message' => $message->message,
            'id' => $message->id,
            'created_at' => $message->created_at,
        ]);

        return response()->json($message, 201);
    }
}
