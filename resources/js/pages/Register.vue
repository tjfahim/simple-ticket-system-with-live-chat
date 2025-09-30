<template>
  <div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="card p-4 shadow" style="max-width: 400px; width: 100%;">
      <h2 class="text-center mb-4">Create Account</h2>

      <form @submit.prevent="register">
        <div class="mb-3">
          <label class="form-label">Full Name</label>
          <input
            v-model="name"
            type="text"
            class="form-control"
            placeholder="John Doe"
          />
        </div>

        <div class="mb-3">
          <label class="form-label">Email</label>
          <input
            v-model="email"
            type="email"
            class="form-control"
            placeholder="example@email.com"
          />
        </div>

        <div class="mb-3">
          <label class="form-label">Password</label>
          <input
            v-model="password"
            type="password"
            class="form-control"
            placeholder="••••••••"
          />
        </div>

        <button type="submit" class="btn btn-primary w-100">Register</button>
      </form>

      <p v-if="error" class="text-danger text-center mt-3">{{ error }}</p>

      <p class="text-center mt-3">
        Already have an account?
        <router-link to="/login">Login</router-link>
      </p>
    </div>
  </div>
</template>

<script>
import axios from "axios";

export default {
  data() {
    return {
      name: "",
      email: "",
      password: "",
      error: "",
    };
  },
  methods: {
    async register() {
      try {
        let res = await axios.post("/api/register", {
          name: this.name,
          email: this.email,
          password: this.password,
          role: "customer", // default role
        });
        localStorage.setItem("token", res.data.token);
        localStorage.setItem("role", res.data.user.role);
        this.$router.push("/dashboard");
      } catch (e) {
        this.error =
          e.response?.data?.message || "Registration failed. Try again.";
      }
    },
  },
};
</script>
