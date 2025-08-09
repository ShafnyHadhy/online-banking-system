<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction Form</title>
<link rel="stylesheet" href="css/FormNew.css">
</head>
<body>
	 <jsp:include page="header.jsp" />

	<form action="insertTransactionsServlet" method="post">
		  <h2>Make a Transaction</h2>
		
		  <div class="input-container">
		    <i class="fas fa-user"></i>
		    <input type="text" id="user_id" name="user_id" placeholder="User ID" required>
		  </div>
		
		  <div class="input-container">
		    <i class="fas fa-university"></i>
		    <input type="text" id="from_account" name="from_account" placeholder="From Account" 
		    maxLength="8" pattern="\d{8}" title="Must contain 8 characters"
		    required>
		  </div>
		
		  <div class="input-container">
		    <i class="fas fa-university"></i>
		    <input type="text" id="to_account" name="to_account" placeholder="To Account" required>
		  </div>
		
		  <div class="input-container">
		    <i class="fas fa-bank"></i>
		    <input type="text" id="bank" name="bank" placeholder="Bank" required>
		  </div>
		
		  <div class="input-container">
		    <i class="fas fa-money-bill-wave"></i>
		    <input type="number" step="0.01" min="10.0" id="amount" name="amount" placeholder="Amount" required>
		  </div>
		
		  <input type="submit" value="Submit Transaction">
	</form>

</body>
</html>
