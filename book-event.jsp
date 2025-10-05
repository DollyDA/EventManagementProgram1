<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.demo.model.User" %>
<%
    User user = (User) session.getAttribute("loggedInUser");
    if (user == null) {
        response.sendRedirect("register"); // redirect if not logged in
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: #f3f3f3;
        }
        .card {
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            max-width: 600px;
            margin: auto;
        }
        .logout {
            float: right;
        }
    </style>
</head>
<body>

<div class="card">
    <h2>Welcome to Dashboard</h2>
    <p><strong>Logged in as:</strong> <%= user.getEmail() %></p>

    <a class="logout" href="logout">Logout</a>

    <hr>

    <!-- You can add events list, calendar, or dashboard features here -->
    <p>This is your event planner dashboard. You can:</p>
    <ul>
        <li>✅ Create new events</li>
        <li>✅ View upcoming events</li>
        <li>✅ Update your profile</li>
    </ul>

    <!-- Example navigation buttons -->
    <a href="create-event.jsp">Create Event</a> |
    <a href="view-events.jsp">View Events</a>
</div>

</body>
</html>
