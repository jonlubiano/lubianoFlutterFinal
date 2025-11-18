<template>
  <nav class="navbar navbar-expand-lg navbar-light" style="background-color: #ffffff; box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);">
    <div class="container-fluid">
      <router-link class="navbar-brand" to="/" style="color: var(--accent-color); font-weight: 700;">{{ appName }}</router-link>
      <div class="collapse navbar-collapse">
        <ul class="navbar-nav">
          <li class="nav-item">
            <router-link class="nav-link" to="/">Home</router-link>
          </li>
          <li class="nav-item">
            <router-link class="nav-link" to="/conditionals">Conditionals</router-link>
          </li>
          <li class="nav-item">
            <router-link class="nav-link" to="/crud">CRUD App</router-link>
          </li>
        </ul>
      </div>
    </div>
  </nav>
</template>

<script setup>
defineProps({
  appName: {
    type: String,
    required: true
  }
});
</script>
