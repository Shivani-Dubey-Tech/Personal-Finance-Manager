
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login | Personal Finance Manager</title>

<style>
:root {
    --bg: #f3f7fc;
    --card: #ffffff;
    --accent: #0d9488;
    --accent-dark: #0f766e;
    --blue: #1e40af;
    --text: #172b4d;
    --muted: #64748b;
    --border: #dce5f0;
    --soft: #eaf3fb;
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

.page {
    min-height: 100vh;
    display: grid;
    grid-template-columns: 1fr 1fr;
}

/* Left Introduction Section */
.intro {
    position: relative;
    overflow: hidden;
    display: flex;
    flex-direction: column;
    justify-content: center;
    padding: clamp(30px, 7vw, 100px);
    background: linear-gradient(145deg, #e8f5f7, #eff5ff);
    border-right: 1px solid var(--border);
}

.brand {
    color: var(--accent-dark);
    font-size: 14px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 28px;
}

.intro h1 {
    max-width: 600px;
    margin: 0 0 22px;
    font-size: clamp(36px, 4.5vw, 60px);
    line-height: 1.12;
    letter-spacing: -1.8px;
    color: #17345c;
}

.intro h1 span {
    color: var(--accent);
}

.intro p {
    max-width: 480px;
    color: var(--muted);
    font-size: 17px;
    line-height: 1.8;
}

.features {
    display: grid;
    gap: 15px;
    margin-top: 32px;
}

.feature {
    display: flex;
    align-items: center;
    gap: 13px;
    color: #334155;
    font-size: 14px;
}

.feature-icon {
    display: grid;
    place-items: center;
    width: 40px;
    height: 40px;
    flex-shrink: 0;
    border: 1px solid #b9e5df;
    border-radius: 12px;
    background: #dff5f0;
    color: var(--accent-dark);
    font-size: 18px;
}

.decor {
    position: absolute;
    width: 260px;
    height: 260px;
    right: -110px;
    bottom: -100px;
    border: 1px solid rgba(13,148,136,.18);
    border-radius: 50%;
    box-shadow: 0 0 0 35px rgba(13,148,136,.035),
                0 0 0 70px rgba(13,148,136,.025);
    pointer-events: none;
}

/* Login Section */
.login-side {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 35px 22px;
}

.login-card {
    width: 100%;
    max-width: 430px;
    padding: clamp(24px, 4vw, 42px);
    border: 1px solid var(--border);
    border-radius: 22px;
    background: var(--card);
    box-shadow: 0 18px 50px rgba(30,64,100,.10);
    animation: fadeIn .45s ease;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(12px); }
    to { opacity: 1; transform: translateY(0); }
}

.card-icon {
    width: 52px;
    height: 52px;
    display: grid;
    place-items: center;
    margin-bottom: 22px;
    border-radius: 15px;
    background: #e0f5f1;
    border: 1px solid #b9e5df;
    color: var(--accent-dark);
    font-size: 25px;
}

.login-card h2 {
    margin: 0 0 9px;
    font-size: 29px;
    letter-spacing: -.6px;
    color: #172b4d;
}

.subtitle {
    margin: 0 0 28px;
    color: var(--muted);
    font-size: 14px;
    line-height: 1.6;
}

/* Messages */
.message {
    padding: 12px 14px;
    margin-bottom: 18px;
    border-radius: 10px;
    font-size: 13px;
    line-height: 1.5;
}

.message.error {
    color: #b91c1c;
    background: #fef2f2;
    border: 1px solid #fecaca;
}

.message.success {
    color: #166534;
    background: #f0fdf4;
    border: 1px solid #bbf7d0;
}

/* Form */
.form-group {
    margin-bottom: 19px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    color: #334155;
    font-size: 13px;
    font-weight: 700;
}

.form-group input {
    width: 100%;
    padding: 14px 15px;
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

/* Login Button */
.login-btn {
    width: 100%;
    padding: 14px;
    margin-top: 5px;
    border: 0;
    border-radius: 11px;
    background: linear-gradient(135deg, #14b8a6, #0f9488);
    color: #ffffff;
    font-size: 15px;
    font-weight: 800;
    cursor: pointer;
    transition: transform .2s, box-shadow .2s;
}

.login-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 9px 24px rgba(13,148,136,.20);
}

/* Google Login */
.oauth-divider {
    display: flex;
    align-items: center;
    gap: 14px;
    margin: 23px 0;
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
    width: 100%;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 11px;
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

/* Links */
.links {
    display: grid;
    gap: 15px;
    margin-top: 23px;
    text-align: center;
}

.auth-link {
    color: var(--accent-dark);
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
}

.auth-link:hover {
    text-decoration: underline;
}

.auth-link.muted {
    color: var(--muted);
}

.footer-note {
    margin-top: 26px;
    text-align: center;
    color: #94a3b8;
    font-size: 11px;
}

/* Responsive */
@media (max-width: 800px) {
    .page {
        grid-template-columns: 1fr;
    }

    .intro {
        padding: 38px 28px;
        border-right: 0;
        border-bottom: 1px solid var(--border);
    }

    .intro h1 {
        font-size: 36px;
    }

    .intro p {
        font-size: 15px;
    }

    .features {
        grid-template-columns: 1fr;
        margin-top: 20px;
    }

    .login-side {
        padding: 28px 18px;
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
<div class="page">

    <section class="intro">
        <div class="decor"></div>

        <div class="brand">Personal Finance Manager</div>

        <h1>Make your money work <span>for you.</span></h1>

        <p>
            Understand your spending, plan your budget, and build
            healthier financial habits — all in one place.
        </p>

        <div class="features">
            <div class="feature">
                <div class="feature-icon">↗</div>
                <span>Track income and expenses</span>
            </div>

            <div class="feature">
                <div class="feature-icon">◎</div>
                <span>Manage budgets and categories</span>
            </div>

            <div class="feature">
                <div class="feature-icon">✦</div>
                <span>Explore insights with your finance assistant</span>
            </div>
        </div>
    </section>

    <main class="login-side">
        <div class="login-card">

            <div class="card-icon">₹</div>

            <h2>Welcome back</h2>

            <p class="subtitle">
                Sign in to continue to your financial dashboard.
            </p>

            <c:if test="${not empty error}">
                <div class="message error" role="alert">${error}</div>
            </c:if>

            <c:if test="${not empty success}">
                <div class="message success" role="status">${success}</div>
            </c:if>

            <form action="login" method="post">

                <div class="form-group">
                    <label for="username">Email address</label>
                    <input
                        type="email"
                        id="username"
                        name="username"
                        placeholder="you@example.com"
                        autocomplete="username"
                        required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input
                        type="password"
                        id="password"
                        name="password"
                        placeholder="Enter your password"
                        autocomplete="current-password"
                        required>
                </div>

                <button type="submit" class="login-btn">
                    Sign in to your account
                </button>

            </form>

            <div class="oauth-divider">
                <span>OR CONTINUE WITH</span>
            </div>

            <a href="${pageContext.request.contextPath}/oauth2/authorization/google"
               class="oauth-btn">

                <img
                    src="https://developers.google.com/identity/images/g-logo.png"
                    alt="Google">

                Continue with Google
            </a>

            <div class="links">

                <a href="register" class="auth-link">
                    Don't have an account? Register now
                </a>

                <a href="forgot-password" class="auth-link muted">
                    Forgot password?
                </a>

            </div>

            <div class="footer-note">
                Your financial journey starts here.
            </div>

        </div>
    </main>

</div>
</body>
</html>
