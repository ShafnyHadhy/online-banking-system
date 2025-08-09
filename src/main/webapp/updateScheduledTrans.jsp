<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Scheduled Transaction</title>
<link rel="stylesheet" href="css/FormNew.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<%
    int s_trans_id = Integer.parseInt(request.getParameter("s_trans_id"));
    int user_id = Integer.parseInt(request.getParameter("user_id"));
    String s_from_account = request.getParameter("s_from_account");
    String s_to_account = request.getParameter("s_to_account");
    String s_bank = request.getParameter("s_bank");
    double s_amount = Double.parseDouble(request.getParameter("s_amount"));
    String date = request.getParameter("date");   
    String time = request.getParameter("time");
%>

<form action="updateScheduledServlet" method="post">
    <h2>Update Scheduled Transaction</h2>

    <input type="hidden" id="s_trans_id" name="s_trans_id" value="<%=s_trans_id%>">

    <div class="input-container">
        <i class="fas fa-user"></i>
        <input type="text" id="user_id" name="user_id" value="<%=user_id%>" readonly>
    </div>

    <div class="input-container">
        <i class="fas fa-university"></i>
        <input type="text" id="s_from_account" name="s_from_account" value="<%=s_from_account%>" required>
    </div>

    <div class="input-container">
        <i class="fas fa-user"></i>
        <input type="text" id="s_to_account" name="s_to_account" value="<%=s_to_account%>" required>
    </div>

    <div class="input-container">
        <i class="fas fa-building-columns"></i>
        <input type="text" id="s_bank" name="s_bank" value="<%=s_bank%>" required>
    </div>

    <div class="input-container">
        <i class="fas fa-dollar-sign"></i>
        <input type="number" step="0.01" id="s_amount" name="s_amount" value="<%=s_amount%>" required>
    </div>

    <div class="date-time-container">
        <div class="input-container">
            <i class="fas fa-calendar"></i>
            <input type="date" id="date" name="date" value="<%=date%>" required>
        </div>
        <div class="input-container">
            <i class="fas fa-clock"></i>
            <input type="time" id="time" name="time" value="<%=time%>" required>
        </div>
    </div>

    <input type="submit" value="Update Transaction">
</form>

</body>
</html>