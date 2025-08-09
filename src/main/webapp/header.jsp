<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Header</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<link rel="stylesheet" href="css/header.css">

<meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>

<header>
    <nav class="navbar">
        <div class="logo"><span>i</span>Bank</div>
	        <ul class="menu">
	        
	            <li><a href="home.jsp">Home</a></li>
	            
	            <%
	                Object user = session.getAttribute("user");
	                if (user != null) {
	            %>
	            
	            <li><a href="#">Loans</a></li>
	            <li><a href="TransDashboard.jsp">Transactions</a></li>
	            <li><a href="billDashboard.jsp">Payments</a></li>
	            <%
	                }
	            %>
	        
	            <li><a href="contactus.jsp">Contact</a></li>
	        </ul>
        <div class="buttons">
	            <%
	                if (user == null) {
	            %>
	                <a href="login.jsp"><input type="button" value="Login"></a> 
	                <a href="register.jsp"><input type="button" value="Register"></a>
	            <%
				    } else {
				        String role = (String)session.getAttribute("role");
				        if (role.contains("admin")) {
				%>
				    <a href="admin.jsp"><input type="button" value="Admin"></a>
				<%
				        }
				%>
				    <a href="logout.jsp"><input type="button" value="Logout"></a>
				    <a href="useraccount.jsp">
				        <button class="profile-btn">
				            <i class="fas fa-user-circle"></i>Profile
				        </button>
				    </a>
				<%
				        
				    }
				%>
        </div>
    </nav>
</header>

</body>
</html>
