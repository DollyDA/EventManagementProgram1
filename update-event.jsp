<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Event</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #e8f5e9;
            padding: 40px;
            transition: 0.3s ease;
            color: #2e7d32;
            margin: 0;
        }

        .night-mode {
            background-color: #121212 !important;
            color: #c8e6c9 !important;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            font-size: 28px;
        }

        .form-container {
            background-color: white;
            padding: 30px;
            border-radius: 12px;
            max-width: 600px;
            margin: 0 auto;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input[type="text"],
        input[type="date"],
        input[type="time"] {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #388e3c;
            margin-top: 5px;
        }

        .submit-btn {
            background-color: #4caf50;
            color: white;
            padding: 12px 20px;
            margin-top: 25px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            width: 100%;
        }

        .submit-btn:hover {
            background-color: #388e3c;
        }

        .top-buttons {
            text-align: right;
            margin-bottom: 30px;
        }

        .top-buttons a,
        .toggle-mode {
            background-color: #4caf50;
            color: white;
            padding: 10px 20px;
            margin-left: 10px;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: background-color 0.3s ease;
            cursor: pointer;
            display: inline-block;
        }

        .top-buttons a:hover,
        .toggle-mode:hover {
            background-color: #388e3c;
        }

        .message {
            text-align: center;
            color: green;
            font-weight: bold;
            margin: 20px 0;
        }
    </style>

    <script>
        function toggleNightMode() {
            document.body.classList.toggle("night-mode");
        }
    </script>
</head>
<body>

<div class="top-buttons">
    <a href="/dashboard">Back</a>
    <a href="/view-events">View Events</a>
    <div class="toggle-mode" onclick="toggleNightMode()">🌙 Toggle Mode</div>
</div>

<h2>✏️ Update Event</h2>

<!-- ✅ Show success message only -->
<c:if test="${not empty message}">
    <div class="message">${message}</div>
</c:if>

<!-- ✅ Show form only if no message -->
<c:if test="${empty message}">
    <div class="form-container">
        <form action="/update-event" method="post">
            <input type="hidden" name="id" value="${event.id}" />

            <label>Event Name:</label>
            <input type="text" name="name" value="${event.name}" required />

            <label>Date:</label>
            <input type="date" name="date" value="${event.date}" required />

            <label>Time:</label>
            <input type="time" name="time" value="${event.time}" required />

            <label>Location:</label>
            <input type="text" name="location" value="${event.location}" required />

            <label>Organizer:</label>
            <input type="text" name="organizer" value="${event.organizer}" required />

            <button type="submit" class="submit-btn">✅ Save Changes</button>
        </form>
    </div>
</c:if>

</body>
</html>
