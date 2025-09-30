<template>
  <div class="d-flex vh-100">
    <!-- Sidebar -->
    <nav class="bg-dark text-white p-3" style="width: 220px;">
      <h4 class="text-center mb-4">Menu</h4>
      <ul class="nav flex-column">
        <li class="nav-item mb-2">
          <router-link to="#" class="nav-link text-white">Dashboard</router-link>
        </li>
        <li class="nav-item mb-2">
          <router-link to="#" class="nav-link text-white">Tickets</router-link>
        </li>
        <li class="nav-item mb-2">
          <router-link to="#" class="nav-link text-white">Messages</router-link>
        </li>
      </ul>
    </nav>

    <!-- Main content -->
    <div class="flex-grow-1 d-flex flex-column">
      <!-- Header -->
      <header class="d-flex justify-content-between align-items-center bg-light p-3 shadow-sm">
        <h3>Dashboard</h3>
        <div class="d-flex align-items-center gap-3">
          

          <!-- Logout -->
          <button @click="logout" class="btn btn-danger">Logout</button>
        </div>
      </header>

      <!-- Content -->
      <main class="p-4 flex-grow-1 bg-light">
        <p class="fs-5">
          <span v-if="role === 'admin'" class="text-primary">Hello Admin!</span>
          <span v-else class="text-success">Hello Customer!</span>
        </p>
        <p>Welcome to your dashboard. Content goes here...</p>
      </main>
    </div>
  </div>
</template>

<script>
import axios from "axios";

export default {
  data() {
    return {
      role: localStorage.getItem("role"),
    };
  },
  methods: {
    async logout() {
      try {
        await axios.post(
          "/api/logout",
          {},
          {
            headers: {
              Authorization: `Bearer ${localStorage.getItem("token")}`,
            },
          }
        );
      } catch (e) {
        console.log("Logout error", e);
      }
      localStorage.removeItem("token");
      localStorage.removeItem("role");
      this.$router.push("/login");
    },
  },
};
</script>

<style scoped>
/* Sidebar styling */
nav {
  min-height: 100vh;
}

/* Make main content scrollable if needed */
main {
  overflow-y: auto;
}
</style>
