<%@ page isErrorPage="true" contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error - Oops!</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f8f8;
            color: #333;
            text-align: center;
            padding: 80px;
        }

        .error-box {
            display: inline-block;
            padding: 40px;
            border-radius: 10px;
            background-color: #fff;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        h1 {
            font-size: 48px;
            color: #e74c3c;
        }

        h2 {
            color: #2c3e50;
        }

        p {
            font-size: 16px;
        }

        a {
            color: #2e8b57;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="error-box">
    <h1>Oops!</h1>
    <h2>Something went wrong.</h2>
    <p>Status Code: <strong><%= request.getAttribute("javax.servlet.error.status_code") %></strong></p>
    <p>Message: <strong><%= request.getAttribute("javax.servlet.error.message") %></strong></p>
    <br>
    <a href="home.jsp">Go back to Home</a>
</div>
</body>
</html>
