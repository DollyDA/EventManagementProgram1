<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>  
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #a8e6cf, #dcedc1);
            color: #333;
            scroll-behavior: smooth;
        }

        header {
            background-color: rgba(255, 255, 255, 0.3);
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            backdrop-filter: blur(10px);
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        header h1 {
            color: #2e7d32;
            margin: 0;
        }

        nav a {
            margin-left: 20px;
            color: #2e7d32;
            font-weight: bold;
            text-decoration: none;
            transition: color 0.3s;
        }

        nav a:hover {
            color: #004d40;
        }

        .section {
            padding: 60px 40px;
            text-align: center;
        }

        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 30px;
            margin-top: 40px;
        }

        .card {
            background-color: rgba(255, 255, 255, 0.4);
            border-radius: 15px;
            padding: 30px 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
            backdrop-filter: blur(8px);
            transition: transform 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card img {
            width: 50px;
            height: 50px;
            margin-bottom: 15px;
        }

        .card-title {
            font-size: 18px;
            font-weight: bold;
            color: #2e7d32;
        }

        .about, .contact {
            background-color: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(8px);
            border-radius: 15px;
            margin-top: 30px;
        }

        footer {
            background-color: #43a047;
            color: white;
            text-align: center;
            padding: 15px;
            font-size: 14px;
            margin-top: 40px;
        }

        .btn-logout {
            background-color: #e57373;
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            text-decoration: none;
            transition: background 0.3s;
        }

        .btn-logout:hover {
            background-color: #c62828;
        }
    </style>
</head>
<body>

<!-- Header -->
<header>
    <h1>Event Dashboard</h1>
    <nav>
        <a href="#dashboard">Home</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
        <a href="/logout" class="btn-logout">Logout</a>
    </nav>
</header>

<!-- Dashboard Cards -->
<section class="section" id="dashboard">
    <h2>Welcome, ${sessionScope.loggedInUser.username} 👋</h2>
    <p>Manage your events with ease</p>

    <div class="card-grid">
        <a href="/create-event" class="card">
            <img src="${pageContext.request.contextPath}/resources/images/create.png" alt="Create">
            <div class="card-title">Create Event</div>
        </a>

        <a href="/view-events" class="card">
            <img src="${pageContext.request.contextPath}/resources/images/calendar.png" alt="View">
            <div class="card-title">View Events</div>
        </a>

        <a href="/my-profile" class="card">
            <img src="${pageContext.request.contextPath}/resources/images/profile.png" alt="Profile">
            <div class="card-title">My Profile</div>
        </a>
    </div>
</section>

<!-- About Section -->
<section class="section about" id="about">    
    <h2>About This Web</h2>
    <p>
        <strong>EventPlannerEase</strong> is a user-friendly web app developed using <strong>Spring Boot, JSP, and MySQL</strong>.
        It allows users to create, edit, view, delete events, and even send event details via email.
        Whether it's a college fest, company meeting, or a personal gathering — everything is just a click away!
    </p>
    <p>
        I built this project to apply my Java backend development skills in a real-world use case. It follows MVC architecture and demonstrates how Spring Boot connects the frontend with a MySQL database.
    </p>
    <p>
        <strong>About Me:</strong> I'm <strong>Dolly Dhote</strong>, a B.Tech graduate in Electronics & Communication Engineering. 
        I recently completed my one year at Indus Towers  as a<b> Cluster Operational Manager</b> at Indus Towers, and now I'm working on backend projects to prepare for a full-time Java developer role.
    </p>
</section>

<!-- Contact Section -->
<section class="section contact" id="contact">
    <h2>Contact Me</h2>
    <p>Have questions, suggestions, or want to collaborate?</p>
    <p>Email me at: <strong>dollydhote43@gmail.com</strong></p>
    <p>Connect on LinkedIn: <a href="https://www.linkedin.com/in/dolly-dhote" target="_blank">linkedin.com/in/dolly-dhote</a></p>
</section>

<!-- Footer -->
<footer>
    &copy; 2025 EventPlannerEase | Designed and Developed with ❤️ by Dolly Dhote
</footer>
</body>
</html>
