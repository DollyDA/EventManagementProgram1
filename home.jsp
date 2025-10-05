<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome | Event Manager</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #a8e6cf, #dcedc1);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            animation: fadeIn 1s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .home-container {
            text-align: center;
            background: rgba(255, 255, 255, 0.1);
            padding: 60px 40px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
            backdrop-filter: blur(10px);
        }

        h1 {
            font-size: 36px;
            color: #2e7d32;
            margin-bottom: 10px;
        }

        p {
            font-size: 16px;
            color: #33691e;
            margin-bottom: 40px;
        }

        .btn {
            display: inline-block;
            padding: 12px 28px;
            font-size: 16px;
            border-radius: 30px;
            border: none;
            background-color: #43a047;
            color: #fff;
            cursor: pointer;
            text-decoration: none;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .btn:hover {
            background-color: #2e7d32;
            transform: translateY(-2px);
        }

        .logo {
            width: 100px;
            height: auto;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="home-container">
        <h1>Welcome to Event Manager</h1>
        <p>Plan, Organize & Manage your events with ease</p>

        <a href="/login" class="btn">🚀 Let's Start</a>
    </div>
</body>
</html>
