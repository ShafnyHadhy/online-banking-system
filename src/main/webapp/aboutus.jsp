<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>About Us | iBank</title>

  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
      transition: all 0.3s ease;
    }

    body {
	  height: auto;
	  width: 100%;
	  display: flex;
	  flex-direction: column;
	  justify-content: space-between;
	  background-image: linear-gradient(122deg, #32746e 10%, #01200F 100%);
	  position: relative;
	  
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

    .about-container {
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
      position: relative;
      border: 1px solid rgba(50, 116, 110, 0.4);
      transition: transform 0.5s ease, box-shadow 0.5s ease;
    }
    
    .content-wrapper {
	  flex: 1;
	  display: flex;
	  justify-content: center;
	  align-items: center;
	  margin-top: 100px;
	  margin-bottom: 100px;
	}
    

    .about-container:hover {
      transform: translateY(-10px) scale(1.02);
      box-shadow: 0 12px 50px rgba(0,0,0,0.6), 0 0 30px rgba(50, 116, 110, 0.7);
    }

    .about-container h1 {
      font-size: 3rem;
      margin-bottom: 20px;
      font-weight: bold;
      background: linear-gradient(90deg, #34e89e, #0f3443);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      animation: gradientMove 3s infinite alternate;
    }

    @keyframes gradientMove {
      0% {
        background-position: 0% 50%;
      }
      100% {
        background-position: 100% 50%;
      }
    }

    .highlight {
      color: #31b193;
      font-weight: bold;
    }

    .about-container .icon {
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

    .about-container p {
      font-size: 1.25rem;
      font-family: 'Poppins';
      line-height: 1.8;
      color: #bbbbbb;
      margin-top: 25px;
      text-align: center;
    }

    @keyframes fadeIn {
      from {
        opacity: 0;
        transform: translateY(30px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    @keyframes slideIn {
      from {
        opacity: 0;
        transform: translateX(30px);
      }
      to {
        opacity: 1;
        transform: translateX(0);
      }
    }
  </style>
</head>

<body>
	<jsp:include page="header.jsp" />

  <div class="content-wrapper">
    <!-- "iBank" logo/icon positioned at the top right corner -->
     <div class="about-container">
	
	 <div class="icon">iBank</div>
	 
    <h1 id="heading">Who We Are</h1>
    <p>
      At <span class="highlight">iBank</span>, we believe banking should be simple, secure, and fast. 
      Our platform offers modern financial solutions for the modern world. 
      Whether you're saving for your dreams, making investments, or managing your daily expenses, 
      <span class="highlight">iBank</span> is your trusted digital partner. <br><br>

      We offer a wide range of services, including digital payments, wealth management, 
      24/7 customer support, and secure online transactions. Our goal is to make your banking experience 
      as smooth and user-friendly as possible, with advanced security protocols to ensure your safety.
    </p>
  </div>
  </div>
	<jsp:include page="footer.jsp" />
  <script>
    // Typing animation for the heading
    const heading = document.getElementById('heading');
    const text = "Who We Are";
    let index = 0;
    heading.innerHTML = "";
    
    function typeEffect() {
      if (index < text.length) {
        heading.innerHTML += text.charAt(index);
        index++;
        setTimeout(typeEffect, 70); // Faster and smoother typing
      }
    }
    window.onload = typeEffect;
  </script>

</body>

</html>
