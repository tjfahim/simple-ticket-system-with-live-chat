<template>
  <div class="d-flex vh-100">

    <!-- Main content -->
    <div class="flex-grow-1 d-flex flex-column">

      <!-- Content -->
      <main class="p-4 flex-grow-1 bg-light overflow-auto">

        <h3>Admin Ticket Dashboard</h3>

        <!-- Status Filter Tabs -->
        <div class="mb-3">
          <button
            v-for="s in statuses"
            :key="s"
            class="btn me-2"
            :class="activeStatus === s ? 'btn-primary' : 'btn-outline-secondary'"
            @click="activeStatus = s"
          >
            {{ s }}
          </button>
          <button class="btn btn-outline-dark" @click="activeStatus = 'All'">All</button>
        </div>

        <!-- Tickets List -->
        <div v-for="ticket in filteredTickets" :key="ticket.id" class="card mb-3 p-3 shadow-sm">
          <div class="d-flex justify-content-between align-items-center">
            <h5>{{ ticket.subject }}
              <span class="badge bg-info text-dark">{{ ticket.status }}</span>
            </h5>
          </div>
<p><strong>User:</strong> {{ ticket.user?.name || 'N/A' }}</p>
          <p><strong>Description:</strong> {{ ticket.description }}</p>
          <p><strong>Category:</strong> {{ ticket.category }} | <strong>Priority:</strong> {{ ticket.priority }}</p>

          <!-- Status Change -->
          <div class="mb-2">
            <label class="form-label">Change Status:</label>
            <select v-model="ticket.status" @change="updateTicketStatus(ticket)" class="form-select w-25">
              <option value="Open">Open</option>
              <option value="In Progress">In Progress</option>
              <option value="Resolved">Resolved</option>
              <option value="Closed">Closed</option>
            </select>
          </div>

          <!-- Comments -->
          <div class="mt-3">
            <h6>Comments</h6>
         <div v-for="comment in ticket.comments" :key="comment.id" class="border rounded p-2 mb-1 d-flex justify-content-between align-items-center">
  <div>
    <strong>{{ comment.user?.name || 'N/A' }}:</strong> {{ comment.comment }}
  </div>
  <button v-if="comment.user_id === user.id || user.role === 'admin'" @click="deleteComment(ticket.id, comment.id)" class="btn btn-sm btn-outline-danger">x</button>
</div>
            <form @submit.prevent="addComment(ticket.id)">
              <input v-model="commentText[ticket.id]" type="text" class="form-control mt-1 w-50" placeholder="Add comment..." required>
              <button type="submit" class="btn btn-sm btn-success mt-1">Add Comment</button>
            </form>
          </div>
        </div>

      </main>
    </div>
  </div>
</template>

<script>
import axios from "axios";

export default {
  data() {
    return {
      tickets: [],
      commentText: {},
      statuses: ['Open', 'In Progress', 'Resolved', 'Closed'],
      activeStatus: 'All',
      user: JSON.parse(localStorage.getItem('user') || '{}')
    };
  },
  mounted() {
    this.fetchTickets();
  },
computed: {
  filteredTickets() {
    return this.tickets
      .map(ticket => ({
        ...ticket,
        comments: ticket.comments || [],
        user: ticket.user || {}
      }))
      .filter(ticket => this.activeStatus === 'All' || ticket.status === this.activeStatus);
  }
},
  methods: {
    async fetchTickets() {
      const res = await axios.get("/api/tickets", {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
      });
      this.tickets = res.data;
      this.tickets.forEach(ticket => {
        this.commentText[ticket.id] = '';
      });
    },
    async updateTicketStatus(ticket) {
      await axios.put(`/api/tickets/${ticket.id}`, { status: ticket.status }, {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
      });
      this.fetchTickets();
    },
    async addComment(ticketId) {
      const text = this.commentText[ticketId];
      if (!text) return;
      await axios.post(`/api/tickets/${ticketId}/comments`, { comment: text }, {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
      });
      this.commentText[ticketId] = '';
      this.fetchTickets();
    },
    async deleteComment(ticketId, commentId) {
      await axios.delete(`/api/tickets/${ticketId}/comments/${commentId}`, {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
      });
      this.fetchTickets();
    }
  }
};
</script>

<style scoped>
.card {
  border-radius: 10px;
}
</style>
