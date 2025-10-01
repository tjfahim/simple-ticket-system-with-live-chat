<template>
  <div>
    <h3>Conversations</h3>
    <div
  v-for="ticket in tickets"
  :key="ticket.ticket_id"
  class="card mb-2 p-3"
  @click="openChat(ticket.ticket_id)"
>
  <div class="d-flex justify-content-between">
    <strong>{{ ticket.subject }}</strong>
    <span class="badge bg-info">{{ ticket.status }}</span>
  </div>
  <p class="mb-0 text-truncate">{{ ticket.last_message?.message || 'No messages yet' }}</p>
</div>
  </div>
</template>

<script>
import axios from "axios";

export default {
  data() {
    return {
      tickets: [],
    };
  },
  mounted() {
    this.fetchConversations();
  },
  methods: {
    async fetchConversations() {
      const res = await axios.get("/api/conversations", {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` },
      });
      this.tickets = res.data;
       console.log(this.tickets); 
    },
openChat(ticketId) {
  console.log("Clicked ticket:", ticketId); // should now print 2, 3, etc.
  this.$router.push({ name: "ChatPage", params: { ticketId } });
},
  },
};
</script>
