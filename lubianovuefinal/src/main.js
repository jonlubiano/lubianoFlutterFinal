// src/main.js

import { createApp } from 'vue';
import App from './App.vue';
import router from './router';

// 1. Inject Bootstrap CSS
import 'bootstrap/dist/css/bootstrap.min.css';

// 2. Inject Custom Styles (Overrides Bootstrap)
import './style.css';

const app = createApp(App);
app.use(router);
app.mount('#app');
