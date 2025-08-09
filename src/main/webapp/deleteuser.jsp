<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Delete My Account</title>
	 <link rel="stylesheet" href="css/deleteuser.css" type="text/css">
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
	 <div class="page-container">
	 <form action="delete" method="post">
        <h2>Delete My Account</h2>

        <input type="hidden" name="userid" value="<%= id %>" readonly>

        <label>Name:</label>
        <input type="text" name="name" value="<%= name %>" readonly>

        <label>NIC:</label>
        <input type="text" name="nic" value="<%= nic %>" readonly>

        <label>Email:</label>	
        <input type="text" name="email" value="<%= email %>" readonly>

        <label>Phone Number:</label>
        <input type="text" name="phone" value="<%= phone %>" readonly>

        <label>User Name:</label>
        <input type="text" name="uname" value="<%= username %>" readonly>

        <input type="submit" name="submit" value="Delete My Account">
    </form>
    </div>
    
</body>
</html>