<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Terms and Conditions | iBank</title>

  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>
    body {
      font-family: 'Poppins', sans-serif;
      min-height: 100vh;
      width: 100%;
      background-image: linear-gradient(122deg, #32746e 10%, #01200F 100%);
      position: relative;
      margin: 0;
      padding: 0;
    }

    .page-wrapper {
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }

    main {
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      padding: 20px;
    }

    ::selection {
      color: #32746e;
      background: #104F55;
    }

    body::before,
    body::after {
      pointer-events: none;
      content: '';
      position: fixed;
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

    .terms-container {
      background: rgba(255, 255, 255, 0);
      backdrop-filter: blur(12px);
      border-radius: 20px;
      padding: 50px 40px;
      max-width: 850px;
      width: 100%;
      text-align: center;
      z-index: 1;
      color: white;
      box-shadow: 0 8px 40px rgba(0,0,0,0.5), 0 0 20px rgba(50, 116, 110, 0.5);
      animation: fadeIn 1.5s ease;
      border: 1px solid rgba(50, 116, 110, 0.4);
      margin-top: 100px;
      margin-bottom: 70px;
    }

    .terms-container:hover {
      transform: translateY(-10px) scale(1.02);
      box-shadow: 0 12px 50px rgba(0,0,0,0.6), 0 0 30px rgba(50, 116, 110, 0.7);
    }

    .terms-container h1 {
      font-size: 3rem;
      margin-bottom: 20px;
      font-weight: bold;
      background: linear-gradient(90deg, #34e89e, #0f3443);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      animation: gradientMove 3s infinite alternate;
    }

    .terms-container p {
      font-size: 1.2rem;
      line-height: 1.5;
      color: #bbbbbb;
      margin-top: 25px;
      text-align: center;
    }

    .highlight {
      color: #31b193;
      font-weight: bold;
    }

    .terms-container .icon {
      position: absolute;
      top: 15px;
      right: 25px;
      font-size: 25px;
      color: #577a62;
      font-weight: bold;
      letter-spacing: 2px;
      font-family: 'Arial Black', sans-serif;
      animation: slideIn 1.2s ease-in-out;
    }

    @keyframes gradientMove {
      0% { background-position: 0% 50%; }
      100% { background-position: 100% 50%; }
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(30px); }
      to { opacity: 1; transform: translateY(0); }
    }

    @keyframes slideIn {
      from { opacity: 0; transform: translateX(30px); }
      to { opacity: 1; transform: translateX(0); }
    }
  </style>

</head>

<body>
  <div class="page-wrapper">
    <jsp:include page="header.jsp" />

    <main>
      <div class="terms-container">
        <div class="icon">iBank</div>
        <h1 id="heading">Terms & Conditions</h1>
        <p>
	      Welcome to <span class="highlight">iBank</span>. By accessing or using our services, you agree to comply with 
	      these Terms and our Privacy Policy. You must be at least 18 years old to use our platform. It is 
	      your responsibility to maintain the confidentiality of your account credentials.
	      We offer digital banking services such as payments, transfers, and account management. 
	      We take security seriously, but you acknowledge that no system is completely secure. You 
	      agree not to misuse our services in any fraudulent or illegal activities. We may suspend 
	      or terminate access to our services if Terms are violated. <span class="highlight">iBank</span> is not liable for any damages 
	      arising from the use of our platform. Terms may change at any time without prior notice. 
	      <br><br>For any questions, please contact <span class="highlight">support@ibank.com</span>.
	    </p>
      </div>
    </main>

    <jsp:include page="footer.jsp" />
  </div>

  <script>
    const heading = document.getElementById('heading');
    const text = "Terms & Conditions";
    let index = 0;
    heading.innerHTML = "";

    function typeEffect() {
      if (index < text.length) {
        heading.innerHTML += text.charAt(index);
        index++;
        setTimeout(typeEffect, 70);
      }
    }
    window.onload = typeEffect;
  </script>
</body>

</html>
