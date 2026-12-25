```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Payroll Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background: #f3f4fc;
            color: #26324b;
        }

        a {
            text-decoration: none;
        }

        /* SIDEBAR */
        .sidebar {
            width: 255px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: linear-gradient(180deg,#111a36,#172544);
            color: white;
            overflow-y: auto;
            z-index: 1000;
            box-shadow: 5px 0 25px rgba(20,30,60,.12);
        }

        .brand {
            padding: 24px 20px;
            display: flex;
            align-items: center;
            gap: 13px;
            border-bottom: 1px solid rgba(255,255,255,.09);
        }

        .brand-icon {
            width: 44px;
            height: 44px;
            min-width: 44px;
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: white;
            color: #5145dc;
            font-size: 23px;
        }

        .brand h6 {
            margin: 0;
            font-size: 18px;
            font-weight: 800;
        }

        .brand small {
            color: #aebbd5;
            font-size: 10px;
        }

        .profile {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 20px;
            border-bottom: 1px solid rgba(255,255,255,.09);
        }

        .avatar {
            height: 42px;
            width: 42px;
            min-width: 42px;
            border-radius: 50%;
            background: linear-gradient(135deg,#8b7cf6,#5145dc);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 800;
        }

        .profile small {
            color: #aebbd5;
        }

        .menu-title {
            color: #8493b3;
            font-size: 10px;
            letter-spacing: 2px;
            font-weight: 800;
            padding: 23px 20px 10px;
        }

        .menu {
            margin: 0 12px;
            padding: 7px;
            background: rgba(255,255,255,.035);
            border-radius: 13px;
        }

        .menu a {
            color: #c3cce0;
            display: flex;
            align-items: center;
            gap: 13px;
            padding: 12px;
            margin-bottom: 3px;
            border-radius: 9px;
            font-size: 12px;
            font-weight: 600;
            transition: .25s;
        }

        .menu a:hover,
        .menu a.active {
            color: white;
            background: linear-gradient(100deg,#5145dc,#695cf0);
        }

        .menu i {
            font-size: 17px;
        }

        /* MAIN */
        .main {
            margin-left: 255px;
            min-height: 100vh;
        }

        /* TOPBAR */
        .topbar {
            height: 72px;
            background: rgba(255,255,255,.96);
            backdrop-filter: blur(15px);
            border-bottom: 1px solid #e4e8f1;
            padding: 0 30px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 900;
        }

        .topbar h6 {
            font-weight: 800;
            margin: 0;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 17px;
        }

        .notification {
            color: #68758d;
            font-size: 21px;
        }

        /* CONTENT */
        .main-content {
            padding: 30px;
            max-width: 1700px;
            margin: auto;
        }

        .stat-card,
        .content-card {
            background: white;
            border-radius: 15px;
            padding: 23px;
            box-shadow: 0 4px 15px rgba(0,0,0,.04);
            border: 1px solid #edf0f6;
        }

        .stat-card {
            height: 100%;
        }

        .stat-card h3 {
            font-size: 30px;
            font-weight: 800;
            margin-top: 10px;
            color: #26324b;
        }

        .content-card {
            margin-top: 25px;
            padding: 27px;
        }

        .form-label {
            font-weight: 600;
            font-size: 13px;
        }

        .form-control,
        .form-select {
            min-height: 43px;
            border-radius: 8px;
        }

        .table th {
            background: #212c48;
            color: white;
            white-space: nowrap;
            padding: 14px 10px;
        }

        .table td {
            vertical-align: middle;
            padding: 13px 10px;
        }

        .amount-preview {
            background: #eef5ff;
            border-radius: 10px;
            padding: 18px;
        }

        .btn-primary {
            background: #5145dc;
            border-color: #5145dc;
        }

        .btn-primary:hover {
            background: #4034c5;
            border-color: #4034c5;
        }

        .footer {
            text-align: center;
            color: #8993a8;
            font-size: 11px;
            padding: 25px 0 5px;
        }

        /* MOBILE */
        @media(max-width:768px) {
            .sidebar {
                width: 65px;
            }

            .brand {
                padding: 15px 10px;
                justify-content: center;
            }

            .brand h6,
            .brand small,
            .profile div:not(.avatar),
            .menu-title,
            .menu a span {
                display: none;
            }

            .profile {
                justify-content: center;
                padding: 14px 5px;
            }

            .menu {
                margin: 5px;
                padding: 3px;
            }

            .menu a {
                justify-content: center;
                padding: 13px 5px;
            }

            .main {
                margin-left: 65px;
            }

            .topbar {
                padding: 10px 13px;
                height: 65px;
            }

            .main-content {
                padding: 16px 12px;
            }

            .content-card {
                padding: 15px;
            }

            .stat-card {
                padding: 17px;
            }

            .topbar-right {
                gap: 9px;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <div class="brand">
        <div class="brand-icon">
            <i class="bi bi-mortarboard-fill"></i>
        </div>
        <div>
            <h6>ExamOra</h6>
            <small>The Future of Examinations</small>
        </div>
    </div>

    <!-- PROFILE -->
    <div class="profile">
        <div class="avatar user-avatar">A</div>
        <div>
            <strong class="username-display" style="font-size:13px;">
                ${empty sessionScope.username ? 'Admin' : sessionScope.username}
            </strong>
            <br>
            <small class="greeting-text">Welcome</small>
        </div>
    </div>

    <!-- FINANCE -->
    <div class="menu-title">FINANCE</div>

    <div class="menu">

        <a href="${pageContext.request.contextPath}/fees">
            <i class="bi bi-currency-rupee"></i>
            <span>Fees</span>
        </a>

        <a href="${pageContext.request.contextPath}/fee-plans">
            <i class="bi bi-wallet2"></i>
            <span>Fee Plans</span>
        </a>

        <a href="${pageContext.request.contextPath}/payroll" class="active">
            <i class="bi bi-credit-card"></i>
            <span>Payroll</span>
        </a>

        <a href="${pageContext.request.contextPath}/expenses">
            <i class="bi bi-graph-down"></i>
            <span>Expenses</span>
        </a>

    </div>

    <!-- MANAGEMENT -->
    <div class="menu-title">MANAGEMENT</div>

    <div class="menu">

        <a href="${pageContext.request.contextPath}/exams">
            <i class="bi bi-file-earmark-text"></i>
            <span>All Exams</span>
        </a>

        <a href="${pageContext.request.contextPath}/exams/drafts">
            <i class="bi bi-file-earmark"></i>
            <span>Draft Exams</span>
        </a>

        <a href="${pageContext.request.contextPath}/questionbank">
            <i class="bi bi-book"></i>
            <span>Question Bank</span>
        </a>

        <a href="${pageContext.request.contextPath}/analytics">
            <i class="bi bi-bar-chart"></i>
            <span>Reports</span>
        </a>

    </div>

</div>

<!-- MAIN -->
<div class="main">

    <!-- TOPBAR -->
    <div class="topbar">

        <h6>
            <i class="bi bi-grid-1x2-fill text-primary me-2"></i>
            ExamOra Admin Panel
        </h6>

        <div class="topbar-right">

            <a href="${pageContext.request.contextPath}/notifications">
                <i class="bi bi-bell notification"></i>
            </a>

            <div class="avatar user-avatar">A</div>

            <div class="d-none d-sm-block">
                <strong class="username-display" style="font-size:12px;">
                    ${empty sessionScope.username ? 'Admin' : sessionScope.username}
                </strong>
                <br>
                <small class="text-secondary">Administrator</small>
            </div>

        </div>

    </div>

    <!-- PAGE CONTENT -->
    <div class="main-content">

        <!-- HEADING -->
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <div>
                <h2 class="fw-bold mb-1">Payroll Management</h2>
                <p class="text-muted mb-0">
                    Manage employee salaries and monthly payments.
                </p>
            </div>

            <button class="btn btn-primary btn-lg"
                    onclick="document.getElementById('payrollForm').scrollIntoView({behavior:'smooth'})">
                <i class="bi bi-plus-circle"></i> Add Payroll
            </button>

        </div>

        <!-- MESSAGES -->
        <c:if test="${param.success == 'true'}">
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle"></i>
                Payroll record saved successfully.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${param.deleted == 'true'}">
            <div class="alert alert-success alert-dismissible fade show">
                Payroll record deleted successfully.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <!-- SUMMARY CARDS -->
        <div class="row g-3">

            <div class="col-md-4">
                <div class="stat-card">
                    <i class="bi bi-people fs-2 text-primary"></i>
                    <p class="text-muted mt-2 mb-0">Total Payroll Records</p>
                    <h3>${totalPayroll}</h3>
                </div>
            </div>

            <div class="col-md-4">
                <div class="stat-card">
                    <i class="bi bi-check-circle fs-2 text-success"></i>
                    <p class="text-muted mt-2 mb-0">Paid Records</p>
                    <h3>${paidCount}</h3>
                </div>
            </div>

            <div class="col-md-4">
                <div class="stat-card">
                    <i class="bi bi-clock-history fs-2 text-warning"></i>
                    <p class="text-muted mt-2 mb-0">Pending Records</p>
                    <h3>${pendingCount}</h3>
                </div>
            </div>

        </div>

        <!-- PAYROLL FORM -->
        <div class="content-card" id="payrollForm">

            <h4 class="fw-bold mb-4">
                <i class="bi bi-cash-stack text-primary"></i>

                <c:choose>
                    <c:when test="${not empty payroll.id}">
                        Update Payroll
                    </c:when>
                    <c:otherwise>
                        Add New Payroll
                    </c:otherwise>
                </c:choose>
            </h4>

            <form action="${pageContext.request.contextPath}/payroll/save"
                  method="post">

                <input type="hidden" name="id" value="${payroll.id}">

                <h6 class="text-primary fw-bold mb-3">Employee Information</h6>

                <div class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">Employee Code *</label>
                        <input type="text" name="employeeCode"
                               class="form-control"
                               value="${payroll.employeeCode}" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Employee Name *</label>
                        <input type="text" name="employeeName"
                               class="form-control"
                               value="${payroll.employeeName}" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Designation</label>
                        <input type="text" name="designation"
                               class="form-control"
                               value="${payroll.designation}"
                               placeholder="Java Faculty">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Department</label>
                        <select name="department" class="form-select">
                            <option value="">Select Department</option>
                            <option value="Teaching" ${payroll.department == 'Teaching' ? 'selected' : ''}>Teaching</option>
                            <option value="Development" ${payroll.department == 'Development' ? 'selected' : ''}>Development</option>
                            <option value="Administration" ${payroll.department == 'Administration' ? 'selected' : ''}>Administration</option>
                            <option value="Accounts" ${payroll.department == 'Accounts' ? 'selected' : ''}>Accounts</option>
                            <option value="HR" ${payroll.department == 'HR' ? 'selected' : ''}>HR</option>
                        </select>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Payroll Month *</label>
                        <select name="payrollMonth" class="form-select" required>
                            <option value="">Select Month</option>
                            <c:forEach items="${['January','February','March','April','May','June','July','August','September','October','November','December']}" var="m">
                                <option value="${m}" ${payroll.payrollMonth == m ? 'selected' : ''}>${m}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Payroll Year *</label>
                        <input type="number" name="payrollYear"
                               class="form-control" min="2000" max="2100"
                               value="${payroll.payrollYear}" required>
                    </div>

                </div>

                <hr class="my-4">

                <h6 class="text-primary fw-bold mb-3">Earnings / Allowances</h6>

                <div class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">Basic Salary (₹) *</label>
                        <input type="number" step="0.01" min="0"
                               name="basicSalary" id="basicSalary"
                               class="form-control salary-input"
                               value="${payroll.basicSalary}" required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">HRA (₹)</label>
                        <input type="number" step="0.01" min="0"
                               name="hra" id="hra"
                               class="form-control salary-input"
                               value="${payroll.hra}">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">DA (₹)</label>
                        <input type="number" step="0.01" min="0"
                               name="da" id="da"
                               class="form-control salary-input"
                               value="${payroll.da}">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Bonus (₹)</label>
                        <input type="number" step="0.01" min="0"
                               name="bonus" id="bonus"
                               class="form-control salary-input"
                               value="${payroll.bonus}">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Other Allowances (₹)</label>
                        <input type="number" step="0.01" min="0"
                               name="otherAllowance" id="otherAllowance"
                               class="form-control salary-input"
                               value="${payroll.otherAllowance}">
                    </div>

                </div>

                <hr class="my-4">

                <h6 class="text-primary fw-bold mb-3">Deductions</h6>

                <div class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">PF (₹)</label>
                        <input type="number" step="0.01" min="0"
                               name="pf" id="pf"
                               class="form-control salary-input"
                               value="${payroll.pf}">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Tax (₹)</label>
                        <input type="number" step="0.01" min="0"
                               name="tax" id="tax"
                               class="form-control salary-input"
                               value="${payroll.tax}">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Other Deductions (₹)</label>
                        <input type="number" step="0.01" min="0"
                               name="otherDeduction" id="otherDeduction"
                               class="form-control salary-input"
                               value="${payroll.otherDeduction}">
                    </div>

                </div>

                <!-- SALARY CALCULATION -->
                <div class="amount-preview mt-4">
                    <div class="row g-3">

                        <div class="col-md-4">
                            <small class="text-muted">Gross Salary</small>
                            <h4 id="grossPreview">₹0.00</h4>
                        </div>

                        <div class="col-md-4">
                            <small class="text-muted">Total Deductions</small>
                            <h4 id="deductionPreview">₹0.00</h4>
                        </div>

                        <div class="col-md-4">
                            <small class="text-muted">Net Salary</small>
                            <h4 class="text-success fw-bold" id="netPreview">₹0.00</h4>
                        </div>

                    </div>
                </div>

                <hr class="my-4">

                <h6 class="text-primary fw-bold mb-3">Payment Details</h6>

                <div class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">Payment Date</label>
                        <input type="date" name="paymentDate"
                               class="form-control"
                               value="${payroll.paymentDate}">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Payment Mode</label>
                        <select name="paymentMode" class="form-select">
                            <option value="">Select Mode</option>
                            <option value="Bank Transfer" ${payroll.paymentMode == 'Bank Transfer' ? 'selected' : ''}>Bank Transfer</option>
                            <option value="UPI" ${payroll.paymentMode == 'UPI' ? 'selected' : ''}>UPI</option>
                            <option value="Cash" ${payroll.paymentMode == 'Cash' ? 'selected' : ''}>Cash</option>
                            <option value="Cheque" ${payroll.paymentMode == 'Cheque' ? 'selected' : ''}>Cheque</option>
                        </select>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Payment Status</label>
                        <select name="status" class="form-select">
                            <option value="PENDING" ${payroll.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                            <option value="PAID" ${payroll.status == 'PAID' ? 'selected' : ''}>Paid</option>
                            <option value="ON_HOLD" ${payroll.status == 'ON_HOLD' ? 'selected' : ''}>On Hold</option>
                        </select>
                    </div>

                    <div class="col-12">
                        <label class="form-label">Remarks</label>
                        <textarea name="remarks" class="form-control"
                                  rows="2">${payroll.remarks}</textarea>
                    </div>

                </div>

                <div class="mt-4 d-flex gap-2 flex-wrap">

                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-save"></i> Save Payroll
                    </button>

                    <a href="${pageContext.request.contextPath}/payroll"
                       class="btn btn-secondary">
                        Reset
                    </a>

                </div>

            </form>

        </div>

        <!-- PAYROLL RECORDS -->
        <div class="content-card">

            <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">

                <h4 class="fw-bold mb-0">Payroll Records</h4>

                <form action="${pageContext.request.contextPath}/payroll/search"
                      method="get" class="d-flex gap-2">

                    <input type="text" name="keyword"
                           class="form-control"
                           placeholder="Search employee, code or month..."
                           value="${searchKeyword}">

                    <button class="btn btn-primary" type="submit">
                        <i class="bi bi-search"></i>
                    </button>

                    <a href="${pageContext.request.contextPath}/payroll"
                       class="btn btn-outline-secondary">Reset</a>

                </form>

            </div>

            <div class="table-responsive">

                <table class="table table-bordered table-hover align-middle">

                    <thead>
                        <tr>
                            <th>Employee</th>
                            <th>Department</th>
                            <th>Month</th>
                            <th>Basic</th>
                            <th>Gross</th>
                            <th>Deductions</th>
                            <th>Net Salary</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach items="${payrollList}" var="p">

                            <tr>

                                <td>
                                    <strong>${p.employeeName}</strong><br>
                                    <small class="text-muted">${p.employeeCode}</small>
                                </td>

                                <td>${p.department}</td>

                                <td>${p.payrollMonth} ${p.payrollYear}</td>

                                <td>₹<fmt:formatNumber value="${p.basicSalary}" minFractionDigits="2"/></td>

                                <td>₹<fmt:formatNumber value="${p.grossSalary}" minFractionDigits="2"/></td>

                                <td>₹<fmt:formatNumber value="${p.totalDeduction}" minFractionDigits="2"/></td>

                                <td class="fw-bold text-success">
                                    ₹<fmt:formatNumber value="${p.netSalary}" minFractionDigits="2"/>
                                </td>

                                <td>
                                    <c:choose>

                                        <c:when test="${p.status == 'PAID'}">
                                            <span class="badge bg-success">Paid</span>
                                        </c:when>

                                        <c:when test="${p.status == 'ON_HOLD'}">
                                            <span class="badge bg-danger">On Hold</span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="badge bg-warning text-dark">Pending</span>
                                        </c:otherwise>

                                    </c:choose>
                                </td>

                                <td>

                                    <a href="${pageContext.request.contextPath}/payroll/edit/${p.id}"
                                       class="btn btn-sm btn-outline-primary"
                                       title="Edit">
                                        <i class="bi bi-pencil"></i>
                                    </a>

                                    <a href="${pageContext.request.contextPath}/payroll/delete/${p.id}"
                                       class="btn btn-sm btn-outline-danger"
                                       onclick="return confirm('Delete this payroll record?')"
                                       title="Delete">
                                        <i class="bi bi-trash"></i>
                                    </a>

                                    <button type="button"
                                            class="btn btn-sm btn-outline-dark"
                                            onclick="printSalarySlip(this)"
                                            data-name="${p.employeeName}"
                                            data-code="${p.employeeCode}"
                                            data-designation="${p.designation}"
                                            data-department="${p.department}"
                                            data-month="${p.payrollMonth}"
                                            data-year="${p.payrollYear}"
                                            data-basic="${p.basicSalary}"
                                            data-gross="${p.grossSalary}"
                                            data-deductions="${p.totalDeduction}"
                                            data-net="${p.netSalary}"
                                            data-status="${p.status}">
                                        <i class="bi bi-printer"></i>
                                    </button>

                                </td>

                            </tr>

                        </c:forEach>

                        <c:if test="${empty payrollList}">
                            <tr>
                                <td colspan="9"
                                    class="text-center text-muted py-4">
                                    <i class="bi bi-inbox fs-2 d-block mb-2"></i>
                                    No payroll records found.
                                </td>
                            </tr>
                        </c:if>

                    </tbody>

                </table>

            </div>

        </div>

        <!-- FOOTER -->
        <div class="footer">
            © 2026 ExamOra. All Rights Reserved. | Payroll Management
        </div>

    </div>

</div>

<!-- JAVASCRIPT -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>

    // DYNAMIC USER PROFILE
    function updateUserProfile() {

        const usernameElement = document.querySelector('.username-display');

        let username = usernameElement
            ? usernameElement.textContent.trim()
            : 'Admin';

        if (!username) {
            username = 'Admin';
        }

        const firstLetter = username.charAt(0).toUpperCase();

        document.querySelectorAll('.user-avatar').forEach(function(avatar) {
            avatar.textContent = firstLetter;
        });

        const hour = new Date().getHours();

        let greeting;

        if (hour >= 5 && hour < 12) {
            greeting = 'Good morning ☀️';
        } else if (hour >= 12 && hour < 17) {
            greeting = 'Good afternoon 🌤️';
        } else if (hour >= 17 && hour < 21) {
            greeting = 'Good evening 🌆';
        } else {
            greeting = 'Good night 🌙';
        }

        document.querySelectorAll('.greeting-text').forEach(function(element) {
            element.textContent = greeting;
        });
    }

    updateUserProfile();


    // SALARY CALCULATION
    function amount(id) {
        const element = document.getElementById(id);

        if (!element) return 0;

        const value = parseFloat(element.value);

        return Number.isFinite(value) ? value : 0;
    }

    function updateSalary() {

        const gross =
            amount("basicSalary") +
            amount("hra") +
            amount("da") +
            amount("bonus") +
            amount("otherAllowance");

        const deductions =
            amount("pf") +
            amount("tax") +
            amount("otherDeduction");

        const net = gross - deductions;

        document.getElementById("grossPreview").innerText =
            "₹" + gross.toFixed(2);

        document.getElementById("deductionPreview").innerText =
            "₹" + deductions.toFixed(2);

        document.getElementById("netPreview").innerText =
            "₹" + net.toFixed(2);
    }

    document.querySelectorAll(".salary-input").forEach(input => {
        input.addEventListener("input", updateSalary);
    });

    updateSalary();


    // PRINT SALARY SLIP
    function printSalarySlip(button) {

        const d = button.dataset;

        const money = value =>
            "₹" + (Number(value) || 0).toFixed(2);

        const slip = `
            <html>
            <head>
                <title>Salary Slip</title>
                <style>
                    body {
                        font-family: Arial;
                        padding: 30px;
                    }

                    h2, p {
                        text-align: center;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        margin-top: 25px;
                    }

                    td, th {
                        border: 1px solid #ccc;
                        padding: 12px;
                        text-align: left;
                    }

                    .net {
                        font-weight: bold;
                        font-size: 18px;
                    }
                </style>
            </head>

            <body>

                <h2>ExamOra</h2>
                <p>Employee Salary Slip</p>

                <hr>

                <p>
                    <b>Employee:</b> ${escapeHtml(d.name)}
                    &nbsp;
                    <b>Code:</b> ${escapeHtml(d.code)}
                </p>

                <p>
                    <b>Designation:</b> ${escapeHtml(d.designation)}
                    &nbsp;
                    <b>Department:</b> ${escapeHtml(d.department)}
                </p>

                <p>
                    <b>Salary Month:</b>
                    ${escapeHtml(d.month)} ${escapeHtml(d.year)}
                </p>

                <table>
                    <tr>
                        <th>Description</th>
                        <th>Amount</th>
                    </tr>

                    <tr>
                        <td>Basic Salary</td>
                        <td>${money(d.basic)}</td>
                    </tr>

                    <tr>
                        <td>Gross Salary</td>
                        <td>${money(d.gross)}</td>
                    </tr>

                    <tr>
                        <td>Total Deductions</td>
                        <td>${money(d.deductions)}</td>
                    </tr>

                    <tr class="net">
                        <td>Net Salary</td>
                        <td>${money(d.net)}</td>
                    </tr>

                    <tr>
                        <td>Payment Status</td>
                        <td>${escapeHtml(d.status)}</td>
                    </tr>
                </table>

                <p style="margin-top:40px">
                    Authorized Signature: __________________
                </p>

            </body>
            </html>
        `;

        const win = window.open("", "_blank");

        if (!win) {
            alert("Please allow pop-ups to print the salary slip.");
            return;
        }

        win.document.write(slip);
        win.document.close();
        win.focus();
        win.print();
    }


    // HTML ESCAPE
    function escapeHtml(value) {

        return String(value || "").replace(/[&<>"']/g, char => ({
            "&": "&amp;",
            "<": "&lt;",
            ">": "&gt;",
            '"': "&quot;",
            "'": "&#39;"
        })[char]);
    }

</script>

</body>
</html>
```