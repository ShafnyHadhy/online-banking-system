<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Contact Us</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <style>
    :root {
      --midnight-green: #104F55;
      --myrtle-blue: #32746D;
      --cambridge-blue: #9EC5AB;
      --dark-green: #01200F;
      --light-grey: #f5f5f5;
      --white: #ffffff;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: "Poppins", sans-serif;
      background: linear-gradient(122deg, #32746e 10%,#01200F 100% );
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      color: var(--white);
    }

    .wrapper {
      display: flex;
      flex-wrap: wrap;
      gap: 2rem;
      justify-content: center;
      max-width: 1200px;
      width: 100%;
      margin-top: 50px;
      margin-left: 65px;
      margin-bottomt: 50px;
    }

    .container,
    .contact-form {
      backdrop-filter: blur(12px);
      background: rgba(99, 136, 111, 0.15);
      border: 1px solid rgba(255, 255, 255, 0.4);
      border-radius: 12px;
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
      padding: 2rem;
      flex: 1 1 400px;
      min-width: 320px;
    }

    .title {
      text-align: center;
      font-size: 2rem;
      margin-bottom: 1rem;
      color: var(--white);
    }

    .description {
      text-align: center;
      margin-bottom: 2rem;
      font-size: 1rem;
    }

    .option {
      list-style-type: none;
      padding: 0;
    }

    .option li {
      display: flex;
      align-items: center;
      gap: 12px;
      margin-bottom: 1.2rem;
      font-size: 1rem;
    }

    .option li i {
      font-size: 1.2rem;
      color: var(--cambridge-blue);
    }

    .option a {
      text-decoration: none;
      color: var(--white);
    }

    .image {
      margin-top: 1rem;
      border-radius: 8px;
      overflow: hidden;
    }

    .image img {
      width: 100%;
      height: auto;
      border-radius: 8px;
    }

    .form-title {
      text-align: center;
      font-size: 1.5rem;
      color: var(--white);
      margin-bottom: 1.5rem;
    }

    form {
      display: flex;
      flex-direction: column;
    }

    input,
    textarea {
      padding: 10px;
      margin-bottom: 1rem;
      border: 1px solid #ddd;
      border-radius: 5px;
      background-color: rgba(255, 255, 255, 0.85);
      font-family: inherit;
    }

    textarea {
      resize: vertical;
      min-height: 100px;
    }

    .submit-btn {
      background-color: var(--myrtle-blue);
      color: var(--white);
      padding: 10px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      transition: background 0.3s ease;
    }

    .submit-btn:hover {
      background-color: var(--midnight-green);
    }

    @media (max-width: 768px) {
      .wrapper {
        flex-direction: column;
      }
    }
  </style>
</head>
<body>
	<jsp:include page="header.jsp" />
	<div class="wrapper">
	  <!-- Contact Info -->
	  <div class="container">
	    <h1 class="title">Contact Information</h1>
	    <p class="description">
	      For questions or assistance with our online bill payment system, contact us anytime.
	      We're here to help with your payment needs!
	    </p>
	
	    <ul class="option">
	      <li><i class="fas fa-phone"></i><a href="tel:+122345678">Phone: +122345678</a></li>
	      <li><i class="fas fa-envelope"></i><a href="mailto:ibank@gmail.com">Email: ibank@gmail.com</a></li>
	      <li><i class="fas fa-map-marker-alt"></i><a href="https://www.google.com/maps?q=Colombo">Location: Colombo, Sri Lanka</a></li>
	    </ul>
	  </div>
	
	  <!-- Contact Form -->
	  <div class="contact-form">
	    <h2 class="form-title">Send Us a Message</h2>
	    <form action="ContactServlet" method="post">
	      <input type="text" name="name" placeholder="Your Name" required />
	      <input type="email" name="email" placeholder="Your Email" required />
	      <input type="text" name="subject" placeholder="Subject" />
	      <textarea name="message" placeholder="Your Message" required></textarea>
	      <button type="submit" class="submit-btn">Send Message</button>
	    </form>
	  </div>
	</div>
	
</body>
<jsp:include page="footer.jsp" />
</html>
