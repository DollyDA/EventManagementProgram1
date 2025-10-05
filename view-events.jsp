<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Event Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #f8f9fa, #eceff1);
            transition: background 0.5s ease, color 0.5s ease;
        }

        /* Dark mode styles */
        body.dark {
            background: linear-gradient(to right, #121212, #1e1e1e);
            color: #e0e0e0;
        }

        .navbar {
            background-color: #283593;
            padding: 15px 40px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: background-color 0.5s ease;
        }

        body.dark .navbar {
            background-color: #0d47a1;
        }

        .navbar h1 {
            margin: 0;
            font-size: 24px;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin-left: 30px;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .navbar a:hover {
            color: #ffca28;
        }

        .toggle-btn {
            cursor: pointer;
            background: #ffca28;
            border: none;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: bold;
            margin-left: 20px;
            transition: background 0.3s ease, transform 0.3s ease;
        }

        .toggle-btn:hover {
            background: #ffc107;
            transform: scale(1.05);
        }

        .container {
            padding: 60px;
            text-align: center;
        }

        .card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            margin: 20px auto;
            width: 320px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
            transition: transform 0.4s ease, background 0.5s ease, color 0.5s ease;
        }

        body.dark .card {
            background: #2c2c2c;
            color: #e0e0e0;
            box-shadow: 0 6px 20px rgba(255, 255, 255, 0.05);
        }

        .card:hover {
            transform: translateY(-10px) scale(1.05);
        }

        .card h2 {
            color: #3949ab;
            margin-bottom: 15px;
        }

        body.dark .card h2 {
            color: #90caf9;
        }

        .card a {
            text-decoration: none;
            display: inline-block;
            background-color: #3949ab;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            margin-top: 10px;
            transition: background-color 0.3s, transform 0.3s;
        }

        .card a:hover {
            background-color: #303f9f;
            transform: scale(1.1);
        }

        footer {
            text-align: center;
            padding: 15px;
            background-color: #eee;
            margin-top: 40px;
            font-size: 14px;
            color: #666;
            transition: background 0.5s ease, color 0.5s ease;
        }

        body.dark footer {
            background-color: #1e1e1e;
            color: #aaa;
        }
    </style>
</head>
<body>

<div class="navbar">
    <h1>🎉 Event Planner Dashboard</h1>
    <div>
        <a href="/create-event">Create Event</a>
        <a href="/view-events">View Events</a>
        <a href="/profile">My Profile</a>
        <a href="/logout">Logout</a>
        <button class="toggle-btn" onclick="toggleMode()">🌙 Night</button>
    </div>
</div>

<div class="container">
    <div class="card-container">
        <div class="card">
            <h2>Create a New Event</h2>
            <p>Plan your next big occasion effortlessly.</p>
            <a href="/create-event">+ Create</a>
        </div>

        <div class="card">
            <h2>View All Events</h2>
            <p>Browse all upcoming or past events.</p>
            <a href="/view-events">🔍 View</a>
        </div>

        <div class="card">
            <h2>My Profile</h2>
            <p>Update your account and details.</p>
            <a href="/my-profile">👤 Profile</a>
        </div>
    </div>
</div>

<footer>
    &copy; 2025 EventPlannerEase. All rights reserved.
</footer>

<script>
    function toggleMode() {
        document.body.classList.toggle("dark");
        let btn = document.querySelector(".toggle-btn");
        if (document.body.classList.contains("dark")) {
            btn.innerHTML = "☀️ Day";
        } else {
            btn.innerHTML = "🌙 Night";
        }
    }
</script>

</body>
</html>
