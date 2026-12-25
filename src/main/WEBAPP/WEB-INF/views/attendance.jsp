
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Attendance Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f3f5fb;
            font-family: Arial, sans-serif;
            color: #26324b;
        }

        /* ================= SIDEBAR ================= */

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

        /* ================= MAIN CONTENT ================= */

        .main {
            margin-left: 255px;
            padding: 30px;
            min-height: 100vh;
        }

        .card {
            border: 0;
            border-radius: 16px;
            box-shadow: 0 5px 20px #26324b0d;
        }

        .stat {
            padding: 23px;
            background: white;
            border-radius: 15px;
            min-height: 140px;
            box-shadow: 0 5px 20px #26324b0d;
        }

        .stat i {
            font-size: 27px;
            color: #6554df;
        }

        .stat h3 {
            font-weight: 800;
            margin-top: 12px;
            color: #5145dc;
        }

        .page-title {
            font-weight: 800;
        }

        .section-title {
            font-weight: 700;
            margin-bottom: 20px;
        }

        .btn-primary {
            background: #5145dc;
            border: 0;
        }

        .btn-primary:hover {
            background: #4034bd;
        }

        .form-control,
        .form-select {
            padding: 11px;
            border-radius: 9px;
        }

        .table th {
            background: #212529;
            color: white;
            white-space: nowrap;
        }

        .status-badge {
            padding: 7px 12px;
            border-radius: 7px;
            font-size: 12px;
        }

        /* ================= RESPONSIVE ================= */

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

            .brand-icon {
                width: 42px;
                height: 42px;
                flex-shrink: 0;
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

            .main {
                margin-left: 65px;
                padding: 15px;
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

    <!-- ACADEMIC MENU -->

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

        <a href="${pageContext.request.contextPath}/attendance" class="active">
            <i class="bi bi-calendar-check"></i>
            <span>Attendance</span>
        </a>

    </nav>

    <!-- FINANCE MENU -->

    <div class="menu-title">FINANCE</div>

    <nav class="menu">

        <a href="${pageContext.request.contextPath}/fees">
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

    <!-- MANAGEMENT MENU -->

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

<div class="main">

    <!-- PAGE HEADER -->

    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">

        <div>
            <h2 class="page-title">Attendance Management</h2>

            <p class="text-secondary">
                Add, update, delete and manage student attendance.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn btn-primary">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>

    </div>


    <!-- SUCCESS MESSAGE -->

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">
            <c:out value="${success}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>


    <!-- ERROR MESSAGE -->

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show">
            <c:out value="${error}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>


    <!-- ATTENDANCE STATISTICS -->

    <c:set var="totalStudentsCount" value="0"/>
    <c:set var="presentTotal" value="0"/>
    <c:set var="absentTotal" value="0"/>
    <c:set var="lateTotal" value="0"/>

    <c:forEach items="${students}" var="s">
        <c:set var="totalStudentsCount"
               value="${totalStudentsCount + 1}"/>
    </c:forEach>

    <c:forEach items="${attendanceList}" var="a">

        <c:if test="${a.status == 'PRESENT'}">
            <c:set var="presentTotal"
                   value="${presentTotal + 1}"/>
        </c:if>

        <c:if test="${a.status == 'ABSENT'}">
            <c:set var="absentTotal"
                   value="${absentTotal + 1}"/>
        </c:if>

        <c:if test="${a.status == 'LATE'}">
            <c:set var="lateTotal"
                   value="${lateTotal + 1}"/>
        </c:if>

    </c:forEach>

    <c:set var="percentage" value="0"/>

    <c:if test="${not empty attendanceList}">
        <c:set var="percentage"
               value="${presentTotal * 100 / attendanceList.size()}"/>
    </c:if>


    <div class="row g-3 mb-4">

        <div class="col-md-3">
            <div class="stat">
                <i class="bi bi-people"></i>
                <h3>${totalStudentsCount}</h3>
                <span>Total Students</span>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat">
                <i class="bi bi-check-circle text-success"></i>
                <h3>${presentTotal}</h3>
                <span>Present</span>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat">
                <i class="bi bi-x-circle text-danger"></i>
                <h3>${absentTotal}</h3>
                <span>Absent</span>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat">
                <i class="bi bi-percent text-warning"></i>
                <h3>${percentage}%</h3>
                <span>Attendance Percentage</span>
            </div>
        </div>

    </div>


    <!-- ADD / UPDATE ATTENDANCE FORM -->

    <div class="card p-4 mb-4">

        <h4 class="section-title">
            <i class="bi bi-plus-circle text-primary"></i>

            <c:choose>
                <c:when test="${not empty attendance.id}">
                    Update Attendance
                </c:when>
                <c:otherwise>
                    Add New Attendance
                </c:otherwise>
            </c:choose>
        </h4>

        <c:choose>
            <c:when test="${not empty attendance.id}">
                <form action="${pageContext.request.contextPath}/attendance/update/${attendance.id}"
                      method="post">
            </c:when>

            <c:otherwise>
                <form action="${pageContext.request.contextPath}/attendance/save"
                      method="post">
            </c:otherwise>
        </c:choose>

            <div class="row g-3">

                <!-- STUDENT -->

                <div class="col-md-4">
                    <label class="form-label fw-bold">Student</label>

                    <select name="studentId" class="form-select" required>
                        <option value="">Select Student</option>

                        <c:forEach items="${students}" var="s">
                            <option value="${s.id}"
                                <c:if test="${not empty attendance.student and attendance.student.id == s.id}">
                                    selected
                                </c:if>>
                                <c:out value="${s.studentName}"/>
                            </option>
                        </c:forEach>

                    </select>
                </div>


                <!-- BATCH -->

                <div class="col-md-4">
                    <label class="form-label fw-bold">Batch</label>

                    <select name="batchId" class="form-select" required>
                        <option value="">Select Batch</option>

                        <c:forEach items="${batches}" var="b">
                            <option value="${b.id}"
                                <c:if test="${not empty attendance.batch and attendance.batch.id == b.id}">
                                    selected
                                </c:if>>
                                <c:out value="${b.batchName}"/>
                            </option>
                        </c:forEach>

                    </select>
                </div>


                <!-- DATE -->

                <div class="col-md-4">
                    <label class="form-label fw-bold">Attendance Date</label>

                    <input type="date"
                           name="attendanceDate"
                           class="form-control"
                           value="${attendance.attendanceDate}"
                           required>
                </div>


                <!-- STATUS -->

                <div class="col-md-6">
                    <label class="form-label fw-bold">Status</label>

                    <select name="status" class="form-select" required>
                        <option value="">Select Status</option>

                        <option value="PRESENT"
                            <c:if test="${attendance.status == 'PRESENT'}">selected</c:if>>
                            Present
                        </option>

                        <option value="ABSENT"
                            <c:if test="${attendance.status == 'ABSENT'}">selected</c:if>>
                            Absent
                        </option>

                        <option value="LATE"
                            <c:if test="${attendance.status == 'LATE'}">selected</c:if>>
                            Late
                        </option>

                    </select>
                </div>


                <!-- REMARKS -->

                <div class="col-md-6">
                    <label class="form-label fw-bold">Remarks</label>

                    <input type="text"
                           name="remarks"
                           class="form-control"
                           value="${attendance.remarks}"
                           placeholder="Enter remarks">
                </div>


                <!-- BUTTONS -->

                <div class="col-12">

                    <button type="submit" class="btn btn-primary px-4">

                        <c:choose>
                            <c:when test="${not empty attendance.id}">
                                <i class="bi bi-pencil-square"></i>
                                Update Attendance
                            </c:when>

                            <c:otherwise>
                                <i class="bi bi-plus-circle"></i>
                                Add Attendance
                            </c:otherwise>
                        </c:choose>

                    </button>

                    <button type="reset" class="btn btn-secondary px-4">
                        Clear
                    </button>

                    <c:if test="${not empty attendance.id}">
                        <a href="${pageContext.request.contextPath}/attendance"
                           class="btn btn-outline-secondary">
                            Cancel
                        </a>
                    </c:if>

                </div>

            </div>

        </form>

    </div>


    <!-- ATTENDANCE RECORDS -->

    <div class="card p-4">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">

            <h4 class="section-title mb-0">
                Attendance Records
            </h4>

            <span class="badge bg-primary">
                Database Records
            </span>

        </div>


        <!-- SEARCH FORM -->

        <form action="${pageContext.request.contextPath}/attendance/search"
              method="get"
              class="row g-3 mb-4">

            <div class="col-md-5">
                <input type="date"
                       name="date"
                       class="form-control"
                       value="${param.date}">
            </div>

            <div class="col-md-5">
                <select name="status" class="form-select">

                    <option value="">All Status</option>

                    <option value="PRESENT"
                        <c:if test="${param.status == 'PRESENT'}">selected</c:if>>
                        Present
                    </option>

                    <option value="ABSENT"
                        <c:if test="${param.status == 'ABSENT'}">selected</c:if>>
                        Absent
                    </option>

                    <option value="LATE"
                        <c:if test="${param.status == 'LATE'}">selected</c:if>>
                        Late
                    </option>

                </select>
            </div>

            <div class="col-md-2">
                <button type="submit" class="btn btn-primary w-100">
                    <i class="bi bi-search"></i> Search
                </button>
            </div>

        </form>


        <!-- RECORD TABLE -->

        <div class="table-responsive">

            <table class="table table-bordered table-hover align-middle">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student</th>
                        <th>Batch</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th>Remarks</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach items="${attendanceList}" var="a">

                        <tr>

                            <td>
                                <c:out value="${a.id}"/>
                            </td>

                            <td>
                                <c:out value="${a.student.studentName}"/>
                            </td>

                            <td>
                                <c:out value="${a.batch.batchName}"/>
                            </td>

                            <td>
                                <c:out value="${a.attendanceDate}"/>
                            </td>

                            <td>

                                <c:choose>

                                    <c:when test="${a.status == 'PRESENT'}">
                                        <span class="badge bg-success status-badge">
                                            Present
                                        </span>
                                    </c:when>

                                    <c:when test="${a.status == 'ABSENT'}">
                                        <span class="badge bg-danger status-badge">
                                            Absent
                                        </span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark status-badge">
                                            <c:out value="${a.status}"/>
                                        </span>
                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <td>
                                <c:out value="${a.remarks}"/>
                            </td>

                            <td>

                                <div class="d-flex gap-2">

                                    <!-- EDIT -->

                                    <a href="${pageContext.request.contextPath}/attendance/edit/${a.id}"
                                       class="btn btn-sm btn-warning">
                                        <i class="bi bi-pencil-square"></i>
                                    </a>

                                    <!-- DELETE -->

                                    <form action="${pageContext.request.contextPath}/attendance/delete/${a.id}"
                                          method="post"
                                          onsubmit="return confirm('Are you sure you want to delete this attendance record?');">

                                        <button type="submit"
                                                class="btn btn-sm btn-danger">
                                            <i class="bi bi-trash"></i>
                                        </button>

                                    </form>

                                </div>

                            </td>

                        </tr>

                    </c:forEach>


                    <!-- EMPTY RECORDS -->

                    <c:if test="${empty attendanceList}">
                        <tr>
                            <td colspan="7"
                                class="text-center text-secondary py-4">

                                <i class="bi bi-inbox fs-3 d-block mb-2"></i>

                                No attendance records available.

                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

        </div>

    </div>


    <!-- FOOTER -->

    <div class="text-center text-secondary mt-4">
        © 2026 ExamOra. All Rights Reserved.
    </div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
