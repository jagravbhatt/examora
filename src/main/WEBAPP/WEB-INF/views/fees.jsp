
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fee Management - ExamOra</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f4f6fb;
            font-family: Arial, sans-serif;
        }

        /* SIDEBAR */

        .sidebar {
            width: 255px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: linear-gradient(180deg, #111a36, #172544);
            color: white;
            overflow-y: auto;
            z-index: 1000;
            box-shadow: 4px 0 20px rgba(0,0,0,0.12);
        }

        .brand {
            padding: 25px 20px;
            display: flex;
            align-items: center;
            gap: 12px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .brand-icon {
            width: 43px;
            height: 43px;
            background: #5145dc;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
            flex-shrink: 0;
        }

        .brand h4 {
            margin: 0;
            font-size: 21px;
            font-weight: 800;
            color: white;
        }

        .brand small {
            color: #aab6d3;
            font-size: 11px;
        }

        .profile {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 20px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .avatar {
            width: 42px;
            height: 42px;
            background: #5145dc;
            color: white;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-weight: bold;
            font-size: 18px;
            flex-shrink: 0;
        }

        .profile strong {
            display: block;
            color: white;
            font-size: 14px;
        }

        .profile small {
            color: #aab6d3;
            font-size: 12px;
        }

        .menu-title {
            padding: 20px 20px 8px;
            color: #8998ba;
            font-size: 11px;
            font-weight: bold;
            letter-spacing: 1.5px;
        }

        .menu {
            padding: 0 12px;
        }

        .menu a {
            display: flex;
            align-items: center;
            gap: 13px;
            padding: 12px 14px;
            margin-bottom: 5px;
            color: #c5cde0;
            text-decoration: none;
            border-radius: 9px;
            font-size: 14px;
            transition: 0.3s;
        }

        .menu a i {
            font-size: 18px;
        }

        .menu a:hover,
        .menu a.active {
            background: #5145dc;
            color: white;
        }

        /* MAIN CONTENT */

        .main-container {
            margin-left: 255px;
            padding: 30px;
            min-height: 100vh;
        }

        .page-title {
            font-weight: 700;
            color: #202b46;
        }

        .summary-card {
            border: none;
            border-radius: 14px;
            padding: 22px;
            height: 100%;
            box-shadow: 0 3px 15px rgba(0,0,0,0.05);
        }

        .summary-card h6 {
            color: #6c757d;
            font-size: 14px;
        }

        .summary-card h3 {
            font-weight: 700;
            margin-top: 10px;
        }

        .content-card {
            background: white;
            border-radius: 14px;
            padding: 24px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.05);
            margin-top: 25px;
        }

        .form-label {
            font-weight: 600;
        }

        .form-control,
        .form-select {
            padding: 10px;
            border-radius: 8px;
        }

        .table th {
            background: #f1f4f9;
            color: #374151;
            white-space: nowrap;
        }

        .table td {
            vertical-align: middle;
        }

        .amount {
            font-weight: 600;
        }

        .status {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            display: inline-block;
        }

        .status-PAID {
            background: #d1fae5;
            color: #047857;
        }

        .status-PENDING {
            background: #fee2e2;
            color: #b91c1c;
        }

        .status-PARTIAL {
            background: #fef3c7;
            color: #92400e;
        }

        .section-title {
            font-weight: 700;
            color: #202b46;
        }

        .btn-primary {
            background: #5145dc;
            border-color: #5145dc;
        }

        .btn-primary:hover {
            background: #4034bd;
            border-color: #4034bd;
        }

        /* MOBILE RESPONSIVE */

        @media(max-width: 768px) {
            .sidebar {
                width: 65px;
            }

            .brand {
                padding: 15px 10px;
                justify-content: center;
            }

            .brand h4,
            .brand small,
            .profile div:last-child,
            .menu-title,
            .menu a span {
                display: none;
            }

            .profile {
                justify-content: center;
                padding: 15px 5px;
            }

            .menu {
                padding: 0 7px;
            }

            .menu a {
                justify-content: center;
                padding: 13px 5px;
            }

            .menu a i {
                font-size: 20px;
            }

            .main-container {
                margin-left: 65px;
                padding: 15px;
            }

            .content-card {
                padding: 16px;
            }
        }
    </style>
</head>

<body>

<!-- ================= SIDEBAR ================= -->

<aside class="sidebar">

    <div class="brand">
        <div class="brand-icon">
            <i class="bi bi-mortarboard-fill"></i>
        </div>

        <div>
            <h4>ExamOra</h4>
            <small>The Future of Examinations</small>
        </div>
    </div>

    <div class="profile">
        <div class="avatar">A</div>

        <div>
            <strong>
                <c:out value="${empty sessionScope.username ? 'Admin' : sessionScope.username}"/>
            </strong>
            <small>Welcome</small>
        </div>
    </div>

    <!-- ACADEMIC -->

    <div class="menu-title">ACADEMIC</div>

    <nav class="menu">

        <a href="${pageContext.request.contextPath}/dashboard">
            <i class="bi bi-speedometer2"></i>
            <span>Dashboard</span>
        </a>

        <a href="${pageContext.request.contextPath}/students">
            <i class="bi bi-people"></i>
            <span>Students</span>
        </a>

        <a href="${pageContext.request.contextPath}/batches">
            <i class="bi bi-collection"></i>
            <span>Batches</span>
        </a>

        <a href="${pageContext.request.contextPath}/attendance">
            <i class="bi bi-calendar-check"></i>
            <span>Attendance</span>
        </a>

    </nav>

    <!-- FINANCE -->

    <div class="menu-title">FINANCE</div>

    <nav class="menu">

        <a href="${pageContext.request.contextPath}/fees" class="active">
            <i class="bi bi-cash-stack"></i>
            <span>Fees</span>
        </a>

        <a href="${pageContext.request.contextPath}/fee-plans">
            <i class="bi bi-card-list"></i>
            <span>Fee Plans</span>
        </a>

        <a href="${pageContext.request.contextPath}/payroll">
            <i class="bi bi-wallet2"></i>
            <span>Payroll</span>
        </a>

        <a href="${pageContext.request.contextPath}/expenses">
            <i class="bi bi-receipt"></i>
            <span>Expenses</span>
        </a>

    </nav>

    <!-- MANAGEMENT -->

    <div class="menu-title">MANAGEMENT</div>

    <nav class="menu">

        <a href="${pageContext.request.contextPath}/exams">
            <i class="bi bi-file-earmark-text"></i>
            <span>All Exams</span>
        </a>

        <a href="${pageContext.request.contextPath}/exams/drafts">
            <i class="bi bi-file-earmark"></i>
            <span>Draft Exams</span>
        </a>

        <a href="${pageContext.request.contextPath}/questionbank">
            <i class="bi bi-journal-text"></i>
            <span>Question Bank</span>
        </a>

        <a href="${pageContext.request.contextPath}/analytics">
            <i class="bi bi-bar-chart"></i>
            <span>Reports</span>
        </a>

    </nav>

</aside>


<!-- ================= MAIN CONTENT ================= -->

<div class="container-fluid main-container">

    <!-- PAGE HEADER -->

    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">

        <div>
            <h2 class="page-title">Fee Management</h2>

            <p class="text-muted mb-0">
                Manage student fees, payments and pending balances.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>

    </div>


    <!-- MESSAGES -->

    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">
            <c:out value="${successMessage}"/>
        </div>
    </c:if>

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">
            <c:out value="${errorMessage}"/>
        </div>
    </c:if>


    <!-- SUMMARY CARDS -->

    <div class="row g-3">

        <div class="col-md-3">
            <div class="summary-card bg-white">
                <h6>Total Fees</h6>
                <h3>
                    ₹ <fmt:formatNumber value="${totalFees}" pattern="#,##,##0.00"/>
                </h3>
                <small class="text-muted">Total assigned fees</small>
            </div>
        </div>

        <div class="col-md-3">
            <div class="summary-card bg-white">
                <h6>Total Collection</h6>
                <h3 class="text-success">
                    ₹ <fmt:formatNumber value="${totalCollection}" pattern="#,##,##0.00"/>
                </h3>
                <small class="text-muted">Total amount received</small>
            </div>
        </div>

        <div class="col-md-3">
            <div class="summary-card bg-white">
                <h6>Pending Collection</h6>
                <h3 class="text-danger">
                    ₹ <fmt:formatNumber value="${pendingCollection}" pattern="#,##,##0.00"/>
                </h3>
                <small class="text-muted">Remaining amount</small>
            </div>
        </div>

        <div class="col-md-3">
            <div class="summary-card bg-white">
                <h6>Total Records</h6>
                <h3>
                    <c:out value="${totalRecords}"/>
                </h3>
                <small class="text-muted">
                    Paid: ${paidRecords} | Unpaid/Partial: ${pendingRecords}
                </small>
            </div>
        </div>

    </div>


    <!-- ADD / EDIT FEE FORM -->

    <div class="content-card">

        <h5 class="section-title mb-4">

            <c:choose>
                <c:when test="${not empty fee.id}">
                    Edit Fee Record
                </c:when>
                <c:otherwise>
                    Add New Fee
                </c:otherwise>
            </c:choose>

        </h5>

        <form action="${pageContext.request.contextPath}/fees/save"
              method="post">

            <c:if test="${not empty _csrf}">
                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">
            </c:if>

            <input type="hidden" name="id" value="${fee.id}">

            <div class="row g-3">

                <div class="col-md-4">
                    <label class="form-label">Student Name *</label>
                    <input type="text"
                           name="studentName"
                           class="form-control"
                           value="${fee.studentName}"
                           placeholder="Enter student name"
                           required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Course *</label>
                    <input type="text"
                           name="course"
                           class="form-control"
                           value="${fee.course}"
                           placeholder="Enter course"
                           required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Total Fees (₹) *</label>
                    <input type="number"
                           name="totalFees"
                           class="form-control"
                           value="${fee.totalFees}"
                           min="0.01"
                           step="0.01"
                           required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Paid Amount (₹) *</label>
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
                           value="${fee.paymentDate}">
                </div>

                <div class="col-md-4">
                    <label class="form-label">Payment Mode</label>

                    <select name="paymentMode" class="form-select">

                        <option value="">Select Payment Mode</option>

                        <option value="CASH"
                            <c:if test="${fee.paymentMode == 'CASH'}">selected</c:if>>
                            Cash
                        </option>

                        <option value="UPI"
                            <c:if test="${fee.paymentMode == 'UPI'}">selected</c:if>>
                            UPI
                        </option>

                        <option value="BANK"
                            <c:if test="${fee.paymentMode == 'BANK'}">selected</c:if>>
                            Bank Transfer
                        </option>

                        <option value="CARD"
                            <c:if test="${fee.paymentMode == 'CARD'}">selected</c:if>>
                            Card
                        </option>

                    </select>
                </div>

                <div class="col-md-12">
                    <label class="form-label">Remarks</label>
                    <textarea name="remarks"
                              class="form-control"
                              rows="2"
                              placeholder="Enter remarks"><c:out value="${fee.remarks}"/></textarea>
                </div>

                <div class="col-12">

                    <button type="submit" class="btn btn-primary px-4">

                        <c:choose>
                            <c:when test="${not empty fee.id}">
                                <i class="bi bi-pencil-square"></i> Update Fee
                            </c:when>
                            <c:otherwise>
                                <i class="bi bi-plus-circle"></i> Save Fee
                            </c:otherwise>
                        </c:choose>

                    </button>

                    <a href="${pageContext.request.contextPath}/fees"
                       class="btn btn-outline-secondary ms-2">
                        Clear
                    </a>

                </div>

            </div>

        </form>

    </div>


    <!-- FEE RECORDS -->

    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <h5 class="section-title mb-0">Fee Records</h5>

            <form action="${pageContext.request.contextPath}/fees/search"
                  method="get"
                  class="d-flex gap-2">

                <input type="text"
                       name="keyword"
                       class="form-control"
                       placeholder="Search student or course"
                       value="${keyword}">

                <button type="submit" class="btn btn-dark">
                    Search
                </button>

                <a href="${pageContext.request.contextPath}/fees"
                   class="btn btn-outline-secondary">
                    Reset
                </a>

            </form>

        </div>


        <div class="table-responsive">

            <table class="table table-hover align-middle">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student</th>
                        <th>Course</th>
                        <th>Total Fees</th>
                        <th>Paid</th>
                        <th>Pending</th>
                        <th>Payment Date</th>
                        <th>Mode</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="f" items="${fees}">

                        <tr>

                            <td>${f.id}</td>

                            <td>
                                <c:out value="${f.studentName}"/>
                            </td>

                            <td>
                                <c:out value="${f.course}"/>
                            </td>

                            <td class="amount">
                                ₹ <fmt:formatNumber value="${f.totalFees}" pattern="#,##,##0.00"/>
                            </td>

                            <td class="amount text-success">
                                ₹ <fmt:formatNumber value="${f.paidAmount}" pattern="#,##,##0.00"/>
                            </td>

                            <td class="amount text-danger">
                                ₹ <fmt:formatNumber value="${f.pendingAmount}" pattern="#,##,##0.00"/>
                            </td>

                            <td>${f.paymentDate}</td>

                            <td>
                                <c:out value="${f.paymentMode}"/>
                            </td>

                            <td>
                                <span class="status status-${f.status}">
                                    <c:out value="${f.status}"/>
                                </span>
                            </td>

                            <td>

                                <div class="d-flex gap-2">

                                    <a href="${pageContext.request.contextPath}/fees/edit/${f.id}"
                                       class="btn btn-sm btn-outline-primary">
                                        Edit
                                    </a>

                                    <form action="${pageContext.request.contextPath}/fees/delete/${f.id}"
                                          method="post"
                                          onsubmit="return confirm('Are you sure you want to delete this fee record?');">

                                        <c:if test="${not empty _csrf}">
                                            <input type="hidden"
                                                   name="${_csrf.parameterName}"
                                                   value="${_csrf.token}">
                                        </c:if>

                                        <button type="submit"
                                                class="btn btn-sm btn-outline-danger">
                                            Delete
                                        </button>

                                    </form>

                                </div>

                            </td>

                        </tr>

                    </c:forEach>

                    <c:if test="${empty fees}">
                        <tr>
                            <td colspan="10" class="text-center text-muted py-4">
                                <i class="bi bi-inbox fs-3 d-block mb-2"></i>
                                No fee records found.
                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

        </div>

    </div>


    <!-- FOOTER -->

    <div class="text-center text-muted mt-4">
        © 2026 ExamOra. All Rights Reserved.
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
