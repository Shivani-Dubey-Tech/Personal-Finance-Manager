
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Reset Password | Personal Finance Manager</title>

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

.reset-container {
    width: 100%;
    max-width: 430px;
    padding: 36px;
    border: 1px solid var(--border);
    border-radius: 22px;
    background: var(--card);
    box-shadow: 0 20px 45px rgba(23, 54, 93, 0.10);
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
    border: 1px solid #bce9e3;
    border-radius: 20px;
    background: #e6f7f4;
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
    color: var(--muted);
    font-size: 13px;
    line-height: 1.7;
}

.form-group {
    margin-bottom: 19px;
}

.form-group label {
    display: block;
    margin-bottom: 9px;
    color: #334e6f;
    font-size: 13px;
    font-weight: 650;
}

.password-wrapper {
    position: relative;
}

.form-group input {
    width: 100%;
    height: 48px;
    padding: 0 14px;
    border: 1px solid var(--border);
    border-radius: 11px;
    outline: none;
    background: #f8fafc;
    color: var(--text);
    font-size: 14px;
    transition: border-color 0.2s, box-shadow 0.2s;
}

.form-group input::placeholder {
    color: #94a3b8;
}

.form-group input:focus {
    border-color: var(--teal);
    background: #ffffff;
    box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.10);
}

.password-wrapper input {
    padding-right: 75px;
}

.toggle-password {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    padding: 5px;
    border: none;
    background: transparent;
    color: var(--teal);
    font-size: 12px;
    font-weight: 650;
    cursor: pointer;
}

.toggle-password:hover {
    color: var(--teal-dark);
}

.update-btn {
    width: 100%;
    min-height: 48px;
    margin-top: 5px;
    padding: 12px 16px;
    border: none;
    border-radius: 12px;
    background: linear-gradient(135deg, #14b8a6, #0d9488);
    color: #ffffff;
    font-size: 15px;
    font-weight: 750;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
}

.update-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 22px rgba(13, 148, 136, 0.20);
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
    color: #be123c;
    background: #fff1f2;
    border: 1px solid #fecdd3;
}

.success-message {
    color: #0f766e;
    background: #ecfdf5;
    border: 1px solid #a7f3d0;
}

.back-login {
    display: block;
    margin-top: 24px;
    padding-top: 18px;
    border-top: 1px solid var(--border);
    text-align: center;
    color: var(--teal);
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
}

.back-login:hover {
    color: var(--teal-dark);
    text-decoration: underline;
}

@media (max-width: 480px) {
    .reset-container {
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

<div class="reset-container">

    <div class="brand">
        <div class="brand-icon">&#128274;</div>
        <h1>Reset <span>Password</span></h1>
        <p>Create a new password for your account.</p>
    </div>

    <form action="reset-password" method="post" id="resetForm">

        <!-- Preserve email from the previous step -->
        <input type="hidden" name="email" value="${email}">

        <div class="form-group">
            <label for="newPassword">New Password</label>
            <div class="password-wrapper">
                <input type="password"
                       id="newPassword"
                       name="newPassword"
                       placeholder="Enter new password"
                       autocomplete="new-password"
                       required>
                <button type="button" class="toggle-password"
                        data-target="newPassword">Show</button>
            </div>
        </div>

        <div class="form-group">
            <label for="confirmPassword">Confirm New Password</label>
            <div class="password-wrapper">
                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       placeholder="Confirm new password"
                       autocomplete="new-password"
                       required>
                <button type="button" class="toggle-password"
                        data-target="confirmPassword">Show</button>
            </div>
        </div>

        <button type="submit" class="update-btn">
            &#10003; &nbsp; Update Password
        </button>

        <div class="message error-message">${error}</div>
        <div class="message success-message">${success}</div>

    </form>

    <a href="login" class="back-login">&#8592; Back to Login</a>

</div>

<script>
document.querySelectorAll('.toggle-password').forEach(function(button) {
    button.addEventListener('click', function() {
        var input = document.getElementById(button.dataset.target);

        if (input.type === 'password') {
            input.type = 'text';
            button.textContent = 'Hide';
        } else {
            input.type = 'password';
            button.textContent = 'Show';
        }
    });
});

document.getElementById('resetForm').addEventListener('submit', function(event) {
    var password = document.getElementById('newPassword').value;
    var confirmPassword = document.getElementById('confirmPassword').value;

    if (password !== confirmPassword) {
        event.preventDefault();
        alert('New password and confirm password do not match.');
    }
});
</script>

</body>
</html>
