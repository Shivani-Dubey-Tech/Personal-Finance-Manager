
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Account | Personal Finance Manager</title>

<style>
:root {
    --bg: #f3f7fc;
    --card: #ffffff;
    --accent: #0d9488;
    --accent-dark: #0f766e;
    --text: #172b4d;
    --muted: #64748b;
    --border: #dce5f0;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    min-height: 100vh;
    font-family: "Segoe UI", Arial, sans-serif;
    background:
        radial-gradient(ellipse at top left, #dff5f2, transparent 42%),
        radial-gradient(ellipse at bottom right, #dceafe, transparent 45%),
        var(--bg);
    color: var(--text);
}

.container {
    min-height: 100vh;
    display: grid;
    grid-template-columns: 1fr 1fr;
}

/* Registration Panel */
.left-panel {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 35px 24px;
}

.register-container {
    width: 100%;
    max-width: 450px;
    padding: clamp(24px, 4vw, 40px);
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 22px;
    box-shadow: 0 18px 50px rgba(30,64,100,.10);
    animation: slideUp .45s ease;
}

@keyframes slideUp {
    from { opacity: 0; transform: translateY(12px); }
    to { opacity: 1; transform: translateY(0); }
}

/* Brand */
.brand {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 24px;
}

.brand-icon {
    display: grid;
    place-items: center;
    width: 48px;
    height: 48px;
    flex-shrink: 0;
    border-radius: 15px;
    background: #e0f5f1;
    border: 1px solid #b9e5df;
    color: var(--accent-dark);
    font-size: 25px;
}

.brand small {
    display: block;
    color: var(--accent-dark);
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 1.4px;
    text-transform: uppercase;
    margin-bottom: 4px;
}

.brand strong {
    font-size: 15px;
    color: var(--text);
}

.register-container h2 {
    margin: 0 0 8px;
    font-size: 29px;
    letter-spacing: -.6px;
    color: var(--text);
}

.subtitle {
    margin: 0 0 25px;
    color: var(--muted);
    font-size: 14px;
    line-height: 1.65;
}

/* Form */
.form-group {
    margin-bottom: 17px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    color: #334155;
    font-size: 13px;
    font-weight: 700;
}

.form-group input {
    display: block;
    width: 100%;
    padding: 13px 14px;
    border: 1px solid var(--border);
    border-radius: 11px;
    outline: none;
    background: #f8fafc;
    color: var(--text);
    font-size: 14px;
    transition: border-color .2s, box-shadow .2s;
}

.form-group input::placeholder {
    color: #94a3b8;
}

.form-group input:focus {
    border-color: var(--accent);
    background: #ffffff;
    box-shadow: 0 0 0 3px rgba(13,148,136,.12);
}

/* Password Validation */
.error {
    display: none;
    margin-top: 8px;
    color: #dc2626;
    font-size: 12px;
}

/* Register Button */
.register-btn {
    width: 100%;
    padding: 14px;
    margin-top: 4px;
    border: none;
    border-radius: 11px;
    background: linear-gradient(135deg, #14b8a6, #0f9488);
    color: #ffffff;
    font-size: 15px;
    font-weight: 800;
    cursor: pointer;
    transition: transform .2s, box-shadow .2s;
}

.register-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 9px 24px rgba(13,148,136,.20);
}

/* Google Button */
.oauth-divider {
    display: flex;
    align-items: center;
    gap: 13px;
    margin: 22px 0;
    color: var(--muted);
    font-size: 12px;
}

.oauth-divider::before,
.oauth-divider::after {
    content: "";
    height: 1px;
    flex: 1;
    background: var(--border);
}

.oauth-btn {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    width: 100%;
    padding: 13px;
    border: 1px solid var(--border);
    border-radius: 11px;
    background: #ffffff;
    color: #172033;
    font-size: 14px;
    font-weight: 700;
    text-decoration: none;
    transition: background .2s, transform .2s;
}

.oauth-btn:hover {
    background: #f1f5f9;
    transform: translateY(-1px);
}

.oauth-btn img {
    width: 19px;
    height: 19px;
}

.login-link {
    display: block;
    margin-top: 22px;
    text-align: center;
    color: var(--accent-dark);
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
}

.login-link:hover {
    text-decoration: underline;
}

.terms-note {
    margin-top: 20px;
    text-align: center;
    color: #94a3b8;
    font-size: 11px;
    line-height: 1.6;
}

/* Right Panel */
.right-panel {
    position: relative;
    overflow: hidden;
    display: flex;
    align-items: center;
    padding: clamp(35px, 7vw, 90px);
    border-left: 1px solid var(--border);
    background: linear-gradient(145deg, #e8f5f7, #eff5ff);
}

.right-content {
    position: relative;
    z-index: 2;
    max-width: 530px;
}

.eyebrow {
    color: var(--accent-dark);
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
}

.right-content h1 {
    margin: 22px 0;
    font-size: clamp(36px, 4.2vw, 58px);
    line-height: 1.12;
    letter-spacing: -1.6px;
    color: #17345c;
}

.right-content h1 span {
    color: var(--accent);
}

.right-content p {
    max-width: 480px;
    color: var(--muted);
    font-size: 16px;
    line-height: 1.85;
}

/* Benefits */
.benefits {
    display: grid;
    gap: 17px;
    margin-top: 32px;
}

.benefit {
    display: flex;
    align-items: center;
    gap: 13px;
    color: #334155;
    font-size: 14px;
}

.benefit-icon {
    display: grid;
    place-items: center;
    width: 40px;
    height: 40px;
    flex-shrink: 0;
    border-radius: 12px;
    border: 1px solid #b9e5df;
    background: #dff5f0;
    color: var(--accent-dark);
    font-size: 18px;
}

.decor {
    position: absolute;
    width: 290px;
    height: 290px;
    right: -100px;
    bottom: -100px;
    border: 1px solid rgba(13,148,136,.18);
    border-radius: 50%;
    box-shadow: 0 0 0 35px rgba(13,148,136,.035),
                0 0 0 70px rgba(13,148,136,.025);
    pointer-events: none;
}

/* Responsive */
@media (max-width: 850px) {
    .container {
        grid-template-columns: 1fr;
    }

    .right-panel {
        grid-row: 1;
        padding: 35px 28px;
        border-left: none;
        border-bottom: 1px solid var(--border);
    }

    .right-content h1 {
        font-size: 36px;
    }

    .right-content p {
        font-size: 14px;
    }

    .benefits {
        gap: 12px;
        margin-top: 20px;
    }

    .benefit-icon {
        width: 34px;
        height: 34px;
    }

    .left-panel {
        padding: 25px 16px;
    }
}

@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        animation-duration: .01ms !important;
        transition-duration: .01ms !important;
    }
}
</style>
</head>

<body>
<div class="container">

    <section class="left-panel">
        <div class="register-container">

            <div class="brand">
                <div class="brand-icon">₹</div>
                <div>
                    <small>Personal Finance Manager</small>
                    <strong>Your money, better managed</strong>
                </div>
            </div>

            <h2>Create your account</h2>

            <p class="subtitle">
                Join us to organise your finances and make informed decisions.
            </p>

            <form action="register" method="post"
                  onsubmit="return validatePasswords()">

                <div class="form-group">
                    <label for="name">Full name</label>
                    <input type="text" id="name" name="name"
                           placeholder="Enter your full name"
                           autocomplete="name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email address</label>
                    <input type="email" id="email" name="email"
                           placeholder="you@example.com"
                           autocomplete="email" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password"
                           placeholder="Create a password"
                           autocomplete="new-password"
                           oninput="validatePasswordsIfNeeded()" required>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">Confirm password</label>
                    <input type="password" id="confirmPassword"
                           placeholder="Re-enter your password"
                           autocomplete="new-password"
                           oninput="validatePasswordsIfNeeded()" required>
                    <span id="errorMsg" class="error" role="alert"></span>
                </div>

                <button type="submit" class="register-btn">
                    Create account
                </button>

                <div class="oauth-divider">
                    <span>OR SIGN UP WITH</span>
                </div>

                <a href="${pageContext.request.contextPath}/oauth2/authorization/google"
                   class="oauth-btn">

                    <img src="https://developers.google.com/identity/images/g-logo.png"
                         alt="Google">

                    Sign up with Google
                </a>

                <a href="login" class="login-link">
                    Already have an account? Sign in
                </a>

                <div class="terms-note">
                    Your financial journey starts here.
                </div>

            </form>
        </div>
    </section>

    <section class="right-panel">
        <div class="decor"></div>

        <div class="right-content">
            <div class="eyebrow">Build better money habits</div>

            <h1>Take control of your <span>finances.</span></h1>

            <p>
                Create your account to track income and expenses,
                manage budgets, and build smarter financial habits
                with a clearer view of your money.
            </p>

            <div class="benefits">
                <div class="benefit">
                    <div class="benefit-icon">↗</div>
                    <span>Keep track of income and expenses</span>
                </div>

                <div class="benefit">
                    <div class="benefit-icon">◎</div>
                    <span>Plan budgets and organise categories</span>
                </div>

                <div class="benefit">
                    <div class="benefit-icon">✦</div>
                    <span>Discover useful financial insights</span>
                </div>
            </div>
        </div>
    </section>

</div>

<script>
function validatePasswords() {
    const password = document.getElementById("password").value;
    const confirmPassword = document.getElementById("confirmPassword").value;
    const confirmInput = document.getElementById("confirmPassword");
    const errorMsg = document.getElementById("errorMsg");

    if (password !== confirmPassword) {
        errorMsg.style.display = "block";
        errorMsg.textContent = "Passwords do not match!";
        confirmInput.setCustomValidity("Passwords do not match");
        return false;
    }

    errorMsg.style.display = "none";
    errorMsg.textContent = "";
    confirmInput.setCustomValidity("");
    return true;
}

function validatePasswordsIfNeeded() {
    const password = document.getElementById("password").value;
    const confirmPassword = document.getElementById("confirmPassword").value;
    const confirmInput = document.getElementById("confirmPassword");
    const errorMsg = document.getElementById("errorMsg");

    if (confirmPassword.length === 0) {
        errorMsg.style.display = "none";
        errorMsg.textContent = "";
        confirmInput.setCustomValidity("");
        return;
    }

    if (password !== confirmPassword) {
        errorMsg.style.display = "block";
        errorMsg.textContent = "Passwords do not match!";
        confirmInput.setCustomValidity("Passwords do not match");
    } else {
        errorMsg.style.display = "none";
        errorMsg.textContent = "";
        confirmInput.setCustomValidity("");
    }
}
</script>

</body>
</html>
