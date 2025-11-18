<template>
  <form @submit.prevent="handleSubmit" class="p-3 border rounded shadow-sm bg-light">
    <h5 class="mb-3">{{ isEditing ? 'Edit Item' : 'Add New Item' }}</h5>

    <div class="mb-3">
      <label for="title" class="form-label">Title</label>
      <input type="text" id="title" class="form-control" v-model="form.title" required>
    </div>

    <div class="mb-3">
      <label for="details" class="form-label">Details</label>
      <textarea id="details" class="form-control" v-model="form.details" rows="2" required></textarea>
    </div>

    <button type="submit" class="btn" :class="isEditing ? 'btn-warning' : 'btn-primary'">
      {{ isEditing ? 'Update Item' : 'Create Item' }}
    </button>

    <button type="button" class="btn btn-secondary ms-2" v-if="isEditing" @click="cancelEdit">
      Cancel
    </button>
  </form>
</template>

<script setup>
import { reactive, watch, computed } from 'vue';

const props = defineProps({
  itemToEdit: {
    type: Object,
    default: null
  }
});

const emit = defineEmits(['save', 'cancel']);

// Requirement 12: Making objects reactive (reactive)
const form = reactive({
  id: null,
  title: '',
  details: '',
});

watch(() => props.itemToEdit, (newItem) => {
  if (newItem) {
    form.id = newItem.id;
    form.title = newItem.title;
    form.details = newItem.details;
  } else {
    resetForm();
  }
}, { deep: true });

// Requirement 14: Computed Properties
const isEditing = computed(() => form.id !== null);

// Requirement 10: Form Handling
const handleSubmit = () => {
  emit('save', { ...form });
};

const cancelEdit = () => {
  emit('cancel');
  resetForm();
};

const resetForm = () => {
  form.id = null;
  form.title = '';
  form.details = '';
};
</script>
