
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Fees Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background: #f5f6fa;
            font-family: Arial, sans-serif;
        }

        .main-content {
            margin-left: 250px;
            padding: 30px;
        }

        .page-title {
            font-weight: 700;
            color: #202b46;
        }

        .stat-card {
            background: white;
            padding: 22px;
            border-radius: 14px;
            box-shadow: 0 3px 15px rgba(0,0,0,.05);
            height: 100%;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            font-size: 23px;
            background: #edf1ff;
            color: #536dfe;
        }

        .content-card {
            background: white;
            padding: 25px;
            border-radius: 14px;
            box-shadow: 0 3px 15px rgba(0,0,0,.05);
            margin-top: 25px;
        }

        .form-control, .form-select {
            padding: 11px;
            border-radius: 8px;
        }

        .table th {
            background: #f4f6fb;
            color: #46516a;
            white-space: nowrap;
        }

        .table td {
            vertical-align: middle;
        }

        .status {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .PAID {
            background: #d9f8e6;
            color: #16834b;
        }

        .PENDING {
            background: #ffe2e2;
            color: #d12d2d;
        }

        .PARTIAL {
            background: #fff0ce;
            color: #a66a00;
        }

        @media(max-width: 900px) {
            .main-content {
                margin-left: 0;
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<%@ include file="sidebar.jsp" %>

<div class="main-content">

    <!-- HEADER -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="page-title">
                <i class="bi bi-wallet2"></i> Fees Management
            </h2>
            <p class="text-muted">
                Manage student fees and payment records.
            </p>
        </div>

        <button class="btn btn-primary"
                onclick="document.getElementById('feeForm').scrollIntoView({behavior:'smooth'})">
            <i class="bi bi-plus-lg"></i> Add Fee
        </button>
    </div>

    <!-- MESSAGES -->
    <c:if test="${param.success == 'true'}">
        <div class="alert alert-success">
            Fee record saved successfully!
        </div>
    </c:if>

    <c:if test="${param.deleted == 'true'}">
        <div class="alert alert-success">
            Fee record deleted successfully!
        </div>
    </c:if>

    <!-- STATISTICS -->
    <div class="row g-3">

        <div class="col-md-4 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="bi bi-cash-stack"></i>
                </div>
                <p class="text-muted mt-3 mb-1">Total Collection</p>
                <h4>₹ ${totalCollection}</h4>
            </div>
        </div>

        <div class="col-md-4 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="bi bi-clock-history"></i>
                </div>
                <p class="text-muted mt-3 mb-1">Pending Collection</p>
                <h4>₹ ${pendingCollection}</h4>
            </div>
        </div>

        <div class="col-md-4 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="bi bi-people"></i>
                </div>
                <p class="text-muted mt-3 mb-1">Total Records</p>
                <h4>${totalRecords}</h4>
            </div>
        </div>

        <div class="col-md-4 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="bi bi-check-circle"></i>
                </div>
                <p class="text-muted mt-3 mb-1">Paid Records</p>
                <h4>${paidRecords}</h4>
            </div>
        </div>

    </div>

    <!-- ADD / EDIT FORM -->
    <div class="content-card" id="feeForm">

        <h5 class="mb-4">
            <i class="bi bi-pencil-square"></i>
            <c:choose>
                <c:when test="${not empty fee.id}">
                    Edit Fee Details
                </c:when>
                <c:otherwise>
                    Add New Fee
                </c:otherwise>
            </c:choose>
        </h5>

        <form action="${pageContext.request.contextPath}/fees/save"
              method="post">

            <input type="hidden" name="id" value="${fee.id}">

            <div class="row g-3">

                <div class="col-md-6">
                    <label class="form-label">Student Name</label>
                    <input type="text"
                           name="studentName"
                           class="form-control"
                           value="${fee.studentName}"
                           placeholder="Enter student name"
                           required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Course</label>
                    <input type="text"
                           name="course"
                           class="form-control"
                           value="${fee.course}"
                           placeholder="Enter course name"
                           required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Total Fees (₹)</label>
                    <input type="number"
                           name="totalFees"
                           class="form-control"
                           value="${fee.totalFees}"
                           min="0"
                           step="0.01"
                           required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Paid Amount (₹)</label>
                    <input type="number"
                           name="paidAmount"
                           class="form-control"
                           value="${fee.paidAmount}"
                           min="0"
                           step="0.01"
                           required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Payment Date</label>
                    <input type="date"
                           name="paymentDate"
                           class="form-control"
                           value="${fee.paymentDate}"
                           required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Payment Mode</label>
                    <select name="paymentMode" class="form-select" required>
                        <option value="">Select Payment Mode</option>

                        <option value="Cash"
                            ${fee.paymentMode == 'Cash' ? 'selected' : ''}>
                            Cash
                        </option>

                        <option value="UPI"
                            ${fee.paymentMode == 'UPI' ? 'selected' : ''}>
                            UPI
                        </option>

                        <option value="Bank Transfer"
                            ${fee.paymentMode == 'Bank Transfer' ? 'selected' : ''}>
                            Bank Transfer
                        </option>

                        <option value="Card"
                            ${fee.paymentMode == 'Card' ? 'selected' : ''}>
                            Card
                        </option>
                    </select>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Remarks</label>
                    <input type="text"
                           name="remarks"
                           class="form-control"
                           value="${fee.remarks}"
                           placeholder="Enter remarks">
                </div>

            </div>

            <div class="mt-4">

                <button type="submit" class="btn btn-primary px-4">
                    <i class="bi bi-save"></i> Save Fee
                </button>

                <a href="${pageContext.request.contextPath}/fees"
                   class="btn btn-secondary px-4">
                    Cancel
                </a>

            </div>

        </form>
    </div>

    <!-- SEARCH -->
    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5>Fee Payment Records</h5>

            <form action="${pageContext.request.contextPath}/fees/search"
                  method="get" class="d-flex gap-2">

                <input type="text"
                       name="name"
                       class="form-control"
                       placeholder="Search student name..."
                       required>

                <button class="btn btn-primary">
                    <i class="bi bi-search"></i>
                </button>

            </form>
        </div>

        <div class="table-responsive">

            <table class="table table-hover">

                <thead>
                <tr>
                    <th>ID</th>
                    <th>Student</th>
                    <th>Course</th>
                    <th>Total Fees</th>
                    <th>Paid</th>
                    <th>Pending</th>
                    <th>Date</th>
                    <th>Mode</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                </thead>

                <tbody>

                <c:forEach var="f" items="${fees}">

                    <tr>

                        <td>${f.id}</td>

                        <td>
                            <strong>${f.studentName}</strong>
                        </td>

                        <td>${f.course}</td>

                        <td>₹ ${f.totalFees}</td>

                        <td>₹ ${f.paidAmount}</td>

                        <td>₹ ${f.pendingAmount}</td>

                        <td>${f.paymentDate}</td>

                        <td>${f.paymentMode}</td>

                        <td>
                            <span class="status ${f.status}">
                                ${f.status}
                            </span>
                        </td>

                        <td>
                            <a href="${pageContext.request.contextPath}/fees/edit/${f.id}"
                               class="btn btn-sm btn-warning">
                                <i class="bi bi-pencil"></i>
                            </a>

                            <a href="${pageContext.request.contextPath}/fees/delete/${f.id}"
                               class="btn btn-sm btn-danger"
                               onclick="return confirm('Are you sure you want to delete this fee record?')">
                                <i class="bi bi-trash"></i>
                            </a>
                        </td>

                    </tr>

                </c:forEach>

                <c:if test="${empty fees}">
                    <tr>
                        <td colspan="10" class="text-center text-muted py-4">
                            No fee records found.
                        </td>
                    </tr>
                </c:if>

                </tbody>

            </table>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
