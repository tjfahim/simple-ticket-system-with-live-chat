<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Ticket;
use App\Models\Comment;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class TicketController extends Controller
{
    // List tickets
    public function index(Request $request)
    {
        $user = $request->user();

        if ($user->role === 'admin') {
            $tickets = Ticket::with('user', 'comments.user')->latest()->get();
        } else {
            $tickets = Ticket::where('user_id', $user->id)
                ->with('user', 'comments.user')
                ->latest()
                ->get();
        }

        return response()->json($tickets);
    }

    // Create ticket
    public function store(Request $request)
    {
        $data = $request->validate([
            'subject' => 'required|string',
            'description' => 'required|string',
            'category' => 'required|string',
            'priority' => 'required|in:Low,Medium,High',
            'attachment' => 'nullable|file|max:2048',
        ]);

        $data['user_id'] = $request->user()->id;

        if ($request->hasFile('attachment')) {
            $data['attachment'] = $request->file('attachment')->store('attachments', 'public');
        }

        $ticket = Ticket::create($data);

        return response()->json($ticket, 201);
    }

    // View single ticket
    public function show(Request $request, Ticket $ticket)
    {
        $user = $request->user();

        if ($user->role !== 'admin' && $ticket->user_id !== $user->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $ticket->load('comments.user');

        return response()->json($ticket);
    }

    // Update ticket
    public function update(Request $request, Ticket $ticket)
    {
        $user = $request->user();

        if ($user->role !== 'admin' && $ticket->user_id !== $user->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $data = $request->validate([
            'subject' => 'sometimes|string',
            'description' => 'sometimes|string',
            'category' => 'sometimes|string',
            'priority' => 'sometimes|in:Low,Medium,High',
            'status' => 'sometimes|in:Open,In Progress,Resolved,Closed',
            'attachment' => 'nullable|file|max:2048',
        ]);

        if ($request->hasFile('attachment')) {
            // Delete old attachment if exists
            if ($ticket->attachment) {
                Storage::disk('public')->delete($ticket->attachment);
            }
            $data['attachment'] = $request->file('attachment')->store('attachments', 'public');
        }

        $ticket->update($data);

        return response()->json($ticket);
    }

    // Delete ticket
    public function destroy(Request $request, Ticket $ticket)
    {
        $user = $request->user();

        if ($user->role !== 'admin' && $ticket->user_id !== $user->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        // Delete attachment if exists
        if ($ticket->attachment) {
            Storage::disk('public')->delete($ticket->attachment);
        }

        $ticket->delete();

        return response()->json(['message' => 'Ticket deleted']);
    }

    // List comments for a ticket
    public function comments(Request $request, Ticket $ticket)
    {
        $user = $request->user();

        if ($user->role !== 'admin' && $ticket->user_id !== $user->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $comments = $ticket->comments()->with('user')->get();

        return response()->json($comments);
    }

    // Add comment to a ticket
    public function addComment(Request $request, Ticket $ticket)
    {
        $user = $request->user();

        if ($user->role !== 'admin' && $ticket->user_id !== $user->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $data = $request->validate([
            'comment' => 'required|string',
        ]);

        $comment = Comment::create([
            'ticket_id' => $ticket->id,
            'user_id' => $user->id,
            'comment' => $data['comment'],
        ]);

        $comment->load('user');

        return response()->json($comment, 201);
    }
    public function deleteComment(Request $request, Ticket $ticket, Comment $comment)
{
    $user = $request->user();
    if ($comment->user_id !== $user->id && $user->role !== 'admin') {
        return response()->json(['message' => 'Unauthorized'], 403);
    }

    $comment->delete();
    return response()->json(['message' => 'Comment deleted']);
}
}
