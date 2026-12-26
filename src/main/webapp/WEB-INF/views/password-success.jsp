
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Password Updated Successfully | PFM</title>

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
        }

        body {
            margin: 0;
            min-height: 100vh;
            padding: 24px 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            background:
                radial-gradient(circle at top, #dceef5 0%, transparent 45%),
                var(--background);
            font-family: "Segoe UI", Arial, sans-serif;
            color: var(--text);
        }

        .success-card {
            width: 100%;
            max-width: 490px;
            overflow: hidden;
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 20px;
            box-shadow: 0 20px 45px rgba(23, 54, 93, 0.10);
        }

        .card-header {
            padding: 30px 22px 25px;
            text-align: center;
            background: linear-gradient(135deg, #e6f7f4, #f0f9ff);
            border-bottom: 1px solid var(--border);
        }

        .success-icon {
            width: 76px;
            height: 76px;
            margin: 0 auto 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            background: #e6f7f4;
            border: 1px solid #a7e8df;
            color: var(--teal);
            font-size: 38px;
            font-weight: 700;
        }

        .card-header h1 {
            margin: 0;
            font-size: 25px;
            line-height: 1.4;
            color: var(--text);
        }

        .card-header p {
            margin: 9px 0 0;
            color: var(--muted);
            font-size: 14px;
        }

        .card-body {
            padding: 28px;
        }

        .card-body p {
            margin: 0 0 17px;
            font-size: 15px;
            line-height: 1.75;
            color: #475569;
        }

        .highlight {
            color: var(--teal-dark);
            font-weight: 700;
        }

        .security-box {
            margin: 22px 0;
            padding: 16px;
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            border-left: 4px solid var(--teal);
            border-radius: 10px;
        }

        .security-box h2 {
            margin: 0 0 7px;
            color: var(--teal-dark);
            font-size: 15px;
        }

        .security-box p {
            margin: 0;
            color: #475569;
            font-size: 13px;
            line-height: 1.7;
        }

        .card-footer {
            padding: 18px 22px;
            text-align: center;
            background: #f8fafc;
            border-top: 1px solid var(--border);
        }

        .brand {
            margin-bottom: 7px;
            color: var(--teal-dark);
            font-size: 14px;
            font-weight: 700;
        }

        .copyright {
            color: var(--muted);
            font-size: 12px;
            line-height: 1.6;
        }

        @media (max-width: 480px) {
            body {
                padding: 14px;
            }

            .card-header {
                padding: 25px 16px;
            }

            .card-header h1 {
                font-size: 22px;
            }

            .card-body {
                padding: 22px 19px;
            }
        }
    </style>
</head>

<body>
    <main class="success-card">

        <header class="card-header">
            <div class="success-icon" aria-label="Success">&#10003;</div>
            <h1>Password Updated Successfully!</h1>
            <p>Your account security information has been updated.</p>
        </header>

        <section class="card-body">
            <p>Hello,</p>

            <p>
                This is to confirm that your Personal Finance Management
                account password was
                <span class="highlight">updated successfully.</span>
            </p>

            <p>
                You can now use your new password the next time you sign in.
                Keep your login credentials secure.
            </p>

            <div class="security-box">
                <h2>&#128274; Security Reminder</h2>
                <p>
                    If you made this change, no further action is required.
                    If you did not request this change, secure your account
                    immediately and contact your support team.
                    Never share your password or OTP with anyone.
                </p>
            </div>

            <p style="margin-bottom: 0;">
                Regards,<br>
                <span class="highlight">Personal Finance Management Team</span>
            </p>
        </section>

        <footer class="card-footer">
            <div class="brand">Personal Finance Management</div>
            <div class="copyright">
                &copy; 2026 Personal Finance Management<br>
                Manage your finances securely.
            </div>
        </footer>

    </main>
</body>
</html>
