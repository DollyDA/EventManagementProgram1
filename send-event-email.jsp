<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Send Event Details</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #e8f5e9;
            padding: 40px;
            color: #2e7d32;
        }
        .container {
            background: white;
            max-width: 500px;
            margin: auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }
        input[type="email"], input[type="text"], textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #388e3c;
            border-radius: 6px;
            font-size: 1rem;
        }
        textarea {
            resize: vertical;
            height: 120px;
        }
        button {
            margin-top: 20px;
            background-color: #4caf50;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            cursor: pointer;
            width: 100%;
        }
        button:hover {
            background-color: #388e3c;
        }
        .message {
            margin-top: 20px;
            color: green;
            font-weight: bold;
            text-align: center;
        }
        .error {
            margin-top: 20px;
            color: red;
            font-weight: bold;
            text-align: center;
        }
        a.back-link {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #2e7d32;
            font-weight: bold;
        }
        a.back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Send Event Details via Email</h2>

    <!-- Success Message -->
    <c:if test="${not empty message}">
        <div class="message">${message}</div>
    </c:if>

    <!-- Error Message -->
    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/send-event-email" method="post">
        <label for="email">Recipient Email:</label>
        <input type="email" name="email" id="email" required placeholder="example@example.com" />

        <label for="subject">Subject:</label>
        <input type="text" name="subject" id="subject" required placeholder="Event Invitation" />

        <label for="message">Message:</label>
        <textarea name="message" id="message" required placeholder="Write your message here..."></textarea>

        <button type="submit">Send Email</button>
    </form>

    <a href="${pageContext.request.contextPath}/view-events" class="back-link">← Back to Events</a>
</div>

</body>
</html>
