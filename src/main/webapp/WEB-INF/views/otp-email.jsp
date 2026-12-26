
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Password Reset OTP</title>
</head>

<body style="margin:0;padding:0;background-color:#eef5fb;font-family:'Segoe UI',Arial,sans-serif;color:#17365d;">

<table role="presentation" width="100%" cellpadding="0" cellspacing="0"
       style="width:100%;background-color:#eef5fb;padding:35px 12px;">
    <tr>
        <td align="center">

            <table role="presentation" width="520" cellpadding="0" cellspacing="0"
                   style="width:100%;max-width:520px;background-color:#ffffff;border:1px solid #dce7f2;border-radius:16px;overflow:hidden;">

                <!-- Header -->
                <tr>
                    <td align="center"
                        style="background-color:#f0f9ff;padding:25px 20px;border-bottom:1px solid #dce7f2;">

                        <div style="font-size:32px;line-height:1.5;">&#128274;</div>

                        <div style="font-size:22px;font-weight:700;color:#17365d;margin-top:5px;">
                            Password Reset
                        </div>

                        <div style="font-size:13px;color:#0d9488;margin-top:7px;">
                            Personal Finance Manager
                        </div>
                    </td>
                </tr>

                <!-- Email Content -->
                <tr>
                    <td style="padding:28px 26px;color:#475569;">

                        <p style="margin:0 0 15px;font-size:15px;color:#17365d;">
                            Dear User,
                        </p>

                        <p style="margin:0 0 20px;font-size:14px;line-height:1.8;color:#475569;">
                            We received a request to reset your account password.
                            Use the One-Time Password (OTP) below to continue.
                        </p>

                        <!-- OTP Box -->
                        <table role="presentation" width="100%" cellpadding="0" cellspacing="0"
                               style="width:100%;background-color:#f0fdfa;border:1px dashed #0d9488;border-radius:13px;">
                            <tr>
                                <td align="center" style="padding:22px 12px;">

                                    <div style="font-size:12px;letter-spacing:1.5px;color:#64748b;margin-bottom:12px;">
                                        YOUR VERIFICATION CODE
                                    </div>

                                    <div style="font-size:30px;font-weight:800;letter-spacing:6px;color:#0d9488;overflow-wrap:anywhere;">
                                        ${otp}
                                    </div>

                                    <div style="font-size:12px;color:#64748b;margin-top:12px;">
                                        Enter this code on the password reset page.
                                    </div>

                                </td>
                            </tr>
                        </table>

                        <p style="margin:22px 0;font-size:14px;line-height:1.8;color:#475569;">
                            This OTP is valid for a <strong style="color:#0d9488;">limited time</strong>.
                            For your security, never share this code with anyone.
                        </p>

                        <!-- Security Notice -->
                        <table role="presentation" width="100%" cellpadding="0" cellspacing="0"
                               style="width:100%;background-color:#fff1f2;border-left:4px solid #e11d48;border-radius:8px;">
                            <tr>
                                <td style="padding:14px 15px;font-size:13px;line-height:1.7;color:#9f1239;">
                                    <strong>Security notice</strong><br>
                                    If you did not request a password reset, you can ignore this email.
                                    Do not share your OTP with anyone.
                                </td>
                            </tr>
                        </table>

                        <p style="margin:25px 0 0;font-size:14px;line-height:1.8;color:#475569;">
                            Regards,<br>
                            <strong style="color:#0d9488;">Personal Finance Management Team</strong>
                        </p>

                    </td>
                </tr>

                <!-- Footer -->
                <tr>
                    <td align="center"
                        style="padding:17px 15px;background-color:#f8fafc;border-top:1px solid #dce7f2;">

                        <div style="font-size:12px;line-height:1.8;color:#64748b;">
                            &copy; 2026 Personal Finance Management
                        </div>

                        <div style="font-size:11px;color:#94a3b8;margin-top:4px;">
                            Automated security email. Please do not reply.
                        </div>

                    </td>
                </tr>

            </table>

        </td>
    </tr>
</table>

</body>
</html>
