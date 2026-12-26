
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.pfm.entity.Category" %>
<%@ page import="com.pfm.entity.Budget" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Budget | Personal Finance Manager</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        :root {
            --bg-main: #f3f7fc;
            --bg-card: #ffffff;
            --bg-card-hover: #f8fbff;
            --accent: #0d9488;
            --accent-dark: #0f766e;
            --text-primary: #17365d;
            --text-secondary: #64748b;
            --border: #dce7f2;
            --shadow: 0 12px 32px rgba(23, 54, 93, 0.08);
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', system-ui, sans-serif;
            background:
                radial-gradient(ellipse at top left, rgba(13, 148, 136, 0.07), transparent 42%),
                var(--bg-main);
            color: var(--text-primary);
            min-height: 100vh;
        }

        .page-container {
            width: min(1200px, calc(100% - 40px));
            margin: 38px auto 60px;
        }

        .page-heading {
            margin-bottom: 28px;
        }

        .page-heading h1 {
            margin: 0 0 10px;
            font-size: clamp(27px, 3vw, 36px);
            font-weight: 750;
            letter-spacing: -0.7px;
            color: var(--text-primary);
        }

        .page-heading h1 span {
            color: var(--accent);
        }

        .page-heading p {
            margin: 0;
            color: var(--text-secondary);
            font-size: 15px;
            line-height: 1.6;
        }

        .success-wrapper {
            margin-bottom: 22px;
        }

        .success-msg {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 16px 20px;
            border-radius: 12px;
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            color: #0f766e;
            font-weight: 600;
            overflow-wrap: anywhere;
        }

        .budget-layout {
            display: grid;
            grid-template-columns: minmax(300px, 420px) minmax(0, 1fr);
            align-items: start;
            gap: 24px;
        }

        .budget-card,
        .existing-budget {
            min-width: 0;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 20px;
            box-shadow: var(--shadow);
        }

        .budget-card {
            padding: 28px;
        }

        .card-heading {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 8px;
        }

        .heading-icon {
            width: 44px;
            height: 44px;
            display: grid;
            place-items: center;
            flex-shrink: 0;
            border-radius: 13px;
            color: var(--accent);
            background: #e6f7f5;
            border: 1px solid #c5ebe6;
        }

        .card-heading h2 {
            margin: 0;
            font-size: 21px;
            font-weight: 700;
            color: var(--text-primary);
        }

        .card-subtitle {
            color: var(--text-secondary);
            font-size: 13px;
            line-height: 1.6;
            margin: 0 0 26px;
        }

        .form-group {
            margin-bottom: 19px;
        }

        .field-label {
            display: flex;
            align-items: center;
            gap: 9px;
            margin-bottom: 9px;
            color: #334155;
            font-size: 13px;
            font-weight: 650;
        }

        .field-label i {
            width: 16px;
            color: var(--accent);
        }

        .form-group select,
        .form-group input {
            width: 100%;
            min-height: 46px;
            padding: 12px 14px;
            border-radius: 10px;
            border: 1px solid var(--border);
            background-color: #f8fafc;
            color: var(--text-primary);
            font: inherit;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        .form-group select {
            cursor: pointer;
        }

        .form-group select option {
            background: #ffffff;
            color: var(--text-primary);
        }

        .form-group input::placeholder {
            color: #94a3b8;
        }

        .form-group select:focus,
        .form-group input:focus {
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.12);
        }

        .save-btn {
            width: 100%;
            min-height: 48px;
            margin-top: 7px;
            padding: 13px 18px;
            border: none;
            border-radius: 11px;
            background: linear-gradient(135deg, var(--accent), var(--accent-dark));
            color: #ffffff;
            font-size: 14px;
            font-weight: 750;
            cursor: pointer;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .save-btn i {
            margin-right: 8px;
        }

        .save-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(13, 148, 136, 0.18);
        }

        .existing-budget {
            padding: 26px;
            overflow: hidden;
        }

        .table-title {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 0 0 22px;
            font-size: 22px;
            font-weight: 750;
            color: var(--text-primary);
        }

        .table-title i {
            color: var(--accent);
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
            border: 1px solid var(--border);
            border-radius: 12px;
        }

        .existing-budget table {
            width: 100%;
            min-width: 450px;
            border-collapse: collapse;
        }

        .existing-budget thead {
            background: #f1f5f9;
        }

        .existing-budget th {
            padding: 15px 14px;
            color: #475569;
            text-align: left;
            font-size: 11px;
            letter-spacing: 0.6px;
            text-transform: uppercase;
            white-space: nowrap;
        }

        .existing-budget td {
            padding: 15px 14px;
            color: #334155;
            font-size: 13px;
            border-top: 1px solid var(--border);
        }

        .existing-budget tbody tr {
            transition: background 0.2s ease;
        }

        .existing-budget tbody tr:hover {
            background: #f0faf8;
        }

        .amount-cell {
            color: var(--accent) !important;
            font-weight: 700;
            white-space: nowrap;
        }

        .no-budget {
            padding: 36px 18px !important;
            text-align: center;
            color: var(--text-secondary) !important;
            line-height: 1.8;
        }

        .no-budget i {
            display: block;
            margin-bottom: 12px;
            color: var(--accent);
            font-size: 28px;
        }

        @media (max-width: 900px) {
            .budget-layout {
                grid-template-columns: 1fr;
            }

            .budget-card {
                max-width: 600px;
                width: 100%;
            }
        }

        @media (max-width: 600px) {
            .page-container {
                width: calc(100% - 28px);
                margin-top: 24px;
            }

            .budget-card,
            .existing-budget {
                padding: 20px;
                border-radius: 16px;
            }

            .card-heading h2,
            .table-title {
                font-size: 19px;
            }
        }
    </style>
