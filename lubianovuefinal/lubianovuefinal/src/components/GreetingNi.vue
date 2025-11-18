<template>
  <div class="alert alert-info mt-3">
    <p class="mb-1">Hello, **{{ props.userName }}**!</p>
    <p class="mb-0 small">Your topic title is: *{{ formattedTitle }}*</p>
  </div>
</template>

<script setup>
import { computed } from 'vue';

// Requirement 6: Define Props (Syntax Corrected)
const props = defineProps({
  userName: {
    type: String,
    required: true
  },
  requiredTopic: {
    type: String,
    default: 'A Topic'
  }
});

// Requirement 14: Computed Properties
const formattedTitle = computed(() => {
  return props.requiredTopic.toUpperCase();
});
</script>
