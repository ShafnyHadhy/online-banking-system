<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<title>Payment Dashboard</title>
	<link rel="stylesheet" href="css/Dash.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
	<jsp:include page="header.jsp" />
	    <div class="dashboard-wrapper">
	        <h1>Payment Control</h1>
	        <div class="card-grid">
	            <a href="paymentForm.jsp" class="card">
	                <i class="fas fa-paper-plane"></i>
	                <h3>Make a Payment</h3>
	                <p>Quickly pay your bills.</p>
	            </a>
	            <a href="ViewPaymentServlet" class="card">
	                <i class="fas fa-receipt"></i>
	                <h3>View Payments</h3>
	                <p>Check your payment history.</p>
	            </a>
	            <a href="CategoryViewServlet" class="card">
	                <i class="fas fa-receipt"></i>
	                <h3>View Bill Categories</h3>
	                <p>See where to pay.</p>
	            </a>
	        </div>
	    </div>
</body>
<jsp:include page="footer.jsp" />
</html>