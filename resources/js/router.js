import { createRouter, createWebHistory } from "vue-router";
import Layout from "./pages/Layout.vue";
import Login from "./pages/Login.vue";
import Register from "./pages/Register.vue";
import Dashboard from "./pages/Dashboard.vue";
import Tickets from "./pages/ticket/Tickets.vue";
import AdminTickets from "./pages/admin/AdminTickets.vue";
import ConversationList from "./pages/message/ConversationList.vue";
import ChatPage from "./pages/message/ChatPage.vue";

const routes = [
  {
    path: "/login",
    name: "Login",
    component: Login,
    meta: { requiresGuest: true },
  },
  {
    path: "/register",
    name: "Register",
    component: Register,
    meta: { requiresGuest: true },
  },
  {
    path: "/",
    component: Layout, // Layout wrapper
    meta: { requiresAuth: true },
    children: [
      {
        path: "dashboard",
        name: "Dashboard",
        component: Dashboard,
        meta: { title: "Dashboard" },
      },
      {
        path: "tickets",
        name: "Tickets",
        component: Tickets,
        meta: { title: "Tickets", role: "customer" },
      },
      {
        path: "admin/tickets",
        name: "AdminTickets",
        component: AdminTickets,
        meta: { title: "Admin Tickets", role: "admin" },
      },
      {
        path: "conversations",
        name: "ConversationList",
        component: ConversationList,
        meta: { title: "Conversations", role: "customer" }, 
      },
  {
    path: "/tickets/:ticketId/chat",
    name: "ChatPage",
    component: ChatPage,
    props: true,
  },
      {
        path: "admin/conversations",
        name: "AdminConversationList",
        component: ConversationList,
        meta: { title: "All Conversations", role: "admin" },
      },
      {
        path: "admin/chat/:ticketId",
        name: "AdminChatPage",
        component: ChatPage,
        props: true,
        meta: { title: "Admin Chat", role: "admin" },
        
      },
    ],
  },
  {
    path: "/:pathMatch(.*)*",
    redirect: "/login",
  },
];

const router = createRouter({
  history: createWebHistory(),
  routes,
});

// Navigation Guards
router.beforeEach((to, from, next) => {
  const token = localStorage.getItem("token");
  const role = localStorage.getItem("role");

  if (to.meta.requiresAuth && !token) {
    next("/login");
    return;
  }

  if (to.meta.requiresGuest && token) {
    if (role === "admin") {
      next("/dashboard");
    } else {
      next("/tickets");
    }
    return;
  }

  // Role-based protection
  if (to.meta.role && role !== to.meta.role) {
    if (role === "admin") {
      next("/dashboard");
    } else {
      next("/tickets");
    }
    return;
  }

  next();
});

export default router;
