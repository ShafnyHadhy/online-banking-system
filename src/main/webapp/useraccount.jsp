<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    :root {
        --midnight-green: #104F55;
        --myrtle-blue: #32746D;
        --cambridge-blue: #9EC5AB;
        --dark-green: #01200F;
        --night: #011502;
        --white: #FFFFFF;
        --light-green: #CFFFE5;
        --hover-green: #66cdaa;
    }

    body {
        background: linear-gradient(220deg, #32746e 10%, #01200F 100%);
        color: var(--white);
        font-family: "Poppins", sans-serif;
        height: auto;
        width: 100%;
        flex-direction: column;
        justify-content: space-between;
        position: relative;
    }

    body::before, body::after {
        content: '';
        position: absolute;
        left: 0;
        top: 0;
        height: 100%;
        width: 100%;
    }

    body::before {
        clip-path: circle(30% at left 20%);
        opacity: 0.7;
        background-image: linear-gradient(135deg, #104F55 10%, #32746e 100%);
        z-index: -1;
    }

    body::after {
        clip-path: circle(25% at right 80%);
        opacity: 0.7;
        background-image: linear-gradient(135deg, #104F55 10%, #32746e 100%);
        z-index: -1;
    }

    .profile-container {
        background-color: rgba(50, 116, 109, 0);
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.4);
        max-width: 900px;
        width: 70%;
        margin-bottom: 70px;
        margin-top: 70px;
        backdrop-filter: blur(3px);

    }

    h2, h3 {
        text-align: center;
        color: var(--cambridge-blue);
        margin-bottom: 30px;
        font-weight: 600;
    }

    img.rounded-circle {
        border: 4px solid var(--light-green);
        background-color: var(--white);
    }

    table {
        width: 100%;
        background-color: rgba(255, 255, 255, 0.06);
        border-radius: 10px;
        overflow: hidden;
        margin-top: 20px;
    }

    td {
        padding: 12px 16px;
        color: var(--white);
        border-bottom: 1px solid rgba(255, 255, 255, 0.2);
        transition: background 0.3s ease;
    }

    tr:hover td {
        background-color: rgba(255, 255, 255, 0.08);
    }

    .btn-custom {
        background-color: var(--midnight-green);
        color: var(--white);
        border: none;
        transition: all 0.3s ease-in-out;
    }

    .btn-custom:hover {
        background-color: var(--hover-green);
        color: var(--dark-green);
        transform: scale(1.05);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
    }

    .link-white {
        color: var(--cambridge-blue);
        font-weight: 500;
    }

    .link-white:hover {
        text-decoration: underline;
        color: var(--light-green);
    }

</style>
</head>
<body>
    <jsp:include page="header.jsp" />

    <div class="container d-flex justify-content-center align-items-center flex-column min-vh-100">
      <div class="profile-container">

        <c:choose>
            <c:when test="${not empty sessionScope.userDetails}">
                <c:forEach var="user" items="${sessionScope.userDetails}">
                    <div class="text-center mb-4">
                        <img src="https://www.w3schools.com/howto/img_avatar.png" class="rounded-circle" alt="User Avatar" width="100" height="100">
                        <h3 class="mt-3">Welcome, <c:out value="${user.name}" />!</h3>
                    </div>
                </c:forEach>

                <table>
                    <c:forEach var="usr" items="${sessionScope.userDetails}">
                        <c:set var="id" value="${usr.id}"/>
                        <c:set var="name" value="${usr.name}"/>
                        <c:set var="nic" value="${usr.nic}"/>
                        <c:set var="email" value="${usr.email}"/>
                        <c:set var="phone" value="${usr.phone}"/>
                        <c:set var="username" value="${usr.username}"/>
                        <c:set var="password" value="${usr.password}"/>

                        <tr><td>ID:</td><td>${usr.id}</td></tr>
                        <tr><td>Name:</td><td>${usr.name}</td></tr>
                        <tr><td>NIC:</td><td>${usr.nic}</td></tr>
                        <tr><td>Email:</td><td>${usr.email}</td></tr>
                        <tr><td>Phone No:</td><td>${usr.phone}</td></tr>
                        <tr><td>User Name:</td><td>${usr.username}</td></tr>
                        <tr><td>Password:</td><td>********</td></tr>
                    </c:forEach>
                </table>

                <div class="text-center mt-4">
                    <c:url value="updateuser.jsp" var="userupdate">
                        <c:param name="id" value="${id}"/>
                        <c:param name="name" value="${name}"/>
                        <c:param name="nic" value="${nic}"/>
                        <c:param name="email" value="${email}"/>
                        <c:param name="phone" value="${phone}"/>
                        <c:param name="uname" value="${username}"/>
                        <c:param name="pass" value="${password}"/>
                    </c:url>
                    <a href="${userupdate}">
                        <button class="btn btn-custom me-2">Update My Data</button>
                    </a>

                    <c:url value="deleteuser.jsp" var="userdelete">
                        <c:param name="id" value="${id}"/>
                        <c:param name="name" value="${name}"/>
                        <c:param name="nic" value="${nic}"/>
                        <c:param name="email" value="${email}"/>
                        <c:param name="phone" value="${phone}"/>
                        <c:param name="uname" value="${username}"/>
                        <c:param name="pass" value="${password}"/>
                    </c:url>
                    <a href="${userdelete}">
                        <button class="btn btn-custom">Delete My Account</button>
                    </a>
                </div>
            </c:when>

            <c:otherwise>
                <div class="alert alert-warning text-center">
                    <strong>Error:</strong> No user details found. Please login again.
                </div>
            </c:otherwise>
        </c:choose>

      </div>
    </div>

    <jsp:include page="footer.jsp" />
</body>
</html>
