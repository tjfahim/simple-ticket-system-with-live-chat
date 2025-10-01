<template>
  <div class="d-flex vh-100">

    <!-- Main content -->
    <div class="flex-grow-1 d-flex flex-column">

      <!-- Content -->
      <main class="p-4 flex-grow-1 bg-light overflow-auto">

        <!-- Create Ticket -->
        <div class="card mb-4 p-3 shadow-sm">
          <h5>Create Ticket</h5>
          <form @submit.prevent="createTicket" enctype="multipart/form-data">
            <div class="mb-2">
              <input v-model="newTicket.subject" type="text" class="form-control" placeholder="Subject" required>
              <span class="text-danger" v-if="errors.subject">{{ errors.subject[0] }}</span>
            </div>
            <div class="mb-2">
              <textarea v-model="newTicket.description" class="form-control" placeholder="Description" required></textarea>
              <span class="text-danger" v-if="errors.description">{{ errors.description[0] }}</span>
            </div>
            <div class="mb-2">
              <input v-model="newTicket.category" type="text" class="form-control" placeholder="Category" required>
              <span class="text-danger" v-if="errors.category">{{ errors.category[0] }}</span>
            </div>
            <div class="mb-2">
              <select v-model="newTicket.priority" class="form-select" required>
                <option value="Low">Low</option>
                <option value="Medium">Medium</option>
                <option value="High">High</option>
              </select>
            </div>
            <div class="mb-2">
              <input type="file" @change="handleFileUpload" class="form-control">
            </div>
            <button type="submit" class="btn btn-primary w-100">Create Ticket</button>
          </form>
        </div>

        <!-- Tickets List -->
        <div v-for="ticket in tickets" :key="ticket.id" class="card mb-3 p-3 shadow-sm">
          <div class="d-flex justify-content-between align-items-center">
            <h5>{{ ticket.subject }} 
              <span class="badge bg-info text-dark">{{ ticket.status }}</span>
            </h5>
            <div>
              <button class="btn btn-sm btn-warning me-1" @click="editTicket(ticket)">Edit</button>
              <button class="btn btn-sm btn-danger" @click="deleteTicket(ticket.id)">Delete</button>
            </div>
          </div>
          <p><strong>Description:</strong> {{ ticket.description }}</p>
          <p><strong>Category:</strong> {{ ticket.category }} | <strong>Priority:</strong> {{ ticket.priority }}</p>

          <!-- Comments -->
          <div class="mt-3">
            <h6>Comments</h6>
            <div v-for="comment in ticket.comments" :key="comment.id" class="border rounded p-2 mb-1 d-flex justify-content-between align-items-center">
              <div>
                <strong>{{ comment.user?.name || 'N/A' }}:</strong> {{ comment.comment }}
              </div>
              <button v-if="comment.user_id === user.id" @click="deleteComment(ticket.id, comment.id)" class="btn btn-sm btn-outline-danger">x</button>
            </div>
            <form @submit.prevent="addComment(ticket.id)">
              <input v-model="commentText[ticket.id]" type="text" class="form-control mt-1" placeholder="Add comment..." required>
              <button type="submit" class="btn btn-sm btn-success mt-1">Add Comment</button>
            </form>
          </div>

          <!-- Send Message to Admin -->
<div class="mt-3">
  <button class="btn btn-sm btn-primary" @click="openMessagePopup(ticket.id)">
    Send Message to Admin
  </button>

  <!-- Popup -->
  <div v-if="popupVisible[ticket.id]" class="message-popup border rounded p-3 mt-2 bg-white shadow-sm">
    <h6>Send Message</h6>
    <textarea v-model="popupMessage[ticket.id]" class="form-control mb-2" placeholder="Type your message..." rows="3"></textarea>
    <div class="d-flex justify-content-end">
      <button class="btn btn-secondary btn-sm me-2" @click="closeMessagePopup(ticket.id)">Cancel</button>
      <button class="btn btn-success btn-sm" @click="submitMessage(ticket.id)">Send</button>
    </div>
  </div>
