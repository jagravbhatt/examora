
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Expenses</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background:#f4f6fb; font-family:Arial,sans-serif; }
        .main-content { padding:30px; }
        .stat-card,.content-card {
            background:white; padding:23px; border-radius:13px;
            box-shadow:0 2px 12px rgba(0,0,0,.05);
        }
        .stat-card { height:100%; }
        .stat-card h3 { font-weight:700; margin-top:10px; }
        .content-card { margin-top:25px; }
        .form-label { font-weight:600; }
        .table th { background:#f1f3f8; white-space:nowrap; }
        .table td { vertical-align:middle; }
        @media(max-width:768px) { .main-content { padding:15px; } }
    </style>
</head>

<body>
<%@ include file="sidebar.jsp" %>

<div class="main-content">

    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-4">
        <div>
            <h2 class="fw-bold">Expense Management</h2>
            <p class="text-muted">Manage institute expenses, receipts and approvals</p>
        </div>
        <a href="${pageContext.request.contextPath}/expenses/reports"
           class="btn btn-outline-primary">
            <i class="bi bi-bar-chart"></i> Reports
        </a>
    </div>

    <c:if test="${param.success == 'true'}">
        <div class="alert alert-success">Expense saved successfully.</div>
    </c:if>
    <c:if test="${param.deleted == 'true'}">
        <div class="alert alert-success">Expense deleted successfully.</div>
    </c:if>
    <c:if test="${param.approved == 'true'}">
        <div class="alert alert-success">Expense approved successfully.</div>
    </c:if>
    <c:if test="${param.rejected == 'true'}">
        <div class="alert alert-warning">Expense rejected.</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <!-- DASHBOARD CARDS -->
    <div class="row g-3">

        <div class="col-md-3">
            <div class="stat-card">
                <i class="bi bi-receipt fs-2 text-primary"></i>
                <p class="text-muted mt-2 mb-0">Expense Records</p>
                <h3>${totalExpenses}</h3>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card">
                <i class="bi bi-cash-stack fs-2 text-success"></i>
                <p class="text-muted mt-2 mb-0">Paid Amount (shown list)</p>
                <h3>₹<fmt:formatNumber value="${totalAmount}" minFractionDigits="2"/></h3>
                <small class="text-muted">${paidCount} paid records overall</small>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card">
                <i class="bi bi-hourglass-split fs-2 text-warning"></i>
                <p class="text-muted mt-2 mb-0">Pending Amount (shown list)</p>
                <h3>₹<fmt:formatNumber value="${pendingAmount}" minFractionDigits="2"/></h3>
                <small class="text-muted">${pendingCount} pending records overall</small>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card">
                <i class="bi bi-clipboard-check fs-2 text-danger"></i>
                <p class="text-muted mt-2 mb-0">Awaiting Approval</p>
                <h3>${approvalCount}</h3>
            </div>
        </div>

    </div>

    <!-- ADD EXPENSE FORM -->
    <div class="content-card" id="expenseForm">

        <h4 class="fw-bold mb-4">
            <i class="bi bi-plus-circle"></i>
            <c:choose>
                <c:when test="${not empty expense.id}">Edit Expense</c:when>
                <c:otherwise>Add New Expense</c:otherwise>
            </c:choose>
        </h4>

        <form action="${pageContext.request.contextPath}/expenses/save"
              method="post" enctype="multipart/form-data">

            <input type="hidden" name="id" value="${expense.id}">

            <div class="row g-3">

                <div class="col-md-4">
                    <label class="form-label">Expense Title *</label>
                    <input type="text" name="expenseTitle" class="form-control"
                           value="${expense.expenseTitle}" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Category *</label>
                    <select name="category" class="form-select" required>
                        <option value="">Select Category</option>
                        <c:forEach items="${['Rent','Faculty Salary','Electricity','Internet','Marketing','Stationery','Software','Maintenance','Equipment','Travel','Food','Transport','Cleaning','Other']}" var="cat">
                            <option value="${cat}"
                                ${expense.category == cat ? 'selected' : ''}>${cat}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Amount (₹) *</label>
                    <input type="number" name="amount" class="form-control"
                           step="0.01" min="0.01" value="${expense.amount}" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Vendor / Payee</label>
                    <input type="text" name="vendorName" class="form-control"
                           value="${expense.vendorName}">
                </div>

                <div class="col-md-4">
                    <label class="form-label">Invoice Number</label>
                    <input type="text" name="invoiceNumber" class="form-control"
                           value="${expense.invoiceNumber}">
                </div>

                <div class="col-md-4">
                    <label class="form-label">Expense Date *</label>
                    <input type="date" name="expenseDate" class="form-control"
                           value="${expense.expenseDate}" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Payment Mode</label>
                    <select name="paymentMode" class="form-select">
                        <option value="">Select Mode</option>
                        <c:forEach items="${['Cash','UPI','Bank Transfer','Cheque','Card']}" var="mode">
                            <option value="${mode}"
                                ${expense.paymentMode == mode ? 'selected' : ''}>${mode}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Payment Status</label>
                    <select name="paymentStatus" class="form-select">
                        <option value="PENDING" ${expense.paymentStatus == 'PENDING' ? 'selected' : ''}>Pending</option>
                        <option value="PAID" ${expense.paymentStatus == 'PAID' ? 'selected' : ''}>Paid</option>
                        <option value="CANCELLED" ${expense.paymentStatus == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Approved By</label>
                    <input type="text" class="form-control"
                           value="${expense.approvedBy}" readonly
                           placeholder="Approval pending">
                    <small class="text-muted">Approval is handled from the expense list.</small>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Receipt / Invoice (PDF, JPG, PNG)</label>
                    <input type="file" name="receipt" class="form-control"
                           accept=".pdf,.jpg,.jpeg,.png">
                    <c:if test="${not empty expense.receiptPath}">
                        <small class="text-success">An existing receipt is attached.</small>
                    </c:if>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Recurring Expense?</label>
                    <select name="recurring" id="recurring" class="form-select">
                        <option value="false" ${!expense.recurring ? 'selected' : ''}>No</option>
                        <option value="true" ${expense.recurring ? 'selected' : ''}>Yes</option>
                    </select>
                </div>

                <div class="col-md-6" id="frequencyBox">
                    <label class="form-label">Recurring Frequency</label>
                    <select name="recurringFrequency" class="form-select">
                        <option value="">Select Frequency</option>
                        <option value="WEEKLY" ${expense.recurringFrequency == 'WEEKLY' ? 'selected' : ''}>Weekly</option>
                        <option value="MONTHLY" ${expense.recurringFrequency == 'MONTHLY' ? 'selected' : ''}>Monthly</option>
                        <option value="QUARTERLY" ${expense.recurringFrequency == 'QUARTERLY' ? 'selected' : ''}>Quarterly</option>
                        <option value="YEARLY" ${expense.recurringFrequency == 'YEARLY' ? 'selected' : ''}>Yearly</option>
                    </select>
                </div>

                <div class="col-12">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="2">${expense.description}</textarea>
                </div>

                <div class="col-12">
                    <label class="form-label">Remarks</label>
                    <textarea name="remarks" class="form-control" rows="2">${expense.remarks}</textarea>
                </div>

            </div>

            <div class="mt-4 d-flex gap-2">
                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i> Save Expense
                </button>
                <a href="${pageContext.request.contextPath}/expenses"
                   class="btn btn-secondary">Reset</a>
            </div>
        </form>
    </div>

    <!-- RECURRING EXPENSES -->
    <div class="content-card">
        <h4 class="fw-bold mb-3">
            <i class="bi bi-arrow-repeat"></i> Recurring Expenses
        </h4>

        <div class="table-responsive">
            <table class="table">
                <thead>
                    <tr><th>Expense</th><th>Category</th><th>Amount</th><th>Frequency</th></tr>
                </thead>
                <tbody>
                    <c:forEach items="${recurringExpenses}" var="r">
                        <tr>
                            <td>${r.expenseTitle}</td>
                            <td>${r.category}</td>
                            <td>₹<fmt:formatNumber value="${r.amount}" minFractionDigits="2"/></td>
                            <td>${r.recurringFrequency}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty recurringExpenses}">
                        <tr><td colspan="4" class="text-center text-muted">No recurring expenses.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
        <small class="text-muted">Recurring expenses are tracked here; this version does not automatically create future monthly entries.</small>
    </div>

    <!-- EXPENSE RECORDS -->
    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
            <h4 class="fw-bold">All Expenses</h4>

            <form action="${pageContext.request.contextPath}/expenses/search"
                  method="get" class="d-flex gap-2">
                <input type="text" name="keyword" class="form-control"
                       placeholder="Search title, category, vendor..."
                       value="${searchKeyword}">
                <button class="btn btn-primary"><i class="bi bi-search"></i></button>
                <a href="${pageContext.request.contextPath}/expenses"
                   class="btn btn-outline-secondary">Reset</a>
            </form>
        </div>

        <div class="table-responsive">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>Expense</th>
                        <th>Category</th>
                        <th>Date</th>
                        <th>Amount</th>
                        <th>Payment</th>
                        <th>Approval</th>
                        <th>Receipt</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${expenseList}" var="e">
                        <tr>
                            <td>
                                <strong>${e.expenseTitle}</strong><br>
                                <small class="text-muted">${e.vendorName}</small>
                            </td>
                            <td>${e.category}</td>
                            <td>${e.expenseDate}</td>
                            <td class="fw-bold">
                                ₹<fmt:formatNumber value="${e.amount}" minFractionDigits="2"/>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${e.paymentStatus == 'PAID'}">
                                        <span class="badge bg-success">Paid</span>
                                    </c:when>
                                    <c:when test="${e.paymentStatus == 'CANCELLED'}">
                                        <span class="badge bg-secondary">Cancelled</span>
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
                                <c:if test="${not empty e.approvedBy}">
                                    <br><small>${e.approvedBy}</small>
                                </c:if>
                            </td>
                            <td>
                                <c:if test="${not empty e.receiptPath}">
                                    <a href="${pageContext.request.contextPath}/expenses/receipt/${e.id}"
                                       target="_blank" class="btn btn-sm btn-outline-secondary">
                                        <i class="bi bi-file-earmark"></i> View
                                    </a>
                                </c:if>
                            </td>
                            <td>
                                <div class="d-flex gap-1">
                                    <a href="${pageContext.request.contextPath}/expenses/edit/${e.id}"
                                       class="btn btn-sm btn-outline-primary">
                                        <i class="bi bi-pencil"></i>
                                    </a>

                                    <c:if test="${e.approvalStatus == 'PENDING'}">
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/expenses/approve/${e.id}"
                                              class="d-flex gap-1">
                                            <input type="hidden" name="approvedBy" value="Admin">
                                            <button class="btn btn-sm btn-outline-success"
                                                    title="Approve">
                                                <i class="bi bi-check-lg"></i>
                                            </button>
                                        </form>

                                        <form method="post"
                                              action="${pageContext.request.contextPath}/expenses/reject/${e.id}"
                                              class="d-flex gap-1">
                                            <input type="hidden" name="approvedBy" value="Admin">
                                            <button class="btn btn-sm btn-outline-warning"
                                                    title="Reject">
                                                <i class="bi bi-x-lg"></i>
                                            </button>
                                        </form>
                                    </c:if>

                                    <form method="post"
                                          action="${pageContext.request.contextPath}/expenses/delete/${e.id}"
                                          onsubmit="return confirm('Delete this expense?')">
                                        <button class="btn btn-sm btn-outline-danger">
                                            <i class="bi bi-trash"></i>
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty expenseList}">
                        <tr>
                            <td colspan="8" class="text-center text-muted py-4">
                                No expenses found.
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

</div>

<script>
    const recurring = document.getElementById("recurring");
    const frequencyBox = document.getElementById("frequencyBox");

    function toggleFrequency() {
        frequencyBox.style.display =
            recurring.value === "true" ? "block" : "none";
    }

    recurring.addEventListener("change", toggleFrequency);
    toggleFrequency();
</script>

</body>
</html>
