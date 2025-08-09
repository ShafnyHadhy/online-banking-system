<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.billCategory.BillCategory" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Bill Categories</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s ease;
        }
        body {
            min-height: 100vh;
            width: 100%;
            justify-content: center;
            align-items: center;
            background-image: linear-gradient(122deg, #32746e 10%, #01200F 100%);
            position: relative;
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
            z-index: -1;
        }
        body::before {
            clip-path: circle(30% at left 20%);
            opacity: 0.4;
            background-image: linear-gradient(135deg, #104F55 10%, #32746e 100%);
        }
        body::after {
            opacity: 0.4;
            clip-path: circle(25% at right 80%);
            background-image: linear-gradient(135deg, #104F55 10%, #32746e 100%);
        }
        .table-container {
            position: relative;
            z-index: 2;
            background-color: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0,0,0,0.2);
            width: 80%;
            max-width: 1000px;
            margin-left: 170px;
        	margin-top: 80px;
        	margin-bottom: 80px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table th, table td {
            padding: 12px 16px;
            text-align: center;
            border: 1px solid #32746e;
        }
        table th {
            background-color: #32746e;
            color: white;
        }
        table tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        table tr:hover {
            background-color: #e0f7f1;
        }
        h2 {
            text-align: center;
            color: #104F55;
            margin-bottom: 20px;
        }
        a {
            color: #104F55;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
	 <jsp:include page="header.jsp" />
    <div class="table-container">
        <h2>Available Bill Categories</h2>
        <table>
            <tr>
                <th>Bill ID</th>
                <th>Category Name</th>
                <th>Description</th>
                <th>Action</th>
            </tr>
            <%
                List<BillCategory> list = (List<BillCategory>) request.getAttribute("categoryList");
                for (BillCategory cat : list) {
            %>
            <tr>
                <td><%= cat.getBillId() %></td>
                <td><%= cat.getCategoryName() %></td>
                <td><%= cat.getDescription() %></td>
                <td><a href="updateCategory.jsp?billId=<%=cat.getBillId()%>&name=<%=cat.getCategoryName()%>&desc=<%=cat.getDescription()%>">Update</a></td>
            </tr>
            <% } %>
        </table>
    </div>
    <jsp:include page="footer.jsp" />
</body>
</html>
