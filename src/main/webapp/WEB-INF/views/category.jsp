
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.pfm.entity.Category" %>
<%@ page import="com.pfm.entity.TxnType" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Categories | Personal Finance Manager</title>

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
:root {
    --bg-main: #eef5fb;
    --bg-card: #ffffff;
    --accent: #0d9488;
    --accent-dark: #0f766e;
    --text-primary: #17365d;
    --text-secondary: #64748b;
    --border: #dce7f2;
    --shadow: 0 10px 30px rgba(23, 54, 93, 0.07);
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
        radial-gradient(ellipse at top left, rgba(13,148,136,0.07), transparent 42%),
        var(--bg-main);
}

.page-container {
    width: min(1100px, calc(100% - 40px));
    margin: 38px auto 60px;
}

.page-heading {
    margin-bottom: 26px;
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
    line-height: 1.7;
}

.categories-card {
    overflow: hidden;
    padding: 26px;
    border: 1px solid var(--border);
    border-radius: 20px;
    background: var(--bg-card);
    box-shadow: var(--shadow);
}

.card-heading {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-bottom: 23px;
}

.heading-icon {
    display: grid;
    place-items: center;
    flex-shrink: 0;
    width: 46px;
    height: 46px;
    border: 1px solid rgba(13,148,136,0.18);
    border-radius: 14px;
    background: rgba(13,148,136,0.09);
    color: var(--accent);
    font-size: 18px;
}

.card-heading h2 {
    margin: 0;
    font-size: 21px;
    color: var(--text-primary);
}

.card-heading p {
    margin: 5px 0 0;
    color: var(--text-secondary);
    font-size: 13px;
}

.table-wrapper {
    width: 100%;
    overflow-x: auto;
    border: 1px solid var(--border);
    border-radius: 12px;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 400px;
}

thead {
    background: #f3f7fc;
}

thead th {
    padding: 16px 20px;
    color: #526782;
    text-align: left;
    font-size: 11px;
    font-weight: 750;
    letter-spacing: 0.7px;
    text-transform: uppercase;
}

tbody td {
    padding: 17px 20px;
    color: var(--text-primary);
    border-top: 1px solid var(--border);
    font-size: 14px;
}

tbody tr {
    transition: background 0.2s ease;
}

tbody tr:hover {
    background: #f0faf8;
}

.category-name {
    display: flex;
    align-items: center;
    gap: 12px;
    font-weight: 600;
}

.category-icon {
    display: grid;
    place-items: center;
    width: 34px;
    height: 34px;
    flex-shrink: 0;
    border-radius: 10px;
    background: rgba(13,148,136,0.09);
    color: var(--accent);
}

.badge {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 7px 12px;
    border: 1px solid transparent;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 750;
    letter-spacing: 0.3px;
    white-space: nowrap;
}

.badge-income {
    color: #0f766e;
    background: #e6f7f3;
    border-color: #bce9df;
}

.badge-expense {
    color: #dc5555;
    background: #fff0f0;
    border-color: #f5cccc;
}

.empty-state {
    padding: 45px 20px !important;
    color: var(--text-secondary);
    text-align: center;
    line-height: 1.7;
}

.empty-state i {
    display: block;
    margin-bottom: 12px;
    color: var(--accent);
    font-size: 30px;
}

@media (max-width: 600px) {
    .page-container {
        width: calc(100% - 24px);
        margin-top: 24px;
    }

    .categories-card {
        padding: 17px;
        border-radius: 16px;
    }

    .card-heading h2 {
        font-size: 19px;
    }

    thead th,
    tbody td {
        padding: 14px;
    }
}
</style>
</head>

<body>

<jsp:include page="navbar.jsp" />

<%
    List<Category> ctgs =
        (List<Category>) request.getAttribute("categories");
%>

<main class="page-container">

    <header class="page-heading">
        <h1>Manage <span>Categories</span></h1>
        <p>View and organise the categories used to track your finances.</p>
    </header>

    <section class="categories-card">

        <div class="card-heading">
            <div class="heading-icon">
                <i class="fa-solid fa-layer-group"></i>
            </div>
            <div>
                <h2>All Categories</h2>
                <p>Your available income and expense categories</p>
            </div>
        </div>

        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Category Name</th>
                        <th>Transaction Type</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    if (ctgs != null && !ctgs.isEmpty()) {
                        for (Category cat : ctgs) {
                            boolean isIncome = cat.getType() == TxnType.INCOME;
                %>
                    <tr>
                        <td>
                            <div class="category-name">
                                <span class="category-icon">
                                    <i class="fa-solid fa-tag"></i>
                                </span>
                                <span><%= cat.getName() %></span>
                            </div>
                        </td>

                        <td>
                            <span class="badge <%= isIncome ? "badge-income" : "badge-expense" %>">
                                <i class="fa-solid <%= isIncome ? "fa-arrow-trend-up" : "fa-arrow-trend-down" %>"></i>
                                <%= cat.getType() %>
                            </span>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="2" class="empty-state">
                            <i class="fa-regular fa-folder-open"></i>
                            No categories found.<br>
                            Categories will appear here when they are available.
                        </td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>

    </section>

</main>

</body>
</html>
