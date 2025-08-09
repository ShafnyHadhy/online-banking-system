<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transactions History</title>
<link rel="stylesheet" href="css/TablesNew.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
<jsp:include page="header.jsp" />
	<h2>Transactions History</h2>
	<table>
	    <thead>
	        <tr>
	            <th>Trans ID</th>
	            <th>User ID</th>
	            <th>From Account</th>
	            <th>To Account</th>
	            <th>Bank</th>
	            <th>Amount</th>
	            <th>Action</th>
	        </tr>
	    </thead>
	    <tbody>
	        <c:forEach var="transactions" items="${allTrans}">
	            <tr>
	                <td>${transactions.trans_id}</td>
	                <td>${transactions.user_id}</td>
	                <td>${transactions.from_account}</td>
	                <td>${transactions.to_account}</td>
	                <td>${transactions.bank}</td>
	                <td>${transactions.amount}</td>
	                <td>
	                    <form action="deleteTransServlet" method="post" onsubmit="return confirm('Are you sure you want to remove this transaction from history?');">
	                        <input type="hidden" name="trans_id" value="${transactions.trans_id}"/>
	                        <button type="submit" class="btn btn-delete">
	                            <i class="fas fa-trash-alt"></i> Delete
	                        </button>
	                    </form>
	                </td>
	            </tr>
	        </c:forEach>
	    </tbody>
	</table>
</body>
</html>
