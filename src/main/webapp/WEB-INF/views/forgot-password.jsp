
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password | Personal Finance Manager</title>

<style>
:root {
    --navy: #eef5fb;
    --navy-light: #f3f7fc;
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
        radial-gradient(ellipse at top left, #e1f3f1 0%, transparent 48%),
        var(--navy);
}

.forgot-container {
    width: 100%;
    max-width: 430px;
    padding: 38px;
    border: 1px solid var(--border);
    border-radius: 22px;
    background: var(--card);
    box-shadow: 0 18px 45px rgba(23, 54, 93, 0.09);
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

.brand {
    text-align: center;
    margin-bottom: 28px;
}

.brand-icon {
    width: 66px;
    height: 66px;
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 0 auto 17px;
    border: 1px solid #bce9df;
    border-radius: 20px;
    background: #e6f7f3;
    color: var(--teal);
    font-size: 30px;
}

.brand h1 {
    margin: 0 0 9px;
    font-size: 25px;
    font-weight: 750;
    color: var(--text);
}

.brand h1 span {
    color: var(--teal);
}

.brand p {
    margin: 0;
    font-size: 13px;
    line-height: 1.7;
    color: var(--muted);
}

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    display: block;
    margin-bottom: 9px;
    font-size: 13px;
    font-weight: 650;
    color: #526782;
}

.form-group input {
    width: 100%;
    height: 48px;
    padding: 0 14px;
    border: 1px solid var(--border);
    border-radius: 11px;
    outline: none;
    color: var(--text);
    background: #f8fafc;
    font-size: 14px;
    transition: border-color 0.2s, box-shadow 0.2s;
}

.form-group input::placeholder {
    color: #94a3b8;
}

.form-group input:focus {
    border-color: var(--teal);
    box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.11);
}

.submit-btn {
    width: 100%;
    min-height: 48px;
    margin-top: 5px;
    border: none;
    border-radius: 12px;
    background: linear-gradient(135deg, #14b8a6, #0d9488);
    color: #ffffff;
    font-size: 15px;
    font-weight: 750;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
}

.submit-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 22px rgba(13, 148, 136, 0.18);
}

.message {
    margin-top: 13px;
    padding: 10px 12px;
    border-radius: 9px;
    font-size: 13px;
    line-height: 1.5;
    overflow-wrap: anywhere;
}

.error-message {
    color: #dc5555;
    background: #fff0f0;
    border: 1px solid #f5cccc;
}

.success-message {
    color: #0f766e;
    background: #e6f7f3;
    border: 1px solid #bce9df;
}

.back-login {
    display: block;
    margin-top: 25px;
    padding-top: 20px;
    border-top: 1px solid var(--border);
    text-align: center;
    color: var(--teal);
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
    transition: color 0.2s;
}

.back-login:hover {
    color: var(--teal-dark);
    text-decoration: underline;
}

@media (max-width: 480px) {
    .forgot-container {
        padding: 28px 22px;
        border-radius: 18px;
    }

    .brand h1 {
        font-size: 23px;
    }
}
</style>
</head>

<body>

<div class="forgot-container">

    <div class="brand">
        <div class="brand-icon">&#128274;</div>
        <h1>Forgot <span>Password?</span></h1>
        <p>Enter your registered email address to receive a password reset OTP.</p>
    </div>

    <form action="send-otp" method="post">

        <div class="form-group">
            <label for="email">Registered Email Address</label>
            <input type="email"
                   id="email"
                   name="email"
                   placeholder="Enter your registered email"
                   autocomplete="email"
                   required>
        </div>

        <button type="submit" class="submit-btn">
            Send OTP &nbsp; &#10148;
        </button>

        <div class="message error-message">${error}</div>
        <div class="message success-message">${success}</div>

    </form>

    <a href="login" class="back-login">
        &#8592; Back to Login
    </a>

</div>

</body>
</html>
