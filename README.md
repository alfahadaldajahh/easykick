# EasyKick ⚽ — Football Pitch Booking System

A full-stack web application for booking football pitches online. Players can browse pitches and book time slots, while admins manage everything from a dashboard.

## Features

- User registration and login
- Browse and search available pitches
- Book pitches by date and time
- Manage and cancel your own bookings
- Admin panel to manage bookings, pitches and users
- Booking status system (pending / confirmed / cancelled)

## Tech stack

- **Backend:** PHP
- **Database:** MySQL
- **Frontend:** HTML, CSS
- **Environment:** XAMPP (Apache + MySQL)

## Screenshots

<!-- Add 2-3 screenshots to a /screenshots folder, then uncomment: -->
<!-- ![Home](screenshots/home.png) -->
<!-- ![Booking](screenshots/booking.png) -->
<!-- ![Admin dashboard](screenshots/admin.png) -->

## Getting started

1. Install [XAMPP](https://www.apachefriends.org/) and start **Apache** and **MySQL**.
2. Open phpMyAdmin, create a database named `easykick`, and import `database/easykick.sql`.
3. Copy `config.example.php` to `config.php` and enter your database credentials.
4. Place the project folder in `htdocs/easykick`.
5. Visit `http://localhost/easykick`.
6. Admin panel: `http://localhost/easykick/admin/login.php`

## Project structure

```
easykick/
├── admin/          # Admin dashboard
├── assets/         # CSS, images, JS
├── database/       # SQL schema (no real data)
├── index.php       # Home page
├── login.php / register.php / logout.php
├── pitches.php     # Browse pitches
├── book.php        # Create a booking
├── my_bookings.php / cancel_booking.php
└── dashboard.php   # User dashboard
```

## Future improvements

- Online payments
- Email confirmations
- Pitch availability calendar

## Author

Alfahad Alhamlan — [GitHub](https://github.com/alfahadaldajahh)
