<template>
  <div class="jumbotron p-5 bg-light rounded-3">
    <h1 class="display-4">DC 301 - Lubianovuefinal</h1>
    <p class="lead">
      This unique application covers all topics listed on the project board.
    </p>
    <hr class="my-4">
    <p>Use the navigation bar to explore the different concepts.</p>

    <GreeTing userName="Lubianovuefinal User" requiredTopic="DC301 Vue Fundamentals" />
  </div>
</template>

<script setup>
// FIX REQUIRED: Change '../components/greeting.vue' to '../components/GreeTing.vue'
import GreeTing from '../components/GreetingNi.vue';
</script>
