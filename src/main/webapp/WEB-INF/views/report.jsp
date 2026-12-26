
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Monthly Report | Personal Finance Manager</title>

<style>
:root {
    --bg-main: #eef5fb;
    --card: #ffffff;
    --card-light: #f3f7fc;
    --teal: #0d9488;
    --teal-dark: #0f766e;
    --text: #17365d;
    --muted: #64748b;
    --border: #dce7f2;
    --green: #15803d;
    --red: #dc5555;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    min-height: 100vh;
    font-family: 'Segoe UI', system-ui, sans-serif;
    background:
        radial-gradient(ellipse at top left, #e1f3f1 0%, transparent 48%),
        var(--bg-main);
    color: var(--text);
}

.page-container {
    max-width: 1350px;
    margin: 35px auto;
    padding: 0 24px 35px;
    display: grid;
    grid-template-columns: 285px minmax(0, 1fr);
    gap: 25px;
    align-items: start;
}

.filter-card,
.report-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 20px;
    box-shadow: 0 12px 32px rgba(23, 54, 93, 0.07);
}

.filter-card {
    padding: 25px 22px;
}

.filter-card h3 {
    text-align: center;
    margin: 0 0 25px;
    font-size: 23px;
    color: var(--teal);
}

.filter-group {
    margin-bottom: 19px;
}

.field-label {
    display: flex;
    align-items: center;
    gap: 9px;
    margin-bottom: 9px;
    color: var(--muted);
    font-size: 13px;
    font-weight: 600;
}

.field-icon {
    color: var(--teal);
    font-size: 15px;
}

.filter-group input {
    display: block;
    width: 100%;
    height: 44px;
    padding: 0 11px;
    border-radius: 10px;
    border: 1px solid var(--border);
    background: #f8fafc;
    color: var(--text);
    font: inherit;
    font-size: 13px;
    color-scheme: light;
}

.filter-group input:focus {
    outline: none;
    border-color: var(--teal);
    box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.12);
}

.type-buttons {
    display: grid;
    grid-template-columns: 1fr;
    gap: 9px;
}

.type-btn {
    min-height: 41px;
    border: 1px solid var(--border);
    border-radius: 10px;
    background: #f8fafc;
    color: var(--muted);
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 0.5px;
    cursor: pointer;
    transition: 0.2s ease;
}

.type-btn:hover {
    border-color: var(--teal);
    color: var(--teal);
}

.type-btn.active {
    background: #e6f7f3;
    color: var(--teal-dark);
    border-color: var(--teal);
}

.apply-btn,
.clear-btn,
.download-btn {
    width: 100%;
    min-height: 45px;
    border-radius: 11px;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
    transition: transform 0.2s ease, background 0.2s ease;
}

