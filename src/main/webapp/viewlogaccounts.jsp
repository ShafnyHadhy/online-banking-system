<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Account Holders</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700&display=swap');

        body {
            font-family: "Poppins", sans-serif;
            padding: 20px;
            background-image: linear-gradient(122deg, #32746e 10%, #01200F 100%);
            z-index: 0;
            min-height: 100vh;
            width: 90%;
            margin: 0 auto;
        }

        ::selection {
            color: #32746e;
            background: #104F55;
        }

        body::before,
        body::after {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            height: 100%;
            width: 100%;
        }

        body::before {
            clip-path: circle(30% at left 20%);
            opacity: 0.4;
            background-image: linear-gradient(135deg, #104F55 10%, #32746e 100%);
            z-index: -1;
        }

        body::after {
            opacity: 0.4;
            clip-path: circle(25% at right 80%);
            background-image: linear-gradient(135deg, #104F55 10%, #32746e 100%);
            z-index: -1;
        }

        h2 {
            color: #ffffff;
            text-align: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            position: relative;
            z-index: 1;
            background-color: #ffffff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }

        th {
            background-color: #004d40;
            color: white;
        }

        tr:nth-child(even) td {
            background-color: #f1f8f6;
        }

        tr:nth-child(odd) td {
            background-color: #ffffff;
        }
    </style>
</head>
<body>

    <h2>Registered Users with Bank Accounts</h2>

    <table border="1" cellpadding="10" cellspacing="0">
        <tr>
            <th>Account Number</th>
            <th>Name</th>
            <th>NIC</th>
            <th>Balance</th>
            <th>Account Type</th>
        </tr>

        <c:forEach var="acc" items="${accountUsers}">
            <tr>
                <td>${acc.accNo}</td>
                <td>${acc.name}</td>
                <td>${acc.nic}</td>
                <td>${acc.balance}</td>
                <td>${acc.accType}</td>
            </tr>
        </c:forEach>
    </table>

</body>
</html>
