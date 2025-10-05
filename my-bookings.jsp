<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>My Bookings</title>
</head>
<body>
    <h2>Your Booked Events</h2>

    <c:if test="${empty bookings}">
        <p>No bookings found for this email.</p>
    </c:if>

    <c:if test="${not empty bookings}">
        <table border="1" cellpadding="10">
            <tr>
                <th>Event Title</th>
                <th>Description</th>
                <th>Location</th>
                <th>Date</th>
            </tr>
            <c:forEach var="booking" items="${bookings}">
                <tr>
                    <td>${booking.event.title}</td>
                    <td>${booking.event.description}</td>
                    <td>${booking.event.location}</td>
                    <td>${booking.event.date}</td>
                </tr>
            </c:forEach>
        </table>
    </c:if>
</body>
</html>
