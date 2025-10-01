<template>
  <div>
    <p class="fs-5">
      <span v-if="role === 'admin'" class="text-primary">Hello Admin!</span>
      <span v-else class="text-success">Hello !</span>
    </p>
    <p>Welcome to your dashboard. Content goes here...</p>
  </div>
</template>

<script>
export default {
  data() {
    return {
      role: localStorage.getItem("role"),
    };
  }
};
</script>
