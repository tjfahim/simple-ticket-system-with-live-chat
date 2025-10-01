<template>
  <div class="d-flex vh-100">
    <!-- Sidebar -->
    <nav class="bg-dark text-white p-3" style="width: 220px;">
      <h4 class="text-center mb-4">Menu</h4>
      <ul class="nav flex-column">
        <li class="nav-item mb-2">
          <router-link to="/dashboard" class="nav-link text-white">Dashboard</router-link>
        </li>

        <!-- Customer Links -->
        <li v-if="role !== 'admin'" class="nav-item mb-2">
          <router-link to="/tickets" class="nav-link text-white">Tickets</router-link>
        </li>

        <li v-if="role !== 'admin'" class="nav-item mb-2">
          <router-link to="/conversations" class="nav-link text-white">Conversations</router-link>
        </li>

        <!-- Admin Links -->
        <li v-if="role === 'admin'" class="nav-item mb-2">
          <router-link to="/admin/tickets" class="nav-link text-white">Admin Tickets</router-link>
        </li>

        <li v-if="role === 'admin'" class="nav-item mb-2">
          <router-link to="/admin/conversations" class="nav-link text-white">Conversations</router-link>
        </li>
      </ul>
    </nav>

    <!-- Main content -->
    <div class="flex-grow-1 d-flex flex-column">
      <!-- Header -->
      <header class="d-flex justify-content-between align-items-center bg-light p-3 shadow-sm">
        <h3>{{ pageTitle }}</h3>
        <button @click="logout" class="btn btn-danger">Logout</button>
      </header>

      <!-- Router View for child pages -->
      <main class="p-4 flex-grow-1 bg-light overflow-auto">
        <router-view />
      </main>
    </div>
  </div>
</template>

<script>
export default {
  name: "Layout",
  data() {
    return {
      pageTitle: "Dashboard",
      role: localStorage.getItem("role") // store role
    };
  },
  watch: {
    $route(to) {
      this.pageTitle = to.meta.title || "Dashboard";
    }
  },
  methods: {
    logout() {
      localStorage.removeItem("token");
      localStorage.removeItem("role");
      localStorage.removeItem("user");
      this.$router.push("/login");
    }
  }
};
</script>

<style scoped>
.nav-link.router-link-exact-active {
  background: #495057;
  border-radius: 5px;
}
</style>
