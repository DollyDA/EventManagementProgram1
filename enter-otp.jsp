<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Verify OTP</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #a8e6cf, #dcedc1);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #fff;
        }

        .otp-container {
            background: rgba(255, 255, 255, 0.1);
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
            width: 100%;
            max-width: 400px;
            animation: fadeIn 0.8s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #1b5e20;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #2e7d32;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: none;
            border-radius: 8px;
            background: #fff;
            color: #333;
            font-size: 15px;
            transition: box-shadow 0.3s ease;
        }

        input:focus {
            box-shadow: 0 0 8px rgba(76, 175, 80, 0.5);
        }

        button {
            width: 100%;
            background-color: #43a047;
            color: white;
            border: none;
            padding: 12px;
            font-size: 1rem;
            border-radius: 25px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #2e7d32;
        }

        .message {
            margin-bottom: 15px;
            text-align: center;
            font-size: 14px;
            color: #33691e;
        }

        .error {
            color: #ffebee;
            background: #c62828;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 5px;
            text-align: center;
        }

        .info {
            font-size: 13px;
            color: #2e7d32;
            text-align: center;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <div class="otp-container">
        <h2>Verify OTP</h2>

        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <c:if test="${not empty message}">
            <div class="message">${message}</div>
        </c:if>

        <form action="/verify-otp" method="post">
            <label for="otp">Enter OTP:</label>
            <input type="text" id="otp" name="otp" required placeholder="6-digit OTP" maxlength="6" />

            <button type="submit">Verify OTP ✅</button>
        </form>

        <p class="info">Check your email for the OTP. It is valid for one-time login only.</p>
    </div>
</body>
</html>
