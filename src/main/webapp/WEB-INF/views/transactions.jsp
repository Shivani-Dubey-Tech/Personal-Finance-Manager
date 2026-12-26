
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Transactions | Personal Finance Manager</title>

<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
:root {
    --bg-main: #eef5fb;
    --bg-card: #ffffff;
    --bg-hover: #f0faf8;
    --accent: #0d9488;
    --accent-dark: #0f766e;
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
    font-family: 'Segoe UI', system-ui, sans-serif;
    background:
        radial-gradient(ellipse at top left, #dff5f1, transparent 42%),
        var(--bg-main);
    color: var(--text-primary);
}

.page-container {
    width: min(1400px, 100%);
    margin: 0 auto;
    padding: 32px 24px 48px;
}

.page-heading {
    margin: 8px 0 26px;
}

.page-heading h1 {
    margin: 0 0 8px;
    font-size: clamp(25px, 3vw, 34px);
    letter-spacing: -0.7px;
}

.page-heading h1 span {
    color: var(--accent);
}

.page-heading p {
    margin: 0;
    color: var(--text-secondary);
    font-size: 14px;
}

.content-grid {
    display: grid;
    grid-template-columns: 280px minmax(0, 1fr);
    gap: 24px;
    align-items: start;
}

.filters-card,
.table-card {
    min-width: 0;
    background: var(--bg-card);
    border: 1px solid var(--border);
    border-radius: 20px;
    box-shadow: var(--shadow);
}

.filters-card {
    padding: 24px 20px;
}

.filters-card h2 {
    margin: 0 0 24px;
    font-size: 22px;
    font-weight: 700;
}

.filter-group {
    margin-bottom: 20px;
}

.field-label {
    display: flex;
    align-items: center;
    gap: 9px;
    margin-bottom: 9px;
    color: var(--text-secondary);
    font-size: 13px;
    font-weight: 600;
}

.field-label i {
    color: var(--accent);
    width: 15px;
    text-align: center;
}

.filter-group input,
.filter-group select {
    display: block;
    width: 100%;
    min-height: 44px;
    padding: 10px 12px;
    border: 1px solid var(--border);
    border-radius: 10px;
    background: #f8fbff;
    color: var(--text-primary);
    font: inherit;
    font-size: 13px;
    color-scheme: light;
}

.filter-group input:focus,
.filter-group select:focus {
    outline: none;
    border-color: var(--accent);
    box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.12);
}

.type-buttons {
    display: flex;
    gap: 10px;
}

.type-btn {
    flex: 1;
    min-height: 42px;
    border: 1px solid var(--border);
    border-radius: 10px;
    background: #f8fbff;
    color: var(--text-secondary);
    font-size: 12px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.2s ease;
}

.type-btn:hover,
.type-btn.active {
    color: var(--accent);
    border-color: rgba(13, 148, 136, 0.45);
    background: #e6f7f4;
}

.apply-btn,
.clear-btn {
    width: 100%;
    min-height: 44px;
    border-radius: 10px;
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.2s ease;
}

.apply-btn {
    margin-top: 4px;
    border: none;
    background: linear-gradient(135deg, #14b8a6, #0d9488);
    color: #ffffff;
}

.apply-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(13, 148, 136, 0.18);
}

.clear-btn {
    margin-top: 10px;
    border: 1px solid var(--border);
    background: transparent;
    color: var(--text-secondary);
}

.clear-btn:hover {
    border-color: var(--accent);
    color: var(--accent);
}

.alert-success {
    display: flex;
    align-items: center;
    gap: 12px;
    max-width: 1200px;
    margin: 0 auto 22px;
    padding: 15px 20px;
    border: 1px solid #a7f3d0;
    border-left: 4px solid var(--accent);
    border-radius: 12px;
    background: #ecfdf5;
    color: #047857;
    font-size: 14px;
    font-weight: 600;
    transition: opacity 0.3s ease, transform 0.3s ease;
}

.alert-success i {
    color: var(--accent);
}

