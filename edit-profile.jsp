<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to bottom right, #e6f4ea, #d0f0c0);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .edit-container {
            background-color: #ffffff;
            padding: 40px 35px;
            border-radius: 16px;
            box-shadow: 0 12px 25px rgba(0, 128, 0, 0.15);
            width: 440px;
            text-align: center;
            animation: fadeIn 1s ease;
        }

        h2 {
            color: #2e7d32;
            font-size: 26px;
            margin-bottom: 20px;
        }

        input[type="text"],
        input[type="email"],
        input[type="file"] {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #a5d6a7;
            border-radius: 6px;
        }

        button {
            background-color: #66bb6a;
            border: none;
            color: white;
            padding: 10px 22px;
            border-radius: 8px;
            font-size: 14px;
            margin-top: 15px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #388e3c;
        }

        a.back-btn {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            color: #388e3c;
            font-size: 14px;
        }

        .message {
            color: green;
            margin-bottom: 10px;
        }

        .error {
            color: red;
            margin-bottom: 10px;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>

<div class="edit-container">
    <h2>✏️ Edit Profile</h2>

    <c:if test="${not empty message}">
        <div class="message">${message}</div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form method="post" action="/update-profile" enctype="multipart/form-data">
        <input type="text" name="username" placeholder="Enter username" value="${user.username}" required />
        <input type="email" name="email" placeholder="Enter email" value="${user.email}" required />
        <input type="file" name="photo" accept="image/*" />

        <button type="submit">💾 Save Changes</button>
    </form>

    <a class="back-btn" href="/profile-view">⬅ Back to Profile</a>
</div>

</body>
</html>
