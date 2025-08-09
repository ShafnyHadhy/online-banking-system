<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" dir="ltr">
  <head>
    <meta charset="UTF-8">
    <title>iBank - Home</title>
    <link rel="stylesheet" href="css/home.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.2/css/all.min.css"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
  </head>
  <body>
    <jsp:include page="header.jsp" />
    
    <%
	      Object user = session.getAttribute("user");
	      if (user != null) {
     %>
     
	<div class="accview">
	    <c:choose>
	        <c:when test="${not empty sessionScope.accDetails}">
	            <c:forEach var="acc" items="${sessionScope.accDetails}">
	                <div class="acc-card">
	                    <h2>Account No: ${acc.accno}</h2>
	                    <div class="acc-balance">
	                        <span><strong>Type:</strong> ${acc.type}</span>
	                        <span><strong>Balance:</strong> ${acc.balance}</span>
	                    </div>
	                </div>
	            </c:forEach>
	        </c:when>
	        <c:otherwise>	          
	            <div class="acc-card">
	                <h2>No Accounts Found</h2>
	                <div class="acc-balance">
	                    <span>Please add an account to get started.</span>
	                </div>
	            </div>
	        </c:otherwise>
	    </c:choose>
	</div>

	<%
        }else{
     %>

	    <section class="text-content">
	      <div class="text2-content">
	        <h2>Welcome to, <strong>iBank</strong> – <br>Your Trusted Financial Partner</h2>
	        <p>At iBank, we’re committed to making your banking experience seamless,<br>
	         secure, and accessible. Whether you’re managing your savings, applying <br>
	         for loans, or tracking transactions, we offer the tools and support <br>
	         you need anytime, anywhere.<br>
	         Join us today and take control of your financial <br>
	         future with confidence.</p>
	      </div>
	    </section>

	<%
         }
    %>
     
    <section class="offers-section">
      <div class="offers-container">
        <h1> Our Latest Offers</h1>
        <div class="offers-cards">
          <%
            String url = "jdbc:mysql://localhost:3306/online_banking_system_db?useSSL=false";
            String username = "root";
            String pwdpassword = "Shamhd@2002";

            try {
              Class.forName("com.mysql.jdbc.Driver");
              Connection con = DriverManager.getConnection(url, username, pwdpassword);

              Statement stmt = con.createStatement();
              ResultSet rs = stmt.executeQuery("SELECT * FROM offers");

              while(rs.next()) {
          %>
            <div class="offer-card">
              <h2><%= rs.getString("title") %></h2>
              <p><%= rs.getString("description") %></p>
              <div class="offer-dates">
                <span>📅 <strong>Start:</strong> <%= rs.getDate("start_date") %></span>
                <span>🕒 <strong>End:</strong> <%= rs.getDate("end_date") %></span>
              </div>
            </div>
          <%
              }
              rs.close();
              stmt.close();
              con.close();
            } catch(Exception e) {
          %>
            <div class="error-msg">Error: <%= e.getMessage() %></div>
          <%
            }
          %>
        </div>
      </div>
    </section>

    <jsp:include page="footer.jsp" />
  </body>
</html>
