<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Make a Payment</title>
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
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 0 20px rgba(0, 0, 0, 0.2);
        width: 400px;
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
    input[type="text"], input[type="date"] {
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
        <h2>Make a Payment</h2>
        <form action="MakePaymentServlet" method="post">
            <p>User ID:</p>
            <input type="text" name="userId" />
            <p>Bill ID:</p>
            <input type="text" name="billId" />
            <p>Amount:</p>
            <input type="text" name="amount" />
            <p>Payment Date:</p>
            <input type="date" id="date" name="paymentDate" />
            <br/><br/>
            <input type="submit" value="Make Payment" />
        </form>
    </div>
    
    <script>
	    // Set the min attribute to today's date
	    document.getElementById('date').min = new Date().toISOString().split('T')[0];
	</script>
	
    <jsp:include page="footer.jsp" />
</body>
</html>