.table-card {
    padding: 24px;
    overflow: hidden;
}

.table-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    margin-bottom: 22px;
}

.table-heading h2 {
    margin: 0;
    font-size: 22px;
}

.table-heading i {
    color: var(--accent);
    margin-right: 8px;
}

.table-scroll {
    width: 100%;
    overflow-x: auto;
    border: 1px solid var(--border);
    border-radius: 12px;
}

table {
    width: 100%;
    min-width: 650px;
    border-collapse: collapse;
    font-size: 13px;
}

thead {
    background: #f1f6fb;
}

thead th {
    padding: 16px 13px;
    border-bottom: 1px solid var(--border);
    color: #52677f;
    font-size: 11px;
    font-weight: 700;
    text-align: left;
    text-transform: uppercase;
    letter-spacing: 0.6px;
    white-space: nowrap;
}

tbody td {
    padding: 15px 13px;
    border-bottom: 1px solid var(--border);
    color: var(--text-primary);
    vertical-align: middle;
}

tbody tr {
    transition: background 0.2s ease;
}

tbody tr:hover {
    background: var(--bg-hover);
}

tbody tr:last-child td {
    border-bottom: none;
}

.amount-cell {
    font-weight: 700;
    white-space: nowrap;
}

.type-badge {
    display: inline-block;
    padding: 5px 9px;
    border-radius: 20px;
    background: #f1f5f9;
    color: var(--text-secondary);
    font-size: 11px;
    font-weight: 700;
}

.type-badge.income {
    background: #dcfce7;
    color: #15803d;
}

.type-badge.expense {
    background: #ffe4e6;
    color: #e11d48;
}

.no-data {
    padding: 32px 12px !important;
    color: var(--text-secondary) !important;
    text-align: center;
}

.no-data i {
    display: block;
    margin-bottom: 10px;
    color: var(--accent);
    font-size: 24px;
}

.action-cell {
    display: flex;
    align-items: center;
    gap: 8px;
    white-space: nowrap;
}

.action-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 6px;
    padding: 7px 10px;
    border: 1px solid transparent;
    border-radius: 8px;
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
    transition: 0.2s ease;
}

.edit-btn {
    background: #e0f2fe;
    border-color: #bae6fd;
    color: #0369a1;
}

.edit-btn:hover {
    background: #bae6fd;
}

.delete-btn {
    background: #fff1f2;
    border-color: #fecdd3;
    color: #e11d48;
}

.delete-btn:hover {
    background: #ffe4e6;
}

.pagination {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    align-items: center;
    gap: 8px;
    margin-top: 22px;
    padding-top: 18px;
    border-top: 1px solid var(--border);
}

.pagination a {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 38px;
    min-height: 38px;
    padding: 0 12px;
    border: 1px solid var(--border);
    border-radius: 9px;
    background: #ffffff;
    color: var(--text-secondary);
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    transition: 0.2s ease;
}

.pagination a:hover {
    border-color: var(--accent);
    color: var(--accent);
}

.pagination a.active {
    border-color: transparent;
    background: var(--accent);
    color: #ffffff;
}

.pagination a.disabled {
    pointer-events: none;
    opacity: 0.4;
}

.modal-overlay {
    position: fixed;
    inset: 0;
    display: none;
    align-items: center;
    justify-content: center;
    padding: 20px;
    background: rgba(23, 54, 93, 0.35);
    backdrop-filter: blur(5px);
    z-index: 9999;
}

.modal-box {
    width: 100%;
    max-width: 400px;
    padding: 28px;
    border: 1px solid var(--border);
    border-radius: 20px;
    background: #ffffff;
    color: var(--text-primary);
    box-shadow: 0 25px 60px rgba(31, 65, 105, 0.18);
    animation: scaleIn 0.2s ease;
}

.modal-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 48px;
    height: 48px;
    margin-bottom: 18px;
    border-radius: 14px;
    background: #fff1f2;
    color: #e11d48;
    font-size: 20px;
}

