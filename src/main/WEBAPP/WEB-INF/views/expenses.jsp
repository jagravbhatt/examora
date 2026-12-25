<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Expense Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6fb;
            font-family: Arial, sans-serif;
            margin: 0;
        }

        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: #172b4d;
            color: white;
            padding: 25px 15px;
            overflow-y: auto;
        }

        .sidebar h3 {
            text-align: center;
            color: white;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .tagline {
            text-align: center;
            color: #aab8d0;
            font-size: 12px;
            margin-bottom: 25px;
        }

        .sidebar a {
            display: block;
            color: #dce5f5;
            text-decoration: none;
            padding: 11px 15px;
            margin-bottom: 5px;
            border-radius: 7px;
            font-size: 14px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #315da8;
            color: white;
        }

        .sidebar i {
            margin-right: 10px;
        }

        .main-content {
            margin-left: 250px;
            padding: 25px;
        }

        .expense-card {
            max-width: 1250px;
            margin: 15px auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,.08);
        }

        .brand {
            color: #234a91;
            font-weight: bold;
        }

        .form-label {
            font-weight: 600;
        }

        .section-heading {
            color: #234a91;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .table th {
            white-space: nowrap;
        }

        .table td {
            vertical-align: middle;
        }

        @media(max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }

            .main-content {
                margin-left: 0;
                padding: 12px;
            }

            .expense-card {
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <h3>ExamOra</h3>
    <div class="tagline">The Future of Examinations</div>

    <a href="${pageContext.request.contextPath}/dashboard">
        <i class="bi bi-speedometer2"></i> Dashboard
    </a>

    <a href="${pageContext.request.contextPath}/students">
        <i class="bi bi-people"></i> Students
    </a>

    <a href="${pageContext.request.contextPath}/batches">
        <i class="bi bi-collection"></i> Batches
    </a>

    <a href="${pageContext.request.contextPath}/attendance">
        <i class="bi bi-calendar-check"></i> Attendance
    </a>

    <a href="${pageContext.request.contextPath}/teaching-mode">
        <i class="bi bi-easel"></i> Teaching Mode
    </a>

    <a href="${pageContext.request.contextPath}/fees">
        <i class="bi bi-cash-stack"></i> Fees
    </a>

    <a href="${pageContext.request.contextPath}/fee-plans">
        <i class="bi bi-wallet2"></i> Fee Plans
    </a>

    <a href="${pageContext.request.contextPath}/payroll">
        <i class="bi bi-credit-card"></i> Payroll
    </a>

    <a href="${pageContext.request.contextPath}/expenses" class="active">
        <i class="bi bi-receipt"></i> Expenses
    </a>

    <a href="${pageContext.request.contextPath}/exams">
        <i class="bi bi-file-earmark-text"></i> Exams
    </a>

    <a href="${pageContext.request.contextPath}/questionbank">
        <i class="bi bi-question-circle"></i> Question Bank
    </a>

    <a href="${pageContext.request.contextPath}/analytics">
        <i class="bi bi-bar-chart"></i> Reports
    </a>

    <a href="${pageContext.request.contextPath}/logout">
        <i class="bi bi-box-arrow-right"></i> Logout
    </a>

</div>

<!-- MAIN CONTENT -->
<div class="main-content">

    <div class="expense-card">

        <h2 class="brand text-center">ExamOra</h2>
        <h4 class="text-center mb-4">Expense Management</h4>

        <!-- SUCCESS MESSAGE -->
        <c:if test="${not empty success}">
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle-fill"></i>
                <c:out value="${success}"/>
                <button type="button" class="btn-close"
                        data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- ERROR MESSAGE -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="bi bi-exclamation-triangle-fill"></i>
                <c:out value="${error}"/>
            </div>
        </c:if>

        <!-- ADD EXPENSE FORM -->
        <h5 class="section-heading">
            <i class="bi bi-plus-circle"></i> Add New Expense
        </h5>

        <form action="${pageContext.request.contextPath}/expenses/save"
              method="post">

            <input type="hidden" name="id" value="${expense.id}">

            <div class="row g-3">

                <div class="col-md-6">
                    <label class="form-label">Expense Title</label>
                    <input type="text" name="expenseTitle"
                           class="form-control"
                           value="${expense.expenseTitle}" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Category</label>
                    <select name="category" class="form-select" required>
                        <option value="">Select Category</option>
                        <option value="Office Supplies"
                            ${expense.category == 'Office Supplies' ? 'selected' : ''}>Office Supplies</option>
                        <option value="Electricity"
                            ${expense.category == 'Electricity' ? 'selected' : ''}>Electricity</option>
                        <option value="Internet"
                            ${expense.category == 'Internet' ? 'selected' : ''}>Internet</option>
                        <option value="Salary"
                            ${expense.category == 'Salary' ? 'selected' : ''}>Salary</option>
                        <option value="Maintenance"
                            ${expense.category == 'Maintenance' ? 'selected' : ''}>Maintenance</option>
                        <option value="Travel"
                            ${expense.category == 'Travel' ? 'selected' : ''}>Travel</option>
                        <option value="Other"
                            ${expense.category == 'Other' ? 'selected' : ''}>Other</option>
                    </select>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Vendor Name</label>
                    <input type="text" name="vendorName"
                           class="form-control"
                           value="${expense.vendorName}">
                </div>

                <div class="col-md-6">
                    <label class="form-label">Invoice Number</label>
                    <input type="text" name="invoiceNumber"
                           class="form-control"
                           value="${expense.invoiceNumber}">
                </div>

                <div class="col-md-6">
                    <label class="form-label">Amount (₹)</label>
                    <input type="number" name="amount"
                           step="0.01" min="0.01"
                           class="form-control"
                           value="${expense.amount}" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Expense Date</label>
                    <input type="date" name="expenseDate"
                           class="form-control"
                           value="${expense.expenseDate}" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Payment Mode</label>
                    <select name="paymentMode" class="form-select">
                        <option value="CASH"
                            ${expense.paymentMode == 'CASH' ? 'selected' : ''}>Cash</option>
                        <option value="UPI"
                            ${expense.paymentMode == 'UPI' ? 'selected' : ''}>UPI</option>
                        <option value="BANK TRANSFER"
                            ${expense.paymentMode == 'BANK TRANSFER' ? 'selected' : ''}>Bank Transfer</option>
                        <option value="CARD"
                            ${expense.paymentMode == 'CARD' ? 'selected' : ''}>Card</option>
                        <option value="CHEQUE"
                            ${expense.paymentMode == 'CHEQUE' ? 'selected' : ''}>Cheque</option>
                    </select>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Payment Status</label>
                    <select name="paymentStatus" class="form-select">
                        <option value="PENDING"
                            ${expense.paymentStatus == 'PENDING' ? 'selected' : ''}>Pending</option>
                        <option value="PAID"
                            ${expense.paymentStatus == 'PAID' ? 'selected' : ''}>Paid</option>
                    </select>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Approval Status</label>
                    <select name="approvalStatus" class="form-select">
                        <option value="PENDING"
                            ${expense.approvalStatus == 'PENDING' ? 'selected' : ''}>Pending</option>
                        <option value="APPROVED"
                            ${expense.approvalStatus == 'APPROVED' ? 'selected' : ''}>Approved</option>
                        <option value="REJECTED"
                            ${expense.approvalStatus == 'REJECTED' ? 'selected' : ''}>Rejected</option>
                    </select>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Approved By</label>
                    <input type="text" name="approvedBy"
                           class="form-control"
                           value="${expense.approvedBy}">
                </div>

                <div class="col-md-6">
                    <label class="form-label">Recurring Frequency</label>
                    <select name="recurringFrequency" class="form-select">
                        <option value="">None</option>
                        <option value="WEEKLY"
                            ${expense.recurringFrequency == 'WEEKLY' ? 'selected' : ''}>Weekly</option>
                        <option value="MONTHLY"
                            ${expense.recurringFrequency == 'MONTHLY' ? 'selected' : ''}>Monthly</option>
                        <option value="YEARLY"
                            ${expense.recurringFrequency == 'YEARLY' ? 'selected' : ''}>Yearly</option>
                    </select>
                </div>

                <div class="col-md-6 d-flex align-items-center">
                    <div class="form-check mt-4">
                        <input type="checkbox"
                               name="recurring"
                               value="true"
                               class="form-check-input"
                               id="recurring"
                               <c:if test="${expense.recurring}">checked</c:if>>

                        <label class="form-check-label" for="recurring">
                            Recurring Expense
                        </label>
                    </div>
                </div>

                <div class="col-md-12">
                    <label class="form-label">Description</label>
                    <textarea name="description"
                              class="form-control"
                              rows="3">${expense.description}</textarea>
                </div>

                <div class="col-md-12">
                    <label class="form-label">Remarks</label>
                    <textarea name="remarks"
                              class="form-control"
                              rows="2">${expense.remarks}</textarea>
                </div>

                <div class="col-md-12 mt-4">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-file-earmark-pdf"></i>
                        Save Expense &amp; Generate PDF
                    </button>

                    <a href="${pageContext.request.contextPath}/dashboard"
                       class="btn btn-secondary">
                        Back to Dashboard
                    </a>
                </div>

            </div>
        </form>

        <hr class="my-5">

        <!-- SAVED EXPENSE TABLE -->
        <h5 class="section-heading">
            <i class="bi bi-table"></i> Saved Expense Records
        </h5>

        <div class="table-responsive">

            <table class="table table-bordered table-striped table-hover">

                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Expense Title</th>
                        <th>Category</th>
                        <th>Vendor</th>
                        <th>Amount (₹)</th>
                        <th>Date</th>
                        <th>Payment Mode</th>
                        <th>Payment Status</th>
                        <th>Approval</th>
                        <th>PDF</th>
                        <th>Delete</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="e" items="${expenses}">
                        <tr>
                            <td>${e.id}</td>
                            <td><c:out value="${e.expenseTitle}"/></td>
                            <td><c:out value="${e.category}"/></td>
                            <td><c:out value="${e.vendorName}"/></td>
                            <td>₹ ${e.amount}</td>
                            <td>${e.expenseDate}</td>
                            <td>${e.paymentMode}</td>

                            <td>
                                <c:choose>
                                    <c:when test="${e.paymentStatus == 'PAID'}">
                                        <span class="badge bg-success">Paid</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark">Pending</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${e.approvalStatus == 'APPROVED'}">
                                        <span class="badge bg-success">Approved</span>
                                    </c:when>
                                    <c:when test="${e.approvalStatus == 'REJECTED'}">
                                        <span class="badge bg-danger">Rejected</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark">Pending</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <a class="btn btn-sm btn-danger"
                                   href="${pageContext.request.contextPath}/expenses/receipt/pdf/${e.id}">
                                    <i class="bi bi-file-earmark-pdf"></i> PDF
                                </a>
                            </td>

                            <td>
                                <form method="post"
                                      action="${pageContext.request.contextPath}/expenses/delete/${e.id}"
                                      onsubmit="return confirm('Delete this expense?');">
                                    <button type="submit" class="btn btn-sm btn-outline-danger">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty expenses}">
                        <tr>
                            <td colspan="11" class="text-center text-muted">
                                No expense records found. Add your first expense above.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>
        </div>

        <p class="text-end text-muted">
            Total Records:
            <strong>${expenses.size()}</strong>
        </p>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>