</head>

<body>

    <jsp:include page="navbar.jsp" />

    <main class="page-container">

        <div class="page-heading">
            <h1>Manage <span>Budgets</span></h1>
            <p>Set monthly spending limits and keep your finances on track.</p>
        </div>

        <%
            String successMsg = (String) request.getAttribute("successMsg");
            if (successMsg != null) {
        %>
            <div class="success-wrapper">
                <div class="success-msg">
                    <i class="fa-solid fa-circle-check"></i>
                    <span><%= successMsg %></span>
                </div>
            </div>
        <%
            }
        %>

        <div class="budget-layout">

            <!-- Add Budget Form -->
            <section class="budget-card">

                <div class="card-heading">
                    <div class="heading-icon">
                        <i class="fa-solid fa-wallet"></i>
                    </div>
                    <h2>Add Monthly Budget</h2>
                </div>

                <p class="card-subtitle">
                    Choose a month, category and amount for your spending plan.
                </p>

                <%
                    List<Category> ctgs =
                        (List<Category>) request.getAttribute("categories");
                %>

                <form action="budget" method="post">

                    <div class="form-group">
                        <label class="field-label" for="month">
                            <i class="fa-regular fa-calendar"></i> Month
                        </label>

                        <select id="month" name="month" required>
                            <option value="">Select month</option>
                            <option value="1">January</option>
                            <option value="2">February</option>
                            <option value="3">March</option>
                            <option value="4">April</option>
                            <option value="5">May</option>
                            <option value="6">June</option>
                            <option value="7">July</option>
                            <option value="8">August</option>
                            <option value="9">September</option>
                            <option value="10">October</option>
                            <option value="11">November</option>
                            <option value="12">December</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label class="field-label" for="year">
                            <i class="fa-regular fa-calendar-days"></i> Year
                        </label>

                        <select id="year" name="year" required>
                            <option value="">Select year</option>
                            <option value="2024">2024</option>
                            <option value="2025">2025</option>
                            <option value="2026">2026</option>
                            <option value="2027">2027</option>
                            <option value="2028">2028</option>
                            <option value="2029">2029</option>
                            <option value="2030">2030</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label class="field-label" for="catId">
                            <i class="fa-solid fa-tags"></i> Category
                        </label>

                        <select id="catId" name="catId" required>
                            <option value="">Select category</option>

                            <%
                                if (ctgs != null && !ctgs.isEmpty()) {
                                    for (Category cat : ctgs) {
                            %>
                                        <option value="<%= cat.getId() %>">
                                            <%= cat.getName() %>
                                        </option>
                            <%
                                    }
                                } else {
                            %>
                                    <option value="" disabled>No categories found</option>
                            <%
                                }
                            %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label class="field-label" for="amount">
                            <i class="fa-solid fa-indian-rupee-sign"></i> Budget Amount (₹)
                        </label>

                        <input
                            type="number"
                            id="amount"
                            name="amount"
                            placeholder="Enter budget amount"
                            min="0.01"
                            step="0.01"
                            required>
                    </div>

                    <button type="submit" class="save-btn">
                        <i class="fa-solid fa-floppy-disk"></i>
                        Save Budget
                    </button>

                </form>

            </section>

            <!-- Existing Budgets -->
            <section class="existing-budget">

                <h2 class="table-title">
                    <i class="fa-solid fa-chart-pie"></i>
                    Existing Budgets
                </h2>

                <div class="table-wrapper">
                    <table>

                        <thead>
                            <tr>
                                <th>Month</th>
                                <th>Year</th>
                                <th>Category</th>
                                <th>Amount</th>
                            </tr>
                        </thead>

                        <tbody>

                            <%
                                List<Budget> budgets =
                                    (List<Budget>) request.getAttribute("budgets");

                                String[] monthNames = {
                                    "", "January", "February", "March",
                                    "April", "May", "June", "July",
                                    "August", "September", "October",
                                    "November", "December"
                                };

                                if (budgets != null && !budgets.isEmpty()) {
                                    for (Budget b : budgets) {

                                        int monthNumber = b.getMonth();

                                        String monthName =
                                            (monthNumber >= 1 && monthNumber <= 12)
                                            ? monthNames[monthNumber]
                                            : String.valueOf(monthNumber);
                            %>

                                <tr>
                                    <td><%= monthName %></td>
                                    <td><%= b.getYear() %></td>

                                    <td>
                                        <%= b.getCategory() != null
                                            ? b.getCategory().getName()
                                            : "-" %>
                                    </td>

                                    <td class="amount-cell">
                                        ₹ <%= b.getAmount() %>
                                    </td>
                                </tr>

                            <%
                                    }
                                } else {
                            %>

                                <tr>
                                    <td colspan="4" class="no-budget">
                                        <i class="fa-regular fa-folder-open"></i>
                                        No budgets found yet.<br>
                                        Add your first monthly budget using the form.
                                    </td>
                                </tr>

                            <%
                                }
                            %>

                        </tbody>

                    </table>
                </div>

            </section>

        </div>

    </main>

</body>
</html>
