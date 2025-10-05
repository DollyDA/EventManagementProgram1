<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Created Events</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f3f3f3;
            padding: 40px;
            transition: 0.3s ease;
            color: #2e7d32;
        }

        .night-mode {
            background-color: #121212 !important;
            color: #c8e6c9 !important;
        }

        h2 {
            text-align: center;
            color: #2e7d32;
        }

        .top-buttons {
            text-align: right;
            margin-bottom: 20px;
        }

        .top-buttons a, .toggle-mode {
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

        .top-buttons a:hover, .toggle-mode:hover {
            background-color: #388e3c;
        }

        .event-box {
            background: white;
            border-left: 6px solid #2e7d32;
            border-radius: 10px;
            padding: 20px;
            margin: 20px auto;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            width: 80%;
            transition: transform 0.3s ease;
        }

        .event-box:hover {
            transform: translateY(-3px);
        }

        .event-title {
            font-size: 22px;
            font-weight: bold;
            color: #2e7d32;
        }

        .event-info {
            margin-top: 8px;
            color: #444;
        }

        .share-buttons {
            margin-top: 15px;
        }

        .share-buttons a, .share-buttons button {
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
            margin-right: 10px;
            padding: 8px 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .share-buttons a:hover, .share-buttons button:hover {
            opacity: 0.85;
        }

        .whatsapp-share {
            background-color: #25D366;
            color: white;
        }

        .email-share {
            background-color: #1565c0;
            color: white;
        }

        .copy-link {
            background-color: #eeeeee;
            color: #333;
        }

        .contribute-button {
            background-color: #4caf50;
            color: white;
            padding: 10px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
        }

        .contribute-button:hover {
            background-color: #388e3c;
        }

        .no-events {
            text-align: center;
            color: #999;
            font-size: 18px;
            margin-top: 50px;
        }

        .action-buttons a,
        .action-buttons form {
            display: inline-block;
            margin-right: 10px;
        }

        .edit-button {
            background-color: #0288d1;
            color: white;
            padding: 8px 14px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
        }

        .edit-button:hover {
            background-color: #0277bd;
        }

        .delete-button {
            background-color: #d32f2f;
            color: white;
            padding: 8px 14px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
        }

        .delete-button:hover {
            background-color: #b71c1c;
        }

        .message {
            text-align: center;
            color: green;
            font-weight: bold;
            margin-bottom: 20px;
        }
    </style>

    <script>
        function copyEventLink(eventId) {
            const dummyLink = `${window.location.origin}/event/${eventId}`;
            navigator.clipboard.writeText(dummyLink).then(() => {
                alert("Event link copied: " + dummyLink);
            });
        }

        function toggleNightMode() {
            document.body.classList.toggle("night-mode");
        }
    </script>
</head>
<body>

<div class="top-buttons">
    <a href="/dashboard">Back</a>
    <a href="/logout">Logout</a>
    <div class="toggle-mode" onclick="toggleNightMode()">🌙 Toggle Mode</div>
</div>

<h2>🌿 My Created Events</h2>

<c:if test="${not empty message}">
    <div class="message">${message}</div>
</c:if>

<c:choose>
    <c:when test="${not empty events}">
        <c:forEach var="event" items="${events}">
            <div class="event-box">
                <div class="event-title">${event.name}</div>
                <div class="event-info"><strong>Date:</strong> ${event.date}</div>
                <div class="event-info"><strong>Time:</strong> ${event.time}</div>
                <div class="event-info"><strong>Location:</strong> ${event.location}</div>
                <div class="event-info"><strong>Organizer:</strong> ${event.organizer}</div>

                <div class="share-buttons">
                    <a class="whatsapp-share"
                       href="https://api.whatsapp.com/send?text=Check out this event: ${event.name} on ${event.date} at ${event.time}, ${event.location}"
                       target="_blank">📲 WhatsApp</a>

                    <a class="email-share"
                       href="mailto:?subject=${event.name}&body=Join this event on ${event.date} at ${event.time}, ${event.location}">
                        ✉ Share via Email
                    </a>

                    <button class="copy-link" onclick="copyEventLink('${event.id}')">🔗 Copy Link</button>
                </div>

                <div style="margin-top: 15px;">
                    <form action="/event/${event.id}/contribute-form" method="get">
                        <button class="contribute-button">💰 Contribute</button>
                    </form>
                </div>

                <div class="action-buttons" style="margin-top: 15px;">
                    <a class="edit-button" href="/edit-event/${event.id}">📝 Edit</a>

                    <form action="/delete-event/${event.id}" method="post"
                          onsubmit="return confirm('Are you sure you want to delete this event?');">
                        <button type="submit" class="delete-button">❌ Delete</button>
                    </form>
                </div>
            </div>
        </c:forEach>
    </c:when>
    <c:otherwise>
        <div class="no-events">You have not created any events yet.</div>
    </c:otherwise>
</c:choose>

</body>
</html>
