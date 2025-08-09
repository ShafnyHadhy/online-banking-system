<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Registration</title>
  <link rel="stylesheet" href="css/register.css" type="text/css">
</head>
<body>
  <div class="container">
    <div class="title">Registration</div>
    <div class="content">
      <form action="insert" method="post" onsubmit="return validation()">
        <div class="user-details">
          <div class="input-box">
            <span class="details">Name</span>
            <input type="text" name="name" placeholder="Enter your name" required>
          </div>
          <div class="input-box">
            <span class="details">NIC</span>
            <input type="text" name="nic" placeholder="Enter nic number" required>
          </div>
          <div class="input-box">
            <span class="details">Email</span>
            <input type="email" name="email" placeholder="Enter your email" required>
          </div>
          <div class="input-box">
            <span class="details">Phone Number</span>
            <input type="text" name="phone" placeholder="Enter your number" maxLength="10" 
            pattern="\d{10}" title="Must contain 10 numbers"
            required>
          </div>
          <div class="input-box">
            <span class="details">Username</span>
            <input type="text" name="uid" placeholder="Enter your username" required>
          </div>
          <div class="input-box">
            <span class="details">Password</span>
            <input type="password" name="psw" placeholder="Enter your password" id="password" 
            required>
          </div>
          <div class="input-box">
            <span class="details">Confirm Password</span>
            <input type="password" name="cpsw" placeholder="Re-enter your password" id="confirmPassword" required>
          </div>
        </div>
        <div class="button">
          <input type="submit" name="submit" value="Register">
        </div>
      </form>
    </div>
  </div>
  
  <script>

           function validation()
           {
               var password = document.getElementById("password");
               var confirmPassword = document.getElementById("confirmPassword");
               var passwordText = password.value;
               var confirmPasswordText = confirmPassword.value;

               if(passwordText !== confirmPasswordText){
                   alert('Password not match!!');
                   return false;
               }
               return true;
           }

    </script>
</body>
</html>