
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Transaction | Personal Finance Manager</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        :root {
            --bg-main: #f3f7fc;
            --bg-card: #ffffff;
            --bg-input: #f8fafc;
            --accent: #0d9488;
            --accent-dark: #0f766e;
            --text-primary: #17365d;
            --text-secondary: #64748b;
            --border: #dce7f2;
            --shadow: 0 12px 35px rgba(23, 54, 93, 0.08);
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: 'Segoe UI', system-ui, sans-serif;
            color: var(--text-primary);
            background:
                radial-gradient(ellipse at top left,
                    rgba(13, 148, 136, 0.07), transparent 42%),
                var(--bg-main);
        }

        .page-container {
            width: min(100% - 36px, 1180px);
            margin: 44px auto 60px;
        }

        .page-heading {
            margin-bottom: 28px;
        }

        .eyebrow {
            margin: 0 0 10px;
            color: var(--accent);
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .page-title {
            margin: 0;
            font-size: clamp(27px, 4vw, 36px);
            font-weight: 750;
            letter-spacing: -0.7px;
            color: var(--text-primary);
        }

        .page-title span {
            color: var(--accent);
        }

        .page-subtitle {
            margin: 10px 0 0;
            color: var(--text-secondary);
            font-size: 15px;
            line-height: 1.7;
        }

        .transaction-layout {
            display: grid;
            grid-template-columns: minmax(0, 1.15fr) minmax(260px, 0.85fr);
            gap: 24px;
            align-items: start;
        }

        .transaction-card,
        .info-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 22px;
            box-shadow: var(--shadow);
        }

        .transaction-card {
            padding: 30px;
        }

        .card-heading {
            display: flex;
            align-items: center;
            gap: 13px;
            margin-bottom: 27px;
        }

        .heading-icon {
            display: grid;
            place-items: center;
            flex-shrink: 0;
            width: 46px;
            height: 46px;
            color: var(--accent);
            background: #e6f7f5;
            border: 1px solid #c5ebe6;
            border-radius: 14px;
        }

        .card-heading h2 {
            margin: 0;
            font-size: 20px;
            color: var(--text-primary);
        }

        .card-heading p {
            margin: 5px 0 0;
            color: var(--text-secondary);
            font-size: 13px;
        }

        .success-msg {
            display: flex;
            align-items: center;
            gap: 11px;
            margin-bottom: 22px;
            padding: 15px 17px;
            color: #0f766e;
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            border-radius: 12px;
            font-size: 14px;
            overflow-wrap: anywhere;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .field-label {
            display: flex;
            align-items: center;
            gap: 9px;
            margin-bottom: 9px;
            color: #334155;
            font-size: 14px;
            font-weight: 650;
        }

        .field-label i {
            width: 16px;
            color: var(--accent);
            text-align: center;
        }

        .form-group input,
        .form-group select {
            display: block;
            width: 100%;
            min-height: 48px;
            padding: 12px 14px;
            color: var(--text-primary);
            background: var(--bg-input);
            border: 1px solid var(--border);
            border-radius: 11px;
            outline: none;
            font-family: inherit;
            font-size: 14px;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        .form-group input::placeholder {
            color: #94a3b8;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.12);
        }

        .form-group select {
            cursor: pointer;
        }

        .form-group select option {
            color: var(--text-primary);
            background: #ffffff;
        }

        input[type="date"]::-webkit-calendar-picker-indicator {
            cursor: pointer;
        }

        .form-hint {
            margin: 7px 0 0;
            color: var(--text-secondary);
            font-size: 12px;
        }

        .save-btn {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            width: 100%;
            min-height: 49px;
            margin-top: 8px;
            padding: 13px 18px;
            color: #ffffff;
            background: linear-gradient(135deg, var(--accent), var(--accent-dark));
            border: none;
            border-radius: 12px;
            font-family: inherit;
            font-size: 15px;
            font-weight: 750;
            cursor: pointer;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .save-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(13, 148, 136, 0.20);
        }

        .info-card {
            padding: 26px;
        }

        .info-icon {
            display: grid;
            place-items: center;
            width: 54px;
            height: 54px;
            margin-bottom: 19px;
            color: var(--accent);
            background: #e6f7f5;
            border-radius: 16px;
            font-size: 23px;
        }

        .info-card h2 {
            margin: 0 0 10px;
            font-size: 21px;
            color: var(--text-primary);
        }

        .info-card > p {
            margin: 0;
            color: var(--text-secondary);
            font-size: 14px;
            line-height: 1.8;
        }

        .tip-list {
            display: grid;
            gap: 17px;
            margin: 25px 0 0;
            padding: 0;
            list-style: none;
        }

        .tip-list li {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            color: #475569;
            font-size: 13px;
            line-height: 1.6;
        }

        .tip-list i {
            margin-top: 3px;
            color: var(--accent);
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 23px;
            color: var(--accent);
            font-size: 14px;
            font-weight: 650;
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .back-link:hover {
            color: var(--accent-dark);
        }

        @media (max-width: 800px) {
            .transaction-layout {
                grid-template-columns: 1fr;
            }

            .info-card {
                order: 2;
            }

            .page-container {
                margin-top: 28px;
            }
        }

        @media (max-width: 480px) {
            .page-container {
                width: calc(100% - 24px);
            }

            .transaction-card,
            .info-card {
                padding: 21px;
                border-radius: 17px;
            }

            .card-heading h2 {
                font-size: 18px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *,
            *::before,
            *::after {
                animation-duration: 0.01ms !important;
                transition-duration: 0.01ms !important;
            }
        }
    </style>
</head>

<body>

<jsp:include page="navbar.jsp" />

<%
    java.util.List<com.pfm.entity.Category> ctgs =
        (java.util.List<com.pfm.entity.Category>) request.getAttribute("categories");

    String msg = (String) request.getAttribute("msg");
%>

<main class="page-container">

    <header class="page-heading">
        <p class="eyebrow">Money management</p>
        <h1 class="page-title">Add <span>Transaction</span></h1>
        <p class="page-subtitle">
            Record your income or expenses to keep your financial activity organised.
        </p>
    </header>

    <div class="transaction-layout">

        <section class="transaction-card">

            <% if (msg != null && !msg.trim().isEmpty()) { %>
                <div class="success-msg" role="status">
                    <i class="fa-solid fa-circle-check"></i>
                    <span><%= msg %></span>
                </div>
            <% } %>

            <div class="card-heading">
                <div class="heading-icon">
                    <i class="fa-solid fa-wallet"></i>
                </div>
                <div>
                    <h2>Transaction Details</h2>
                    <p>Enter the details below</p>
                </div>
            </div>

            <form action="addtransaction" method="post">

                <div class="form-group">
                    <label class="field-label" for="amount">
                        <i class="fa-solid fa-indian-rupee-sign"></i>
                        Amount
                    </label>
                    <input
                        type="number"
                        id="amount"
                        name="amount"
                        placeholder="Enter transaction amount"
                        min="0.01"
                        step="0.01"
                        required>
                </div>

                <div class="form-group">
                    <label class="field-label" for="description">
                        <i class="fa-solid fa-file-lines"></i>
                        Description
                    </label>
                    <input
                        type="text"
                        id="description"
                        name="description"
                        placeholder="e.g. Grocery shopping">
                    <p class="form-hint">Add a short note to identify this transaction.</p>
                </div>

                <div class="form-group">
                    <label class="field-label" for="date">
                        <i class="fa-solid fa-calendar-days"></i>
                        Transaction Date
                    </label>
                    <input
                        type="date"
                        id="date"
                        name="date"
                        required>
                </div>

                <div class="form-group">
                    <label class="field-label" for="catId">
                        <i class="fa-solid fa-tags"></i>
                        Category
                    </label>
                    <select id="catId" name="catId" required>
                        <option value="">Select a category</option>
                        <% if (ctgs != null && !ctgs.isEmpty()) {
                            for (com.pfm.entity.Category c : ctgs) { %>
                                <option value="<%= c.getId() %>">
                                    <%= c.getName() %>
                                </option>
                            <% }
                        } else { %>
                            <option value="" disabled>No categories available</option>
                        <% } %>
                    </select>
                </div>

                <button type="submit" class="save-btn">
                    <i class="fa-solid fa-floppy-disk"></i>
                    Save Transaction
                </button>

            </form>

            <a href="transactions" class="back-link">
                <i class="fa-solid fa-arrow-left"></i>
                Back to Transactions
            </a>

        </section>

        <aside class="info-card">

            <div class="info-icon">
                <i class="fa-solid fa-chart-line"></i>
            </div>

            <h2>Build better money habits</h2>

            <p>
                Keeping your transactions updated helps you understand where
                your money goes and plan your spending more effectively.
            </p>

            <ul class="tip-list">
                <li>
                    <i class="fa-solid fa-circle-check"></i>
                    <span>Record transactions regularly for a clearer financial picture.</span>
                </li>

                <li>
                    <i class="fa-solid fa-circle-check"></i>
                    <span>Choose the appropriate category for easier tracking.</span>
                </li>

                <li>
                    <i class="fa-solid fa-circle-check"></i>
                    <span>Use meaningful descriptions so you can recognise transactions later.</span>
                </li>
            </ul>

        </aside>

    </div>

</main>

<script>
    // Default the date field to today.
    document.addEventListener("DOMContentLoaded", function () {
        const dateInput = document.getElementById("date");

        if (dateInput && !dateInput.value) {
            const today = new Date();

            const localDate = new Date(
                today.getTime() - today.getTimezoneOffset() * 60000
            ).toISOString().slice(0, 10);

            dateInput.value = localDate;
        }
    });
</script>

</body>
</html>
