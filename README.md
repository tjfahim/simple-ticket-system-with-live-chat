# Ticket Management & Chat System

A **simple ticket management system with chat** built using **Laravel + Vue.js**. Supports user roles, tickets, comments, chat, and push notifications.

---

## Features

- User registration & login (API + Sanctum)  
- Roles: **Admin** & **Customer**  
- Ticket CRUD  
- Comments on tickets  
- Chat system per ticket  
- Push notifications for new messages  

---

## Setup Instructions

**Clone the repository**

```bash
git clone https://github.com/tjfahim/simple-ticket-system-with-live-chat.git
cd simple-ticket-system-with-live-chat


composer install
npm install
npm run build


setup env
php artisan key:generate
Update .env with your database and pusher:

env

APP_URL=http://localhost
DB_CONNECTION=mysql
DB_DATABASE=ticket_db
DB_USERNAME=root
DB_PASSWORD=
Run migrations=

php artisan migrate 
Seeder creates default users and roles.

Run the application locally

php artisan serve
Visit: http://127.0.0.1:8000






demo
https://ticket-system.techlab33.com/

email:admin@admin.com
password:admin@admin.com

email:test@test.test
password:test@test.test

email:t@t.com
password:t@t.com