<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login - EventPlannerEase</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #d4fc79, #96e6a1);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .login-container {
            background-color: #ffffff;
            padding: 40px 30px;
            border-radius: 16px;
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
        }

        h2 {
            color: #2e7d32;
            margin-bottom: 30px;
            font-size: 1.8rem;
        }

        label {
            display: block;
            font-weight: 600;
            color: #388e3c;
            margin-bottom: 8px;
        }

        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #c8e6c9;
            border-radius: 10px;
            font-size: 1rem;
            background-color: #f9fbe7;
            transition: border-color 0.3s ease;
        }

        input:focus {
            border-color: #66bb6a;
            outline: none;
        }

        button {
            width: 100%;
            background-color: #43a047;
            color: white;
            padding: 14px;
            border: none;
            border-radius: 30px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #2e7d32;
        }

        .error {
            color: #d32f2f;
            font-size: 0.95rem;
            margin-bottom: 15px;
            text-align: left;
        }

        .link {
            display: block;
            margin-top: 25px;
            color: #388e3c;
            text-decoration: none;
            font-size: 0.95rem;
            text-align: center;
        }

        .link:hover {
            text-decoration: underline;
        }

        @media (max-width: 480px) {
            .login-container {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>

<div class="login-container">
    <h2>Welcome Back 👋</h2>

    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

    <form action="/login" method="post">
        <label for="email">Email</label>
        <input type="email" name="email" placeholder="you@example.com" required>

        <label for="password">Password</label>
        <input type="password" name="password" placeholder="••••••••" required>

        <button type="submit">Login</button>
    </form>

    <a class="link" href="/register">Don't have an account? Sign up</a>
</div>

</body>
</html>
