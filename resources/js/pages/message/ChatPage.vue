<template>
    <div class="p-3" style="height: 80vh; display: flex; flex-direction: column;">
    <h3>Chat - {{ ticket.subject || 'Loading...' }}</h3>

    <div class="flex-grow-1 overflow-auto mb-3" ref="chatBox">
  <div
    v-for="msg in messages"
    :key="msg.id"
    :class="[
      'd-flex mb-2',
      msg.user?.id === user.id ? 'justify-content-end' : 'justify-content-start'
    ]"
  >
    <div
      :class="[
        'p-2 rounded',
        msg.user?.id === user.id ? 'bg-success text-white' : 'bg-light text-dark'
      ]"
      style="max-width: 70%; word-wrap: break-word;"
    >
      <strong v-if="msg.user?.id !== user.id">{{ msg.user?.name }}:</strong>
      <span>{{ msg.message }}</span>
    </div>
  </div>
</div>

    <form @submit.prevent="sendMessage" class="d-flex">
      <input v-model="newMessage" type="text" class="form-control me-2" placeholder="Type your message..." required>
      <button type="submit" class="btn btn-success">Send</button>
    </form>
  </div>
</template>

<script>
import axios from "axios";
import Pusher from "pusher-js";

export default {
  props: ["ticketId"],
  data() {
    return {
      ticket: {},
      messages: [],
      newMessage: "",
      user: JSON.parse(localStorage.getItem("user") || "{}"),
    };
  },
  mounted() {
     console.log("Ticket ID:", this.ticketId); 
    this.fetchMessages();
    this.initPusher();
  },
  methods: {
    async fetchMessages() {
  // Fetch ticket first
  const ticketRes = await axios.get(`/api/tickets/${this.ticketId}`, {
    headers: { Authorization: `Bearer ${localStorage.getItem("token")}` },
  });
  this.ticket = ticketRes.data;

  // Fetch messages
  const res = await axios.get(`/api/tickets/${this.ticketId}/messages`, {
    headers: { Authorization: `Bearer ${localStorage.getItem("token")}` },
  });

  this.messages = res.data.map(msg => ({
    ...msg,
    user: msg.user || { id: msg.user_id, name: msg.user_name || "Unknown" },
  }));

  this.scrollToBottom();
},
async sendMessage() {
  if (!this.newMessage) return;

  const res = await axios.post(`/api/tickets/${this.ticketId}/messages`, 
    { message: this.newMessage }, 
    { headers: { Authorization: `Bearer ${localStorage.getItem("token")}` } }
  );

  this.newMessage = ""; 
      this.scrollToBottom();
    },
    initPusher() {
      const pusher = new Pusher(import.meta.env.VITE_PUSHER_APP_KEY, {
  cluster: import.meta.env.VITE_PUSHER_APP_CLUSTER,
  encrypted: true, // optional
});


      const channel = pusher.subscribe(`ticket.${this.ticketId}`);
      channel.bind("new-message", (data) => {
        const msg = {
          id: data.id,
          message: data.message,
          ticket_id: data.ticket_id,
          user: { id: data.user_id, name: data.user_name }
        };
        if (data.user_id !== this.user.id) this.messages.push(msg);
        this.scrollToBottom();
      });
    },
    scrollToBottom() {
      this.$nextTick(() => {
        const box = this.$refs.chatBox;
        if (box) box.scrollTop = box.scrollHeight;
      });
    },
  },
};
</script>

<style scoped>
.flex-grow-1 { overflow-y: auto; }
</style>
