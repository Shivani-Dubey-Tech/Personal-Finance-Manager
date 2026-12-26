
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Finance Dashboard</title>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        :root {
            --bg-main: #eef5fb;
            --bg-card: #ffffff;
            --bg-card-hover: #f8fbff;
            --accent: #0d9488;
            --accent-light: #ccfbf1;
            --text-primary: #17365d;
            --text-secondary: #64748b;
            --border: #dce7f2;
            --shadow: 0 12px 32px rgba(31, 65, 105, 0.08);
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: "Segoe UI", system-ui, sans-serif;
            color: var(--text-primary);
            background:
                radial-gradient(ellipse at top left, #dff5f1 0%, transparent 42%),
                var(--bg-main);
        }

        .dashboard-container {
            width: min(1200px, calc(100% - 40px));
            margin: 32px auto;
            padding: clamp(20px, 4vw, 42px);
            background: rgba(255, 255, 255, 0.96);
            border: 1px solid var(--border);
            border-radius: 24px;
            box-shadow: var(--shadow);
            animation: fadeIn 0.5s ease both;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(12px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .dashboard-header {
            text-align: left;
            margin-bottom: 34px;
            padding-bottom: 24px;
            border-bottom: 1px solid var(--border);
        }

        .dashboard-header h1 {
            margin: 0;
            color: var(--text-primary);
            font-size: clamp(26px, 3vw, 36px);
            line-height: 1.3;
            font-weight: 750;
            letter-spacing: -0.7px;
        }

        .dashboard-header span {
            color: var(--accent);
        }

        .dashboard-header p {
            margin: 10px 0 0;
            color: var(--text-secondary);
            font-size: 15px;
        }

        .charts-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 24px;
            margin-top: 26px;
        }

        .chart-card {
            min-width: 0;
            height: 390px;
            padding: 24px;
            overflow: hidden;
            background: linear-gradient(145deg, #ffffff, #f8fbff);
            border: 1px solid var(--border);
            border-radius: 20px;
            box-shadow: 0 8px 24px rgba(31, 65, 105, 0.06);
            transition: transform 0.25s ease,
                        border-color 0.25s ease,
                        box-shadow 0.25s ease;
        }

        .chart-card:hover {
            transform: translateY(-4px);
            border-color: rgba(13, 148, 136, 0.4);
            box-shadow: 0 16px 32px rgba(31, 65, 105, 0.10);
        }

        .chart-card h3 {
            margin: 0 0 22px;
            color: var(--text-primary);
            font-size: 17px;
            font-weight: 650;
            letter-spacing: 0.1px;
            text-align: left;
            transition: color 0.2s ease;
        }

        .chart-card:hover h3 {
            color: var(--accent);
        }

        .chart-card canvas {
            display: block;
            width: 100% !important;
            max-height: 300px;
        }

        @media (max-width: 900px) {
            .charts-grid {
                grid-template-columns: 1fr;
            }

            .chart-card {
                height: 360px;
            }
        }

        @media (max-width: 600px) {
            .dashboard-container {
                width: calc(100% - 20px);
                margin: 16px auto;
                padding: 18px;
                border-radius: 18px;
            }

            .dashboard-header {
                margin-bottom: 22px;
                padding-bottom: 18px;
            }

            .chart-card {
                height: 330px;
                padding: 18px;
                border-radius: 16px;
            }

            .chart-card h3 {
                font-size: 16px;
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

    <main class="dashboard-container">

        <header class="dashboard-header">
            <h1>Welcome, <span>${sessionScope.userName}</span></h1>
            <p>Your financial health snapshot</p>
        </header>

        <section class="charts-grid">

            <div class="chart-card">
                <h3>Category-wise Expense</h3>
                <canvas id="categoryExpenseChart"></canvas>
            </div>

            <div class="chart-card">
                <h3>Income vs Expense</h3>
                <canvas id="incomeExpenseChart"></canvas>
            </div>

            <div class="chart-card">
                <h3>Expense Trend</h3>
                <canvas id="expenseTrendChart"></canvas>
            </div>

            <div class="chart-card">
                <h3>Budget vs Expense</h3>
                <canvas id="budgetExpenseChart"></canvas>
            </div>

        </section>
    </main>

    <jsp:include page="header.jsp" />

    <script>
        // Shared chart theme
        Chart.defaults.color = "#64748b";
        Chart.defaults.font.family = "'Segoe UI', system-ui, sans-serif";
        Chart.defaults.plugins.legend.labels.usePointStyle = true;
        Chart.defaults.plugins.legend.labels.padding = 18;

        const gridColor = "rgba(100, 116, 139, 0.13)";
        const teal = "#0d9488";
        const blue = "#3b82f6";
        const red = "#f4728b";

        // CHART 1: CATEGORY-WISE EXPENSE

        const categoryLabels = [];
        const categoryValues = [];

        <c:if test="${not empty categoryExpenseMap}">
            <c:forEach var="entry" items="${categoryExpenseMap}">
                categoryLabels.push("<c:out value='${entry.key}'/>");
                categoryValues.push(Number("<c:out value='${entry.value}'/>"));
            </c:forEach>
        </c:if>

        if (categoryLabels.length > 0) {
            new Chart(document.getElementById("categoryExpenseChart"), {
                type: "pie",
                data: {
                    labels: categoryLabels,
                    datasets: [{
                        data: categoryValues,
                        backgroundColor: [
                            "#14b8a6", "#60a5fa", "#fbbf24",
                            "#fb7185", "#a78bfa", "#22d3ee",
                            "#4ade80", "#f97316", "#e879f9",
                            "#a3e635", "#818cf8", "#fda4af"
                        ],
                        borderColor: "#ffffff",
                        borderWidth: 3,
                        hoverOffset: 8
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: "bottom"
                        }
                    }
                }
            });
        }

        // CHART 2: INCOME VS EXPENSE

        const totalIncome = Number("${totalIncome}");
        const totalExpense = Number("${totalExpense}");

        if (Number.isFinite(totalIncome) && Number.isFinite(totalExpense)) {
            new Chart(document.getElementById("incomeExpenseChart"), {
                type: "bar",
                data: {
                    labels: ["Income", "Expense"],
                    datasets: [{
                        data: [totalIncome, totalExpense],
                        backgroundColor: [teal, red],
                        borderRadius: 8,
                        maxBarThickness: 70
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true,
                            grid: { color: gridColor },
                            ticks: { precision: 0 }
                        },
                        x: {
                            grid: { display: false }
                        }
                    },
                    plugins: {
                        legend: { display: false }
                    }
                }
            });
        }

        // CHART 3: EXPENSE TREND

        const trendLabels = [];
        const trendValues = [];

        <c:if test="${not empty dateExpenseMap}">
            <c:forEach var="entry" items="${dateExpenseMap}">
                trendLabels.push("<c:out value='${entry.key}'/>");
                trendValues.push(Number("<c:out value='${entry.value}'/>"));
            </c:forEach>
        </c:if>

        if (trendLabels.length > 0) {
            new Chart(document.getElementById("expenseTrendChart"), {
                type: "line",
                data: {
                    labels: trendLabels,
                    datasets: [{
                        label: "Daily Expense",
                        data: trendValues,
                        borderColor: teal,
                        backgroundColor: "rgba(13, 148, 136, 0.12)",
                        fill: true,
                        tension: 0.35,
                        pointRadius: 3,
                        pointHoverRadius: 6,
                        pointBackgroundColor: teal
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true,
                            grid: { color: gridColor }
                        },
                        x: {
                            grid: { display: false }
                        }
                    },
                    plugins: {
                        legend: { display: false }
                    }
                }
            });
        }

        // CHART 4: BUDGET VS EXPENSE

        const budgetLabels = [];
        const budgetValues = [];
        const actualExpenseValues = [];

        <c:if test="${not empty budgetMap}">
            <c:forEach var="entry" items="${budgetMap}">
                budgetLabels.push("<c:out value='${entry.key}'/>");
                budgetValues.push(Number("<c:out value='${entry.value}'/>"));
                actualExpenseValues.push(
                    Number("${expenseMap[entry.key] != null ? expenseMap[entry.key] : 0}")
                );
            </c:forEach>
        </c:if>

        if (budgetLabels.length > 0) {
            new Chart(document.getElementById("budgetExpenseChart"), {
                type: "bar",
                data: {
                    labels: budgetLabels,
                    datasets: [
                        {
                            label: "Budget",
                            data: budgetValues,
                            backgroundColor: blue,
                            borderRadius: 7
                        },
                        {
                            label: "Actual Expense",
                            data: actualExpenseValues,
                            backgroundColor: red,
                            borderRadius: 7
                        }
                    ]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true,
                            grid: { color: gridColor }
                        },
                        x: {
                            grid: { display: false }
                        }
                    },
                    plugins: {
                        legend: {
                            position: "top"
                        }
                    }
                }
            });
        }
    </script>

</body>
</html>
