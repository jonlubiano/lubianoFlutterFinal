<template>
  <ConfigurableNavbar appName="DC 301 Vue Final" />
  <main class="container mt-4">
    <router-view />
  </main>
</template>

<script setup>
import ConfigurableNavbar from './components/ConfigurableNavbar.vue';
</script>
