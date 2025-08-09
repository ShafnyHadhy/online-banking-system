<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Schedule Transaction</title>
<link rel="stylesheet" href="css/FormNew.css">
</head>
<body>
	<jsp:include page="header.jsp" />
	
	<form action="insertScheduledTransactionsServlet" method="post">
	  <h2>Schedule a Transaction</h2>
	
		  <div class="input-container">
		    <i class="fas fa-user"></i>
		    <input type="text" id="user_id" name="user_id" placeholder="User ID" required>
		  </div>
		
		  <div class="input-container">
		    <i class="fas fa-university"></i>
		    <input type="text" id="s_from_account" name="s_from_account" placeholder="From Account" 
		    maxLength="8" pattern="\d{8}" title="Must contain 8 characters"
		    required>
		  </div>
		
		  <div class="input-container">
		    <i class="fas fa-university"></i>
		    <input type="text" id="s_to_account" name="s_to_account" placeholder="To Account" required>
		  </div>
		
		  <div class="input-container">
		    <i class="fas fa-bank"></i>
		    <input type="text" id="s_bank" name="s_bank" placeholder="Bank" required>
		  </div>
		
		  <div class="input-container">
		    <i class="fas fa-money-bill-wave"></i>
		    <input type="number" step="0.01" min="10.0" id="s_amount" name="s_amount" placeholder="Amount" required>
		  </div>
		
		  <div class="date-time-container">
		    <div class="input-container">
			    <i class="fas fa-calendar-alt"></i>
			    <input type="date" id="date" name="date" required min="" />
			</div>
		    <div class="input-container">
		      <i class="fas fa-clock"></i>
		      <input type="time" id="time" name="time" required>
		    </div>
		  </div>
	
	  <input type="submit" value="Schedule Transaction">
	</form>
	
	<script>
	    // Set the min attribute to today's date
	    document.getElementById('date').min = new Date().toISOString().split('T')[0];
	</script>
</body>
</html>
