<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.billCategory.BillCategory" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Bill Category</title>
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
        .form-container {
            position: relative;
            z-index: 2;
            background-color: rgba(255, 255, 255, 0.95);
            padding: 50px;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.2);
            width: 500px;
            margin-left: 460px;
        	margin-top: 100px;
        	margin-bottom: 100px;
        }
        h2 {
            text-align: center;
            color: #104F55;
            margin-bottom: 20px;
        }
        form p {
            margin-bottom: 15px;
            font-size: 16px;
            color: #104F55;
        }
        input[type="text"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #32746e;
            border-radius: 6px;
        }
        input[type="submit"] {
            width: 100%;
            padding: 10px;
            background-color: #32746e;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #104F55;
        }
    </style>
</head>
<body>
<jsp:include page="header.jsp" />
    <div class="form-container">
        <h2>Update Bill Category</h2>
        <form action="CategoryUpdateServlet" method="post">
            <input type="hidden" name="billId" value="<%= request.getParameter("billId") %>" />
            <p>Category Name:</p>
            <input type="text" name="categoryName" value="<%= request.getParameter("name") %>" />
            <p>Description:</p>
            <input type="text" name="description" value="<%= request.getParameter("desc") %>" />
            <br/><br/>
            <input type="submit" value="Update Category" />
        </form>
    </div>
    <jsp:include page="footer.jsp" />
</body>
</html>
