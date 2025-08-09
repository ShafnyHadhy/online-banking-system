<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Accounts</title>
<style>
    :root {
        --midnight-green: #104F55;
        --myrtle-blue: #32746D;
        --cambridge-blue: #9EC5AB;
        --dark-green: #01200F;
        --night: #011502;
    }

    body {
        margin: 0;
        height: auto;
  		width: 100%;
        font-family: 'Poppins',sans-serif;
        background-image: linear-gradient( 270deg, #32746e  10%, #01200F 100%);
        color: var(--cambridge-blue);
        display: flex;
        flex-direction: column;
        align-items: center;
        z-index: 0;
    }
    
    ::selection{
      color: #32746e;
      background: #104F55;
    }
    body::before,
    body::after{
      content: '';
      position: absolute;
      left: 0;
      top: 0;
      height: 200%;
      width: 100%;
      pointer-events: none;
    }
  body::before{
    clip-path: circle(30% at left 20%);
    opacity: 0.4;
    background-image: linear-gradient( 135deg, #104F55 10%, #32746e 100%);
    z-index: -1; 
    pointer-events: none;
  }
  body::after{
    opacity: 1;
    clip-path: circle(25% at right 80%);
    background-image: linear-gradient( 135deg, #104F55 10%, #32746e 100%);
    z-index: -1; 
  }

    h2 {
        color: #fff;
        margin-bottom: 20px;
    }

    table {
        width: 80%;
        border-collapse: collapse;
        background-color: var(--midnight-green);
        color: white;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.5);
    }

    th, td {
        padding: 12px 16px;
        border: 1px solid var(--dark-green);
        text-align: center;
    }

    th {
    	padding: 20px 16px;
        background-color: var(--dark-green);
        color: white;	
    }

    tr:nth-child(even) {
        background-color: #32746D;
    }

    tr:hover {
        background-color: var(--cambridge-blue);
        color: var(--dark-green);
    }
</style>
</head>
<body>
	<!-- Create Account Button -->
<a href="createaccounts.jsp" style="
    display: inline-block;
    padding: 12px 24px;
    margin-top: 30px;
    margin-bottom: 20px;
    background-color: var(--cambridge-blue);
    color: var(--dark-green);
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    text-decoration: none;
    box-shadow: 0 4px 10px rgba(0,0,0,0.3);
    transition: background-color 0.3s, transform 0.2s;
" onmouseover="this.style.backgroundColor='white'; this.style.transform='scale(1.05)';"
  onmouseout="this.style.backgroundColor='var(--cambridge-blue)'; this.style.transform='scale(1)';">
    + Create Bank Account
</a>
	
	
    <h2>All Bank Accounts</h2>

    <table>
        <tr>
            <th>Account Number</th>
            <th>NIC</th>
            <th>Account Type</th>
            <th>Balance</th>
        </tr>
        
        <c:forEach var="acc" items="${accDetails}">
            <tr>
                <td>${acc.accno}</td>
                <td>${acc.nic}</td>
                <td>${acc.type}</td>
                <td>${acc.balance}</td>
            </tr>
        </c:forEach>
    </table>

    <script>
        const params = new URLSearchParams(window.location.search);
        if (params.get('status') === 'success') {
            alert("Account created successfully!");
        }
    </script>

</body>
</html>
