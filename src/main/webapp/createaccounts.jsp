<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Bank Account (Admin)</title>
<style>
    :root {
        --midnight-green: #104F55;
        --myrtle-blue: #32746D;
        --cambridge-blue: #9EC5AB;
        --dark-green: #01200F;
        --night: #011502;
    }

    body {
       font-family: 'Poppins',sans-serif;
       background-image: linear-gradient( 183deg, #32746e  10%, #01200F 100%);	
       color: white;
 	   width: 100%;
       margin: 0;
       padding: 0;
       display: flex;
       justify-content: center;
       align-items: center;
       height: 100vh;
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
      height: 100%;
      width: 100%;
    }
  	body::before{
	    clip-path: circle(30% at left 20%);
	    opacity: 0.4;
	    background-image: linear-gradient( 135deg, #104F55 10%, #32746e 100%);
  	}
  	body::after{
	    opacity: 0.4;
	    clip-path: circle(25% at right 80%);
	    background-image: linear-gradient( 135deg, #104F55 10%, #32746e 100%);
  	}

    .form-container {
        background-color: #fff;
        padding: 50px 40px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.4);
        width: 350px;
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #01200F;
        font-size: 30px;
    }

    form {
        display: flex;
        flex-direction: column;
    }

    label {
        margin: 20px 0 10px;
        font-weight: bold;
        color: #01200F;
    }

    input[type="text"],
    input[type="number"],
    select {
        padding: 8px;
        border-radius: 5px;
        border: none;
        background-color: var(--cambridge-blue);
        color: var(--dark-green);
        font-weight: bold;
    }

    input[type="submit"] {
        margin-top: 30px;
        padding: 10px;
        background-color: var(--myrtle-blue);
        color: white;
        font-weight: bold;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: var(--cambridge-blue);
        color: var(--night);
    }
</style>
</head>
<body>

    <div class="form-container">
        <h2>Create Bank Account</h2>
        
        <form action="insertaccount" method="post">
        
            <label for="nic">NIC</label>
            <input type="text" name="nic" id="nic" required>

            <label for="type">Account Type</label>
            <select name="type" id="type" required>
                <option value="Savings">Savings</option>
                <option value="Current">Current</option>
                <option value="Fixed Deposit">Fixed Deposit</option>
            </select>

            <label for="balance">Initial Balance</label>
            <input type="number" name="balance" id="balance" min="0" step="0.01" required>

            <input type="submit" value="Create Account">
        </form>
        
    </div>
	
</body>
</html>
