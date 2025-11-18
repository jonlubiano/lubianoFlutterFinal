<template>
  <div class="container mt-4">
    <div class="row">
      <div class="col-md-6">
        <h2>8. CRUD App Demo (Local Storage)</h2>
        <p class="text-muted small">Data is persisted using Local Storage (Requirement 7).</p>

        <CRUDForm :itemToEdit="itemToEdit" @save="handleSave" @cancel="cancelEdit" />

        <ItemList :items="crudItems" @edit="startEdit" @delete="handleDelete" />
      </div>

      <div class="col-md-6 border-start ps-4">
        <h2>9. Fetching Data from API</h2>
        <p class="text-muted small">Example of fetching data using Axios and onMounted.</p>
        <div v-if="loading" class="text-info">Loading API Users...</div>
        <ul v-else-if="apiUsers.length" class="list-group list-group-flush">
          <li v-for="user in apiUsers" :key="user.id" class="list-group-item small">
            **{{ user.name }}** ({{ user.email }})
          </li>
        </ul>
        <div v-else class="alert alert-danger">Failed to load API data.</div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import axios from 'axios';
import CRUDForm from '../components/CRUDForm.vue';
import ItemList from '../components/ItemList.vue';

// --- Local Storage CRUD Data (Requirements 7 & 8) ---
const crudItems = ref([]);
const itemToEdit = ref(null);

// Requirement 7: Local Storage Functions
const localStorageKey = 'vue-crud-items';

const loadItems = () => {
  const stored = localStorage.getItem(localStorageKey);
  if (stored) {
    crudItems.value = JSON.parse(stored);
  }
};

const saveItems = () => {
  localStorage.setItem(localStorageKey, JSON.stringify(crudItems.value));
};

// CRUD Operations
const handleSave = (item) => {
  if (item.id) {
    // Update (U)
    const index = crudItems.value.findIndex(i => i.id === item.id);
    if (index !== -1) {
      crudItems.value[index] = item;
    }
    itemToEdit.value = null; // Exit edit mode
  } else {
    // Create (C)
    item.id = Date.now(); // Simple unique ID
    crudItems.value.push(item);
  }
  saveItems();
};

const startEdit = (item) => {
  // Read (R) for editing
  itemToEdit.value = item;
};

const cancelEdit = () => {
  itemToEdit.value = null;
};

const handleDelete = (id) => {
  // Delete (D)
  crudItems.value = crudItems.value.filter(item => item.id !== id);
  saveItems();
};


// --- API Fetching Data (Requirement 9) ---
const apiUsers = ref([]);
const loading = ref(true);

const fetchApiData = async () => {
  try {
    const response = await axios.get('https://jsonplaceholder.typicode.com/users?_limit=5');
    apiUsers.value = response.data;
  } catch (error) {
    console.error('Error fetching API data:', error);
  } finally {
    loading.value = false;
  }
};

// Requirement 14 (onMounted)
onMounted(() => {
  loadItems();
  fetchApiData();
});
</script>
