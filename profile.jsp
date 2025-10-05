<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to bottom right, #e6f4ea, #d0f0c0);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .profile-container {
            background: #ffffff;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 12px 25px rgba(0, 128, 0, 0.15);
            text-align: center;
            width: 420px;
            animation: fadeIn 0.6s ease-in-out;
        }

        h2 {
            color: #2e7d32;
            margin-bottom: 20px;
        }

        .photo-box img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid #c8e6c9;
            margin-bottom: 15px;
        }

        .btn {
            background-color: #66bb6a;
            color: white;
            padding: 8px 18px;
            text-decoration: none;
            border-radius: 8px;
            margin: 6px;
            display: inline-block;
            border: none;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn:hover {
            background-color: #43a047;
        }

        .upload-form {
            margin-top: 10px;
        }

        .upload-form input[type="file"] {
            margin-top: 10px;
            margin-bottom: 10px;
        }

        p {
            font-size: 15px;
            color: #333;
        }

        strong {
            color: #1b5e20;
        }

        .message {
            color: green;
            font-size: 14px;
            margin-top: 8px;
        }

        .error {
            color: red;
            font-size: 14px;
            margin-top: 8px;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="profile-container">
    <h2>🌿 My Profile</h2>

    <!-- Profile Image -->
    <div class="photo-box">
        <c:choose>
            <c:when test="${not empty user.photoPath}">
                <img src="${pageContext.request.contextPath}/uploads/${user.photoPath}" alt="Profile Photo" />
            </c:when>
            <c:otherwise>
                <img src="${pageContext.request.contextPath}/resources/images/default-profile.png" alt="Default Photo" />
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Upload Photo Form -->
    <form method="post" action="${pageContext.request.contextPath}/uploadPhoto"
          enctype="multipart/form-data" class="upload-form">
        <input type="file" name="photo" accept="image/*" required />
        <br/>
        <button type="submit" class="btn">📤 Upload Photo</button>
    </form>

    <!-- Success or Error Message -->
    <c:if test="${not empty message}">
        <div class="message">${message}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <!-- User Info -->
    <p><strong>Username:</strong> ${user.username}</p>
    <p><strong>Email:</strong> ${user.email}</p>

    <!-- Navigation -->
    <a href="${pageContext.request.contextPath}/dashboard" class="btn">⬅ Dashboard</a>
    <a href="${pageContext.request.contextPath}/logout" class="btn">🚪 Logout</a>
</div>

</body>
</html>
