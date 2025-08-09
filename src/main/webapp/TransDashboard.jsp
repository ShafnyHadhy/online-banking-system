<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Transaction Dashboard</title>
    <link rel="stylesheet" href="css/Dash.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
	<jsp:include page="header.jsp" />
	    <div class="dashboard-wrapper">
	        <h1>Fund Transactions</h1>
	        <div class="card-grid">
	            <a href="insertTransaction.jsp" class="card">
	                <i class="fas fa-paper-plane"></i>
	                <h3>Make a Transaction</h3>
	                <p>Quickly transfer funds to other accounts.</p>
	            </a>
	            <a href="GetAllTransactionsServlet" class="card">
	                <i class="fas fa-receipt"></i>
	                <h3>View Transactions</h3>
	                <p>Check your transaction history.</p>
	            </a>
	            <a href="insertScheduledTransaction.jsp" class="card">
	                <i class="fas fa-calendar-plus"></i>
	                <h3>Schedule a Transaction</h3>
	                <p>Plan future transactions easily.</p>
	            </a>
	            <a href="GetAllScheduledTransactionsServlet" class="card">
	                <i class="fas fa-clock"></i>
	                <h3>View Scheduled Transactions</h3>
	                <p>Track your upcoming transactions.</p>
	            </a>
	        </div>
	    </div>
</body>
<jsp:include page="footer.jsp" />
</html>
