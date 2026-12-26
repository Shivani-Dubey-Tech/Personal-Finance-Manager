
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Verify OTP | Personal Finance Manager</title>

<style>
:root {
    --background: #eef5fb;
    --card: #ffffff;
    --teal: #0d9488;
    --teal-dark: #0f766e;
    --text: #17365d;
    --muted: #64748b;
    --border: #dce7f2;
}

* {
    box-sizing: border-box;
    font-family: 'Segoe UI', system-ui, sans-serif;
}

body {
    margin: 0;
    min-height: 100vh;
    padding: 20px;
    display: flex;
    justify-content: center;
    align-items: center;
    color: var(--text);
    background:
        radial-gradient(ellipse at top left, #dceef5 0%, transparent 48%),
        var(--background);
}

.otp-container {
    width: 100%;
    max-width: 430px;
    padding: 36px;
    border: 1px solid var(--border);
    border-radius: 22px;
    background: var(--card);
    box-shadow: 0 20px 45px rgba(23, 54, 93, 0.10);
    text-align: center;
    animation: slideUp 0.45s ease;
}

@keyframes slideUp {
    from {
        opacity: 0;
        transform: translateY(18px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.otp-icon {
    width: 68px;
    height: 68px;
    margin: 0 auto 18px;
    display: flex;
    justify-content: center;
    align-items: center;
    border-radius: 20px;
    border: 1px solid #bce9e3;
    background: #e6f7f4;
    color: var(--teal);
    font-size: 30px;
}

.otp-container h1 {
    margin: 0 0 10px;
    font-size: 25px;
    font-weight: 750;
    color: var(--text);
}

.otp-container h1 span {
    color: var(--teal);
}

.subtitle {
    margin: 0 0 24px;
    color: var(--muted);
    font-size: 13px;
    line-height: 1.7;
}

.alert {
    padding: 12px;
    border-radius: 10px;
    margin-bottom: 14px;
    font-size: 13px;
    line-height: 1.5;
    overflow-wrap: anywhere;
}

.alert-success {
    color: #0f766e;
    background: #ecfdf5;
    border: 1px solid #a7f3d0;
}

.alert-error {
    color: #be123c;
    background: #fff1f2;
    border: 1px solid #fecdd3;
}

.otp-field {
    width: 100%;
    height: 52px;
    margin: 12px 0;
    padding: 0 15px;
    border-radius: 11px;
    border: 1px solid var(--border);
    background: #f8fafc;
    color: var(--text);
    outline: none;
    font-size: 20px;
    letter-spacing: 5px;
    text-align: center;
}

.otp-field::placeholder {
    color: #94a3b8;
    font-size: 13px;
    letter-spacing: 1px;
}

.otp-field:focus {
    border-color: var(--teal);
    background: #ffffff;
    box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.10);
}

.otp-label {
    display: block;
    text-align: left;
    color: #334e6f;
    font-size: 13px;
    font-weight: 600;
    margin-top: 18px;
}

.action-btn {
    display: block;
    width: 100%;
    min-height: 47px;
    padding: 12px 16px;
    margin-top: 12px;
    border: none;
    border-radius: 11px;
    background: linear-gradient(135deg, #14b8a6, #0d9488);
    color: #ffffff;
    font-size: 14px;
    font-weight: 750;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
}

.action-btn:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(13, 148, 136, 0.20);
}

.action-btn:disabled {
    background: #cbd5e1;
    color: #64748b;
    cursor: not-allowed;
    box-shadow: none;
    transform: none;
}

#timer {
    margin: 18px 0 10px;
    padding: 11px;
    border-radius: 10px;
    background: #e6f7f4;
    color: var(--teal-dark);
    font-size: 13px;
    font-weight: 600;
}

#timer.expired {
    color: #be123c;
    background: #fff1f2;
}

.back-login {
    display: block;
    margin-top: 24px;
    padding-top: 18px;
    border-top: 1px solid var(--border);
    color: var(--teal);
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
}

.back-login:hover {
    color: var(--teal-dark);
    text-decoration: underline;
}

@media (max-width: 480px) {
    .otp-container {
        padding: 28px 21px;
        border-radius: 18px;
    }

    .otp-container h1 {
        font-size: 23px;
    }
}
</style>
</head>

<body>

<div class="otp-container">

    <div class="otp-icon">&#128274;</div>

    <h1>OTP <span>Verification</span></h1>
    <p class="subtitle">
        Verify your email using the one-time password to continue securely.
    </p>

    <c:if test="${not empty success}">
        <div class="alert alert-success" id="successMsg">
            <c:out value="${success}"/>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-error" id="errorMsg">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <!-- Step 1: Send OTP -->
    <c:if test="${otpRemainingSeconds == null}">
        <form id="sendForm"
              action="${pageContext.request.contextPath}/send-otp"
              method="post">

            <input type="hidden" name="email"
                   value="<c:out value='${email}'/>">

            <button type="submit" class="action-btn" id="sendBtn">
                Send OTP &#10148;
            </button>
        </form>
    </c:if>

    <!-- Step 2: Verify OTP -->
    <c:if test="${otpRemainingSeconds != null}">
        <div id="otpSection">

            <div id="timer">OTP expires in 02:00</div>

            <form id="verifyForm"
                  action="${pageContext.request.contextPath}/verify-otp"
                  method="post">

                <input type="hidden" name="email"
                       value="<c:out value='${email}'/>">

                <label for="otp" class="otp-label">
                    Enter your OTP
                </label>

                <input type="number"
                       id="otp"
                       name="otp"
                       class="otp-field"
                       placeholder="Enter verification code"
                       inputmode="numeric"
                       required>

                <button type="submit" class="action-btn" id="verifyBtn">
                    Verify OTP &#10003;
                </button>
            </form>

            <form id="resendForm"
                  action="${pageContext.request.contextPath}/send-otp"
                  method="post"
                  style="display:none;">

                <input type="hidden" name="email"
                       value="<c:out value='${email}'/>">

                <button type="submit" class="action-btn"
                        id="resendBtn" disabled>
                    Resend OTP
                </button>
            </form>

        </div>
    </c:if>

    <a href="${pageContext.request.contextPath}/login" class="back-login">
        &#8592; Back to Login
    </a>

</div>

<script>
(function() {
    var timerEl = document.getElementById('timer');
    var verifyBtn = document.getElementById('verifyBtn');
    var resendForm = document.getElementById('resendForm');
    var resendBtn = document.getElementById('resendBtn');

    if (!timerEl || !verifyBtn || !resendForm || !resendBtn) {
        return;
    }

    var timeLeft = parseInt(
        '<c:out value="${otpRemainingSeconds != null ? otpRemainingSeconds : 120}"/>',
        10
    );

    if (!Number.isFinite(timeLeft) || timeLeft < 0) {
        timeLeft = 120;
    }

    var intervalId = null;

    function updateTimer() {
        if (timeLeft <= 0) {
            timerEl.textContent = 'OTP expired!';
            timerEl.classList.add('expired');

            verifyBtn.disabled = true;
            resendForm.style.display = 'block';
            resendBtn.disabled = false;

            if (intervalId !== null) {
                clearInterval(intervalId);
            }
            return;
        }

        var minutes = Math.floor(timeLeft / 60);
        var seconds = timeLeft % 60;

        timerEl.textContent =
            'OTP expires in ' +
            String(minutes).padStart(2, '0') + ':' +
            String(seconds).padStart(2, '0');

        timeLeft--;
    }

    updateTimer();

    if (timeLeft > 0) {
        intervalId = setInterval(updateTimer, 1000);
    }
})();
</script>

</body>
</html>
