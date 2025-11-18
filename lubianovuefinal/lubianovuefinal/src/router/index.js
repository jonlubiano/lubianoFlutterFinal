import { createRouter, createWebHistory } from 'vue-router';
import LandingPage from '../views/LandingPage.vue';
import ConditionalsPage from '../views/ConditionalsPage.vue';
import CRUDApp from '../views/CRUDApp.vue';

const routes = [
  // Requirement 5 -> Landing Page
  {
    path: '/',
    name: 'Landing',
    component: LandingPage,
  },
  // Requirement 5 -> Another page showing the covered topics
  {
    path: '/conditionals',
    name: 'Conditionals',
    component: ConditionalsPage,
  },
  {
    path: '/crud',
    name: 'CRUD App',
    component: CRUDApp,
  },
];

const router = createRouter({
  history: createWebHistory(), // @router4
  routes,
});

export default router;
