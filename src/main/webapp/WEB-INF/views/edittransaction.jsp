
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Transaction | Personal Finance Manager</title>

<style>
:root {
    --bg-main: #eef5fb;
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
    color: var(--text);
    background:
        radial-gradient(ellipse at top left, #e1f3f1 0%, transparent 48%),
        var(--bg-main);
}

.page-container {
    max-width: 1100px;
    margin: 35px auto;
    padding: 20px;
}

.page-heading {
    text-align: center;
    margin-bottom: 28px;
}

.page-title {
    font-size: 29px;
    font-weight: 750;
    color: var(--text);
    margin-bottom: 8px;
}

.page-title span {
    color: var(--teal);
}

.page-subtitle {
    color: var(--muted);
    font-size: 14px;
    margin: 0;
}

.transaction-card {
    max-width: 560px;
    margin: 0 auto;
    padding: 34px;
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 22px;
    box-shadow: 0 12px 32px rgba(23, 54, 93, 0.08);
}

.card-heading {
    display: flex;
    align-items: center;
    gap: 14px;
    padding-bottom: 22px;
    margin-bottom: 24px;
    border-bottom: 1px solid var(--border);
}

.card-icon {
    width: 48px;
    height: 48px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    font-size: 23px;
    color: var(--teal);
    background: #e6f7f3;
    border: 1px solid #bce9df;
    border-radius: 15px;
}

.card-heading h2 {
    margin: 0 0 5px;
    font-size: 18px;
    color: var(--text);
}

.card-heading p {
    margin: 0;
    font-size: 12px;
    color: var(--muted);
}

.message {
    padding: 11px 13px;
    margin-bottom: 20px;
    border: 1px solid #bce9df;
    border-radius: 10px;
    color: var(--teal-dark);
    background: #e6f7f3;
    font-size: 13px;
    overflow-wrap: anywhere;
}

.form-group {
    margin-bottom: 21px;
}

.field-label {
    display: flex;
    align-items: center;
    gap: 9px;
    margin-bottom: 9px;
    color: #526782;
    font-size: 13px;
    font-weight: 650;
}

.field-icon {
    color: var(--teal);
    font-size: 16px;
    width: 20px;
    text-align: center;
}

.form-group input,
.form-group select {
    width: 100%;
    height: 47px;
    padding: 0 14px;
    border: 1px solid var(--border);
    border-radius: 11px;
    outline: none;
    color: var(--text);
    background: #f8fafc;
    font-size: 14px;
    transition: border-color 0.2s, box-shadow 0.2s;
}

.form-group input::placeholder {
    color: #94a3b8;
}

.form-group input:focus,
.form-group select:focus {
    border-color: var(--teal);
    box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.11);
}

.form-group input[type="date"] {
    color-scheme: light;
}

.form-group select {
    cursor: pointer;
    color-scheme: light;
}

.form-group select option {
    background: #ffffff;
    color: var(--text);
}

.form-note {
    margin-top: 7px;
    font-size: 11px;
    color: var(--muted);
}

.save-btn {
    width: 100%;
    min-height: 48px;
    margin-top: 5px;
    padding: 12px 18px;
    border: none;
    border-radius: 12px;
    background: linear-gradient(135deg, #14b8a6, #0d9488);
    color: #ffffff;
    font-size: 14px;
    font-weight: 750;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
}

.save-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 9px 22px rgba(13, 148, 136, 0.2);
}

@media (max-width: 600px) {
    .page-container {
        margin: 12px auto;
        padding: 14px;
    }

    .page-title {
        font-size: 25px;
    }

    .transaction-card {
        padding: 23px 18px;
        border-radius: 17px;
    }

    .card-heading {
        gap: 11px;
    }
}
</style>
</head>

<body>

<jsp:include page="navbar.jsp" />

<%
java.util.List<com.pfm.entity.Category> ctgs =
    (java.util.List<com.pfm.entity.Category>) request.getAttribute("categories");

com.pfm.dto.TransactionDTO txn =
    (com.pfm.dto.TransactionDTO) request.getAttribute("dto");
%>

<div class="page-container">

    <div class="page-heading">
        <div class="page-title">Edit <span>Transaction</span></div>
        <p class="page-subtitle">Update your financial transaction details</p>
    </div>

    <div class="transaction-card">

        <div class="card-heading">
            <div class="card-icon">&#9998;</div>
            <div>
                <h2>Transaction Details</h2>
                <p>Make changes to the selected transaction</p>
            </div>
        </div>

        <p class="message">${msg}</p>

        <form action="edittransaction?id=<%=txn.getId()%>" method="post">

            <input type="hidden" name="id" value="<%=txn.getId()%>">

            <div class="form-group">
                <label class="field-label" for="amount">
                    <span class="field-icon">&#8377;</span>
                    Amount
                </label>
                <input type="number" id="amount" name="amount"
                       placeholder="Enter amount"
                       value="<%=txn.getAmount()%>"
                       min="0.01" step="0.01" required>
            </div>

            <div class="form-group">
                <label class="field-label" for="description">
                    <span class="field-icon">&#128221;</span>
                    Description
                </label>
                <input type="text" id="description" name="description"
                       placeholder="Enter description"
                       value="<%=txn.getDescription()%>" required>
            </div>

            <div class="form-group">
                <label class="field-label" for="date">
                    <span class="field-icon">&#128197;</span>
                    Transaction Date
                </label>
                <input type="date" id="date" name="date"
                       value="<%=txn.getDate()%>" required>
            </div>

            <div class="form-group">
                <label class="field-label" for="catId">
                    <span class="field-icon">&#128204;</span>
                    Category
                </label>

                <select id="catId" name="catId" required>
                    <option value="<%=txn.getCategory().getId()%>" selected>
                        <%=txn.getCategory().getName()%>
                    </option>

                    <%
                    if (ctgs != null && !ctgs.isEmpty()) {
                        for (com.pfm.entity.Category c : ctgs) {
                            if (c.getId() != txn.getCategory().getId()) {
                    %>
                    <option value="<%=c.getId()%>"><%=c.getName()%></option>
                    <%
                            }
                        }
                    } else {
                    %>
                    <option value="" disabled>No Categories Found</option>
                    <%
                    }
                    %>
                </select>

                <div class="form-note">
                    Select the category that matches this transaction.
                </div>
            </div>

            <button type="submit" class="save-btn">
                &#10003; &nbsp; Update Transaction
            </button>

        </form>
    </div>
</div>

</body>
</html>
