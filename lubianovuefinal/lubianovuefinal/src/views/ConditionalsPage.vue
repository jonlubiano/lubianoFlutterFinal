<template>
  <div class="container mt-4">
    <h2>3. Conditionals Demo</h2>
    <p>Toggle the value below to see the conditional rendering change (v-if / v-else).</p>

    <button class="btn btn-success mb-3" @click="isMet = !isMet">
      Toggle Condition (Current: **{{ isMet ? 'True' : 'False' }}**)
    </button>

    <div v-if="isMet" class="alert alert-primary">
      The condition is **TRUE**! This content is rendered using `v-if`.
    </div>
    <div v-else class="alert alert-secondary">
      The condition is **FALSE**! This content is rendered using `v-else`.
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';

const isMet = ref(true);
</script>
