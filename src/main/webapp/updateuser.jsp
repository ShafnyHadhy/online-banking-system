<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update My Profile</title>
    <link rel="stylesheet" href="css/updateuser.css" type="text/css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
</head>
<body>

    <jsp:include page="header.jsp" />

    <%
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String nic = request.getParameter("nic");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String username = request.getParameter("uname");
        String password = request.getParameter("pass");
    %>

    <div class="form-wrapper">
        <form action="update" method="post">
            <h2>Update My Profile</h2>

            <input type="hidden" name="cusid" value="<%= id %>">

            <div class="form-grid">
                <div class="form-column">
                    <label>NIC:</label>
                    <input type="text" name="nic" value="<%= nic %>" readonly>

                    <label>Name:</label>
                    <input type="text" name="name" value="<%= name %>">
                </div>

                <div class="form-column">
                    <label>Email:</label>
                    <input type="text" name="email" value="<%= email %>">

                    <label>Phone Number:</label>
                    <input type="text" name="phone" value="<%= phone %>">
                </div>
            </div>

            <div class="form-row">
                <label>User Name:</label>
                <input type="text" name="uname" value="<%= username %>">

                <label>Password:</label>
                <input type="password" name="pass" value="<%= password %>">
            </div>

            <input type="submit" name="submit" value="Update My Data">
        </form>
    </div>

</body>
</html>
