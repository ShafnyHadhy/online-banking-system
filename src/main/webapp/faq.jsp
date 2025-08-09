<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>FAQ - Online Banking System</title>
    <link rel="stylesheet" href="css/faqcss.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
	<jsp:include page="header.jsp" />
    <div class="faq-container">
        <h2>Frequently Asked Questions</h2>

        <div class="faq-item">
            <button class="question">
                <i class="fas fa-user-plus"></i> How can I create a new bank account?
            </button>
            <div class="answer">
                <p>You can create a new account by visiting the “Register” section on our website and filling in the required details. You will receive confirmation once approved.</p>
            </div>
        </div>

        <div class="faq-item">
            <button class="question">
                <i class="fas fa-unlock-alt"></i> How do I reset my password?
            </button>
            <div class="answer">
                <p>Click on “Forgot Password” at the login page. You’ll be asked to verify your email and NIC before receiving reset instructions.</p>
            </div>
        </div>

        <div class="faq-item">
            <button class="question">
                <i class="fas fa-shield-alt"></i> Are my transactions secure?
            </button>
            <div class="answer">
                <p>Yes. All transactions are secured using end-to-end encryption and multi-factor authentication.</p>
            </div>
        </div>

        <div class="faq-item">
            <button class="question">
                <i class="fas fa-calendar-check"></i> Can I schedule a future transaction?
            </button>
            <div class="answer">
                <p>Absolutely! Use the “Schedule Transaction” option in your dashboard to plan future payments and transfers.</p>
            </div>
        </div>

        <div class="faq-item">
            <button class="question">
                <i class="fas fa-headset"></i> How can I contact support?
            </button>
            <div class="answer">
                <p>You can reach our support team 24/7 via the Contact Us page or by calling our toll-free hotline: +94 112 345 678.</p>
            </div>
        </div>
    </div>
	<jsp:include page="footer.jsp" />
    <script>
        const questions = document.querySelectorAll(".question");
        questions.forEach(btn => {
            btn.addEventListener("click", () => {
                const answer = btn.nextElementSibling;
                answer.classList.toggle("show");
                btn.classList.toggle("active");
            });
        });
    </script>
</body>
</html>
