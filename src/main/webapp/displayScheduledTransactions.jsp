<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Scheduled Transactions</title>
<link rel="stylesheet" href="css/TablesNew.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
	<jsp:include page="header.jsp" />
<h2>Scheduled Transactions</h2>
<table>
    <thead>
        <tr>
            <th>Trans ID</th>
            <th>User ID</th>
            <th>From Account</th>
            <th>To Account</th>
            <th>Bank</th>
            <th>Amount</th>
            <th>Date</th>
            <th>Time</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="s" items="${scheduledList}">
            <tr>
                <td>${s.s_trans_id}</td>
                <td>${s.user_id}</td>
                <td>${s.s_from_account}</td>
                <td>${s.s_to_account}</td>
                <td>${s.s_bank}</td>
                <td>${s.s_amount}</td>
                <td>${s.date}</td>
                <td>${s.time}</td>
                <td class="action-cell">
                    <a href="updateScheduledTrans.jsp?s_trans_id=${s.s_trans_id}&user_id=${s.user_id}&s_from_account=${s.s_from_account}&s_to_account=${s.s_to_account}&s_bank=${s.s_bank}&s_amount=${s.s_amount}&date=${s.date}&time=${s.time}" class="btn btn-update">
                        <i class="fas fa-edit"></i> Update
                    </a>
                    <form action="deleteScheduledServlet" method="post" onsubmit="return confirm('Are you sure you want to cancel this transaction?');">
                        <input type="hidden" name="s_trans_id" value="${s.s_trans_id}"/>
                        <button type="submit" class="btn btn-delete">
                            <i class="fas fa-times-circle"></i> Cancel
                        </button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>
</body>
</html>