.modal-box h3 {
    margin: 0 0 10px;
    font-size: 21px;
}

.modal-box p {
    margin: 0 0 24px;
    color: var(--text-secondary);
    font-size: 14px;
    line-height: 1.6;
}

.modal-actions {
    display: flex;
    gap: 12px;
}

.modal-btn {
    display: inline-flex;
    flex: 1;
    align-items: center;
    justify-content: center;
    min-height: 43px;
    border: none;
    border-radius: 10px;
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
    text-decoration: none;
}

.cancel-btn {
    background: #edf2f7;
    color: var(--text-primary);
}

.cancel-btn:hover {
    background: #dce7f2;
}

.confirm-btn {
    background: #e11d48;
    color: #ffffff;
}

.confirm-btn:hover {
    background: #be123c;
}

@keyframes scaleIn {
    from {
        transform: scale(0.96);
        opacity: 0;
    }
    to {
        transform: scale(1);
        opacity: 1;
    }
}

@media (max-width: 1000px) {
    .content-grid {
        grid-template-columns: 240px minmax(0, 1fr);
        gap: 16px;
    }

    .page-container {
        padding: 24px 16px 36px;
    }

    .table-card {
        padding: 18px;
    }
}

@media (max-width: 760px) {
    .content-grid {
        grid-template-columns: 1fr;
    }

    .filters-card {
        padding: 22px 18px;
    }

    .table-heading h2 {
        font-size: 19px;
    }

    .table-card {
        padding: 14px;
    }

    .alert-success {
        margin: 0 16px 20px;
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
    java.util.List<com.pfm.entity.Transaction> txns =
        (java.util.List<com.pfm.entity.Transaction>) request.getAttribute("txns");

    String successMessage =
        (String) request.getAttribute("successMessage");
%>

<% if (successMessage != null) { %>
    <div class="alert-success" id="successAlert">
        <i class="fa-solid fa-circle-check"></i>
        <span><%= successMessage %></span>
    </div>
<% } %>

<div class="page-container">

    <div class="page-heading">
        <h1>Manage <span>Transactions</span></h1>
        <p>Review your income and expenses, and filter your financial activity.</p>
    </div>

    <div class="content-grid">

        <!-- FILTER PANEL -->
        <form class="filters-card" action="transactions" method="post">

            <h2><i class="fa-solid fa-sliders"></i> Filters</h2>

            <div class="filter-group">

                <div class="field-label">
                    <i class="fa-solid fa-list"></i>
                    <span>Transaction Type</span>
                </div>

                <div class="type-buttons">

                    <button type="button"
                        class="type-btn ${selectedType == 'EXPENSE' ? 'active' : ''}"
                        data-type="EXPENSE">
                        Expense
                    </button>

                    <button type="button"
                        class="type-btn ${selectedType == 'INCOME' ? 'active' : ''}"
                        data-type="INCOME">
                        Income
                    </button>

                </div>

                <input type="hidden" name="type" id="typeInput"
                    value="${selectedType}">

            </div>

            <div class="filter-group">

                <label class="field-label" for="category">
                    <i class="fa-solid fa-tags"></i>
                    <span>Category</span>
                </label>

                <select name="category" id="category">

                    <option value="">All Categories</option>

                    <c:choose>
                        <c:when test="${not empty categories}">

                            <c:forEach var="cat" items="${categories}">
                                <option value="${cat.id}"
                                    ${filter.category != null && filter.category == cat.id ? 'selected' : ''}>
                                    <c:out value="${cat.name}"/>
                                </option>
                            </c:forEach>

                        </c:when>

                        <c:otherwise>
                            <option value="" disabled>No Categories Found</option>
                        </c:otherwise>
                    </c:choose>

                </select>
            </div>

            <div class="filter-group">

                <label class="field-label" for="fromDate">
                    <i class="fa-regular fa-calendar"></i>
                    <span>From Date</span>
                </label>

                <input type="date" name="fromDate" id="fromDate"
                    value="${filter.fromDate}">

            </div>

            <div class="filter-group">

                <label class="field-label" for="toDate">
                    <i class="fa-regular fa-calendar-check"></i>
                    <span>To Date</span>
                </label>

                <input type="date" name="toDate" id="toDate"
                    value="${filter.toDate}">

            </div>

            <button type="submit" class="apply-btn">
                <i class="fa-solid fa-filter"></i> Apply Filters
            </button>

            <button type="button" class="clear-btn"
                onclick="window.location.href='transactions'">
                <i class="fa-solid fa-rotate-left"></i> Clear Filters
            </button>

        </form>

        <!-- TRANSACTIONS TABLE -->
        <section class="table-card">

            <div class="table-heading">
                <h2><i class="fa-solid fa-receipt"></i> Monthly Transactions</h2>
            </div>

            <div class="table-scroll">

                <table>

                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Description</th>
                            <th>Category</th>
                            <th>Type</th>
                            <th>Amount</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        if (txns != null && !txns.isEmpty()) {
                            for (com.pfm.entity.Transaction txn : txns) {
                    %>

                        <tr>

                            <td><%= txn.getDate() %></td>

                            <td>
                                <%= txn.getDescription() != null
                                    ? txn.getDescription() : "-" %>
                            </td>

                            <td>
                                <%= txn.getCategory() != null
                                    ? txn.getCategory().getName() : "-" %>
                            </td>

                            <td>
                                <span class="type-badge <%= txn.getType() != null && txn.getType().toString().equals("INCOME") ? "income" : "expense" %>">
                                    <%= txn.getType() %>
                                </span>
                            </td>

                            <td class="amount-cell">
                                ₹ <%= txn.getAmount() %>
                            </td>

                            <td>
                                <div class="action-cell">

                                    <a class="action-btn edit-btn"
                                        href="/edit?tid=<%= txn.getId() %>">
                                        <i class="fa-solid fa-pen"></i> Edit
                                    </a>

                                    <button type="button"
                                        class="action-btn delete-btn"
                                        onclick="openDeleteModal(<%= txn.getId() %>)">
                                        <i class="fa-solid fa-trash"></i> Delete
                                    </button>

                                </div>
                            </td>

                        </tr>

                    <%
                            }
                        } else {
                    %>

                        <tr>
                            <td colspan="6" class="no-data">
                                <i class="fa-regular fa-folder-open"></i>
                                No transactions found. Add a transaction to see it here.
                            </td>
                        </tr>

                    <%
                        }
                    %>

                    </tbody>
                </table>

            </div>

            <!-- PAGINATION -->
            <c:if test="${totalPages > 1}">

                <div class="pagination">

                    <c:url var="previousUrl" value="transactions">
                        <c:param name="page" value="${currentPage - 1}"/>

                        <c:if test="${not empty filter.type}">
                            <c:param name="type" value="${filter.type}"/>
                        </c:if>

                        <c:if test="${not empty filter.category}">
                            <c:param name="category" value="${filter.category}"/>
                        </c:if>

                        <c:if test="${not empty filter.fromDate}">
                            <c:param name="fromDate" value="${filter.fromDate}"/>
                        </c:if>

                        <c:if test="${not empty filter.toDate}">
                            <c:param name="toDate" value="${filter.toDate}"/>
                        </c:if>
                    </c:url>

                    <c:url var="nextUrl" value="transactions">
                        <c:param name="page" value="${currentPage + 1}"/>

                        <c:if test="${not empty filter.type}">
                            <c:param name="type" value="${filter.type}"/>
                        </c:if>

                        <c:if test="${not empty filter.category}">
                            <c:param name="category" value="${filter.category}"/>
                        </c:if>

                        <c:if test="${not empty filter.fromDate}">
                            <c:param name="fromDate" value="${filter.fromDate}"/>
                        </c:if>

                        <c:if test="${not empty filter.toDate}">
                            <c:param name="toDate" value="${filter.toDate}"/>
                        </c:if>
                    </c:url>

                    <c:if test="${currentPage > 0}">
                        <a href="<c:out value='${previousUrl}'/>">
                            <i class="fa-solid fa-chevron-left"></i> Previous
                        </a>
                    </c:if>

                    <c:forEach begin="0" end="${totalPages - 1}" var="i">

                        <c:url var="pageUrl" value="transactions">
                            <c:param name="page" value="${i}"/>

                            <c:if test="${not empty filter.type}">
                                <c:param name="type" value="${filter.type}"/>
                            </c:if>

                            <c:if test="${not empty filter.category}">
                                <c:param name="category" value="${filter.category}"/>
                            </c:if>

                            <c:if test="${not empty filter.fromDate}">
                                <c:param name="fromDate" value="${filter.fromDate}"/>
                            </c:if>

                            <c:if test="${not empty filter.toDate}">
                                <c:param name="toDate" value="${filter.toDate}"/>
                            </c:if>
                        </c:url>

                        <a href="<c:out value='${pageUrl}'/>"
                            class="${i == currentPage ? 'active' : ''}">
                            ${i + 1}
                        </a>

                    </c:forEach>

                    <c:if test="${currentPage < totalPages - 1}">
                        <a href="<c:out value='${nextUrl}'/>">
                            Next <i class="fa-solid fa-chevron-right"></i>
                        </a>
                    </c:if>

                </div>

            </c:if>

        </section>

    </div>
</div>

<!-- DELETE CONFIRMATION MODAL -->
<div id="deleteModal" class="modal-overlay"
    role="dialog" aria-modal="true"
    aria-labelledby="deleteModalTitle">

    <div class="modal-box">

        <div class="modal-icon">
            <i class="fa-solid fa-trash"></i>
        </div>

        <h3 id="deleteModalTitle">Delete Transaction?</h3>

        <p>
            Are you sure you want to delete this transaction?
            This action cannot be undone.
        </p>

        <div class="modal-actions">

            <button type="button" class="modal-btn cancel-btn"
                onclick="closeDeleteModal()">
                Cancel
            </button>

            <a id="confirmDeleteBtn" class="modal-btn confirm-btn" href="#">
                Delete
            </a>

        </div>

    </div>
</div>

<script>
document.addEventListener("DOMContentLoaded", function () {

    // Transaction type filter buttons
    const typeButtons = document.querySelectorAll(".type-btn");
    const typeInput = document.getElementById("typeInput");

    typeButtons.forEach(function (button) {

        button.addEventListener("click", function () {

            const selected = this.dataset.type;
            const currentlySelected = typeInput.value;

            // Clicking the selected type again clears the type filter.
            typeInput.value = currentlySelected === selected ? "" : selected;

            typeButtons.forEach(function (item) {
                item.classList.toggle(
                    "active",
                    item.dataset.type === typeInput.value
                );
            });

        });

    });

    // Auto-hide success message
    const alertBox = document.getElementById("successAlert");

    if (alertBox) {

        setTimeout(function () {

            alertBox.style.opacity = "0";
            alertBox.style.transform = "translateY(-6px)";

            setTimeout(function () {
                alertBox.remove();
            }, 350);

        }, 3500);

    }

    // Close modal with Escape key
    document.addEventListener("keydown", function (event) {

        if (event.key === "Escape") {
            closeDeleteModal();
        }

    });

});

// Open delete confirmation
function openDeleteModal(tid) {

    const modal = document.getElementById("deleteModal");
    const confirmButton = document.getElementById("confirmDeleteBtn");

    confirmButton.href = "/delete?tid=" + encodeURIComponent(tid);
    modal.style.display = "flex";

}

// Close delete confirmation
function closeDeleteModal() {
    document.getElementById("deleteModal").style.display = "none";
}

// Close modal when clicking outside the dialog
document.getElementById("deleteModal").addEventListener("click", function (event) {

    if (event.target === this) {
        closeDeleteModal();
    }

});
</script>

</body>
</html>