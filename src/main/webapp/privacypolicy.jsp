<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Privacy Policy</title>
    <link rel="stylesheet" href="css/privacycss.css">
   
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
	<jsp:include page="header.jsp" />

    <div class="privacy-container">
        <h2>Privacy Policy</h2>
        <p class="intro">
            Your privacy is important to us. This Privacy Policy outlines how we collect, use, and protect your personal information when you use our Online Banking System.
        </p>

        <div class="policy-section">
            <h3><i class="fas fa-database"></i> Information We Collect</h3>
            <p>We collect information such as your name, NIC, email address, account details, and transaction history to provide you with secure and personalized banking services.</p>
        </div>

        <div class="policy-section">
            <h3><i class="fas fa-lock"></i> How We Use Your Information</h3>
            <p>We use your data to authenticate your access, process your transactions, and enhance the security and functionality of our platform.</p>
        </div>

        <div class="policy-section">
            <h3><i class="fas fa-shield-alt"></i> Data Protection</h3>
            <p>We implement industry-standard security measures including encryption, firewalls, and secure access controls to protect your data from unauthorized access.</p>
        </div>

        <div class="policy-section">
            <h3><i class="fas fa-user-secret"></i> Sharing Information</h3>
            <p>We do not sell or share your personal data with third parties without your consent, except when required by law or for fraud prevention purposes.</p>
        </div>

        <div class="policy-section">
            <h3><i class="fas fa-calendar-alt"></i> Data Retention</h3>
            <p>Your data is retained only as long as necessary for business or legal purposes, after which it is securely deleted or anonymized.</p>
        </div>

        <div class="policy-section">
            <h3><i class="fas fa-headset"></i> Contact Us</h3>
            <p>If you have any questions regarding our privacy practices, please reach out via our Contact Us page.</p>
        </div>
    </div>
</body>
 <jsp:include page="footer.jsp" />
</html>
