<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Event List</title>
</head>
<body>
    <h2>Upcoming Events</h2>

    <!-- Success message after booking -->
    <c:if test="${param.booked != null}">
        <p style="color: green;">✅ Event booked successfully!</p>
    </c:if>

    <table border="1" cellpadding="10">
        <tr>
            <th>Title</th>
            <th>Description</th>
            <th>Location</th>
            <th>Date</th>
            <th>Action</th>
        </tr>

        <c:forEach var="event" items="${events}">
            <tr>
                <td>${event.title}</td>
                <td>${event.description}</td>
                <td>${event.location}</td>
                <td>${event.date}</td>
                <td>
                    <a href="/book/${event.id}">Book Now</a>
                </td>
            </tr>
        </c:forEach>
    </table>
    <p>Want to see your bookings? <a href="/my-bookings?email=youremail@gmail.com">Click here</a></p>

</body>
</html>
