<template>
  <div class="mt-4">
    <h4>Item List ({{ itemLengthDescription }})</h4>
    <div v-if="items.length === 0" class="alert alert-info">No items found. Create one above!</div>
    <ul v-else class="list-group">
      <li v-for="item in items" :key="item.id" class="list-group-item d-flex justify-content-between align-items-center">
        <div>
          <h6 class="mb-1">{{ item.title }}</h6>
          <p class="mb-0 text-muted small">{{ item.details }}</p>
        </div>
        <div>
          <button class="btn btn-sm btn-warning me-2" @click="emit('edit', item)">Edit</button>
          <button class="btn btn-sm btn-danger" @click="emit('delete', item.id)">Delete</button>
        </div>
      </li>
    </ul>
  </div>
</template>

<script setup>
import { computed } from 'vue';

// Requirement 6: Define Props
const props = defineProps({
  items: {
    type: Array,
    required: true,
  }
});

const emit = defineEmits(['edit', 'delete']);

// Requirement 14: Computed Properties
const itemLengthDescription = computed(() => {
  const count = props.items.length;
  return count === 1 ? '1 Item' : `${count} Items`;
});
</script>