</div>

        </div>

        <!-- Edit Ticket Modal -->
        <div v-if="editingTicket" class="modal d-block" tabindex="-1">
          <div class="modal-dialog">
            <div class="modal-content">
              <div class="modal-header">
                <h5 class="modal-title">Edit Ticket</h5>
                <button type="button" class="btn-close" @click="cancelEdit"></button>
              </div>
              <div class="modal-body">
                <input v-model="editingTicket.subject" type="text" class="form-control mb-2">
                <textarea v-model="editingTicket.description" class="form-control mb-2"></textarea>
                <input v-model="editingTicket.category" type="text" class="form-control mb-2">
                <select v-model="editingTicket.priority" class="form-select mb-2">
                  <option value="Low">Low</option>
                  <option value="Medium">Medium</option>
                  <option value="High">High</option>
                </select>
                <select v-model="editingTicket.status" class="form-select">
                  <option value="Open">Open</option>
                  <option value="In Progress">In Progress</option>
                  <option value="Resolved">Resolved</option>
                  <option value="Closed">Closed</option>
                </select>
              </div>
              <div class="modal-footer">
                <button class="btn btn-secondary" @click="cancelEdit">Cancel</button>
                <button class="btn btn-primary" @click="updateTicket">Save Changes</button>
              </div>
            </div>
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
      newTicket: { subject: '', description: '', category: '', priority: 'Low', attachment: null },
      commentText: {},
      editingTicket: null,
      file: null,
      errors: {},
      user: JSON.parse(localStorage.getItem('user') || '{}'),
      chatVisible: {}, // show/hide chat per ticket
      messages: {}, // messages per ticket
      newMessage: {}, // new message per ticket
      popupVisible: {},     // controls popup per ticket
      popupMessage: {},  
    };
  },
  mounted() {
    this.fetchTickets();
  },
  methods: {
    async fetchTickets() {
      const res = await axios.get("/api/tickets", {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
      });

      this.tickets = res.data;
      this.tickets.forEach(ticket => {
        this.commentText[ticket.id] = '';
        this.chatVisible[ticket.id] = false;
        this.messages[ticket.id] = [];
        this.newMessage[ticket.id] = '';
      });
    },
      openMessagePopup(ticketId) {
    this.popupVisible[ticketId] = true;
    this.popupMessage[ticketId] = '';
  },

  closeMessagePopup(ticketId) {
    this.popupVisible[ticketId] = false;
  },
    handleFileUpload(event) {
      this.file = event.target.files[0];
    },
    async submitMessage(ticketId) {
    const msg = this.popupMessage[ticketId];
    if (!msg) return;

    try {
      const res = await axios.post(`/api/tickets/${ticketId}/messages`, { message: msg }, {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
      });

      this.popupVisible[ticketId] = false;       // close popup
      this.popupMessage[ticketId] = '';           // clear
      this.$router.push({                          // redirect to conversation/chat page
        name: 'ChatPage',
        params: { ticketId }
      });
    } catch (error) {
      console.error(error);
    }
  },
    async createTicket() {
      const formData = new FormData();
      formData.append('subject', this.newTicket.subject);
      formData.append('description', this.newTicket.description);
      formData.append('category', this.newTicket.category);
      formData.append('priority', this.newTicket.priority);
      if (this.file) formData.append('attachment', this.file);

      try {
        await axios.post('/api/tickets', formData, {
          headers: { 
            'Content-Type': 'multipart/form-data',
            'Authorization': `Bearer ${localStorage.getItem("token")}` 
          }
        });
        this.newTicket = { subject: '', description: '', category: '', priority: 'Low', attachment: null };
        this.file = null;
        this.errors = {};
        this.fetchTickets();
      } catch (error) {
        if (error.response && error.response.status === 422) {
          this.errors = error.response.data.errors;
        }
      }
    },
    editTicket(ticket) { this.editingTicket = { ...ticket }; },
    cancelEdit() { this.editingTicket = null; },
    async updateTicket() {
      await axios.put(`/api/tickets/${this.editingTicket.id}`, this.editingTicket, {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
      });
      this.editingTicket = null;
      this.fetchTickets();
    },
    async deleteTicket(id) {
      if (confirm('Are you sure you want to delete this ticket?')) {
        await axios.delete(`/api/tickets/${id}`, {
          headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
        });
        this.fetchTickets();
      }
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
    },
    async sendMessage(ticketId) {
      const msg = this.newMessage[ticketId];
      if (!msg) return;

      const res = await axios.post(`/api/tickets/${ticketId}/messages`, { message: msg }, {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
      });

      this.messages[ticketId].push(res.data);
      this.newMessage[ticketId] = '';
    },
    async logout() {
      try {
        await axios.post('/api/logout', {}, {
          headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
        });
      } catch(e) {}
      localStorage.removeItem('token');
      localStorage.removeItem('user');
      this.$router.push('/login');
    }
  }
};
</script>

<style scoped>
.card { border-radius: 10px; }
.modal { background: rgba(0,0,0,0.5); }
</style>