.apply-btn {
    margin-top: 8px;
    border: none;
    background: linear-gradient(135deg, #14b8a6, #0d9488);
    color: #ffffff;
}

.apply-btn:hover,
.download-btn:hover {
    transform: translateY(-2px);
}

.clear-btn {
    margin-top: 10px;
    border: 1px solid var(--border);
    background: #ffffff;
    color: var(--text);
}

.clear-btn:hover {
    border-color: var(--teal);
    color: var(--teal);
    background: #f0faf8;
}

.report-card {
    min-width: 0;
    padding: 26px;
}

.report-heading {
    text-align: center;
    margin-bottom: 25px;
}

.report-heading h2 {
    margin: 0 0 8px;
    font-size: 27px;
    color: var(--text);
}

.report-heading p {
    margin: 0;
    color: var(--muted);
    font-size: 13px;
}

.report-heading span {
    color: var(--teal);
}

.table-wrapper {
    width: 100%;
    overflow-x: auto;
    border: 1px solid var(--border);
    border-radius: 13px;
}

table {
    width: 100%;
    min-width: 590px;
    border-collapse: collapse;
    font-size: 13px;
}

thead {
    background: #f0f6fb;
}

thead th {
    padding: 16px 13px;
    text-align: center;
    color: var(--teal-dark);
    font-size: 12px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    white-space: nowrap;
}

tbody td {
    padding: 15px 13px;
    text-align: center;
    color: var(--text);
    border-top: 1px solid var(--border);
}

tbody tr:nth-child(even) {
    background: #f8fafc;
}

tbody tr:hover {
    background: #f0faf8;
}

.type-badge {
    display: inline-block;
    padding: 6px 11px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 700;
}

.income-badge {
    color: var(--green);
    background: #e9f8ed;
}

.expense-badge {
    color: var(--red);
    background: #fff0f0;
}

.amount {
    font-weight: 700;
    white-space: nowrap;
}

.empty-row {
    padding: 35px 15px;
    text-align: center;
    color: var(--muted);
}

.empty-icon {
    display: block;
    margin-bottom: 9px;
    font-size: 27px;
    color: var(--teal);
}

.report-divider {
    height: 1px;
    background: var(--border);
    margin: 24px 0;
}

.download-btn {
    border: none;
    background: linear-gradient(135deg, #14b8a6, #0d9488);
    color: #ffffff;
}

@media (max-width: 900px) {
    .page-container {
        grid-template-columns: 1fr;
        margin-top: 22px;
    }

    .filter-card {
        width: 100%;
    }

    .type-buttons {
        grid-template-columns: repeat(3, minmax(0, 1fr));
    }
}

@media (max-width: 600px) {
    .page-container {
        padding: 0 12px 25px;
        gap: 16px;
    }

    .filter-card,
    .report-card {
        padding: 19px 15px;
    }

    .report-heading h2 {
        font-size: 23px;
    }

    .type-buttons {
        grid-template-columns: 1fr;
    }
}
</style>
</head>

<body>

<jsp:include page="navbar.jsp" />

<div class="page-container">

    <!-- FILTERS -->
    <section class="filter-card">
        <h3>Report Filters</h3>

        <form action="${pageContext.request.contextPath}/report"
              method="post" id="filterForm">

            <div class="filter-group">
                <label class="field-label" for="fromDate">
                    <span class="field-icon">&#128197;</span>
                    From Date
                </label>
                <input type="date" id="fromDate" name="fromDate"
                       value="${fromDate}" required>
            </div>

            <div class="filter-group">
                <label class="field-label" for="toDate">
                    <span class="field-icon">&#128197;</span>
                    To Date
                </label>
                <input type="date" id="toDate" name="toDate"
                       value="${toDate}" required>
            </div>

            <div class="filter-group">
                <div class="field-label">
                    <span class="field-icon">&#127991;</span>
                    Transaction Type
                </div>

                <div class="type-buttons">
                    <button type="button" class="type-btn"
                            data-type="EXPENSE">EXPENSE</button>

                    <button type="button" class="type-btn"
                            data-type="INCOME">INCOME</button>

                    <button type="button" class="type-btn"
                            data-type="BOTH">BOTH</button>
                </div>

                <input type="hidden" name="type" id="typeInput"
                       value="${selectedType}">
            </div>

            <button type="submit" class="apply-btn">
                Apply Filters
            </button>

            <button type="button" class="clear-btn"
                    onclick="clearFilters()">
                Clear Filters
            </button>
        </form>
    </section>

    <!-- REPORT -->
    <section class="report-card">
        <div class="report-heading">
            <h2>Monthly Transactions</h2>
            <p>Your financial activity, <span>organized in one place</span></p>
        </div>

        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Description</th>
                        <th>Category</th>
                        <th>Type</th>
                        <th>Amount</th>
                    </tr>
                </thead>

                <tbody>
                    <c:choose>
                        <c:when test="${not empty transactions}">
                            <c:forEach var="txn" items="${transactions}">
                                <tr>
                                    <td><c:out value="${txn.date}"/></td>
                                    <td><c:out value="${txn.description}"/></td>
                                    <td><c:out value="${txn.category.name}"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${txn.type == 'INCOME'}">
                                                <span class="type-badge income-badge">
                                                    <c:out value="${txn.type}"/>
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="type-badge expense-badge">
                                                    <c:out value="${txn.type}"/>
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="amount">
                                        ₹ <c:out value="${txn.amount}"/>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>

                        <c:otherwise>
                            <tr>
                                <td colspan="5" class="empty-row">
                                    <span class="empty-icon">&#128200;</span>
                                    No transactions found for selected filters.
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <div class="report-divider"></div>

        <button class="download-btn" type="button" onclick="downloadPdf()">
            &#8681; &nbsp; Download PDF Report
        </button>
    </section>

</div>

<script>
const contextPath = "${pageContext.request.contextPath}";

let currentFilters = {
    fromDate: '${fromDate}',
    toDate: '${toDate}',
    type: '${selectedType}'
};

document.addEventListener('DOMContentLoaded', function() {
    const typeButtons = document.querySelectorAll('.type-btn');
    const typeInput = document.getElementById('typeInput');

    const currentType = typeInput.value || 'EXPENSE';
    const activeButton = document.querySelector(
        '.type-btn[data-type="' + currentType + '"]'
    );

    if (activeButton) {
        activeButton.classList.add('active');
    }

    typeButtons.forEach(function(button) {
        button.addEventListener('click', function() {
            typeButtons.forEach(function(item) {
                item.classList.remove('active');
            });

            button.classList.add('active');
            typeInput.value = button.getAttribute('data-type');
        });
    });
});

document.getElementById('filterForm').addEventListener('submit', function() {
    currentFilters.fromDate = document.getElementById('fromDate').value;
    currentFilters.toDate = document.getElementById('toDate').value;
    currentFilters.type = document.getElementById('typeInput').value;
});

function clearFilters() {
    const form = document.getElementById('filterForm');
    form.reset();

    document.getElementById('fromDate').value = '';
    document.getElementById('toDate').value = '';
    document.getElementById('typeInput').value = '';

    document.querySelectorAll('.type-btn').forEach(function(button) {
        button.classList.remove('active');
    });

    currentFilters.fromDate = '';
    currentFilters.toDate = '';
    currentFilters.type = '';
}

function downloadPdf() {
    const fromDate = currentFilters.fromDate;
    const toDate = currentFilters.toDate;
    const type = currentFilters.type;

    if (!fromDate || !toDate) {
        alert('Please select From Date and To Date, then apply filters first.');
        return;
    }

    const params = new URLSearchParams({
        fromDate: fromDate,
        toDate: toDate,
        type: type || ''
    });

    window.location.href = contextPath + '/report/pdf?' + params.toString();
}
</script>

</body>
</html>
