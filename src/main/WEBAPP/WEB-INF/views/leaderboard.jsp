
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Student Leaderboard | ExamOra</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #f4f6fb;
    font-family: Arial, sans-serif;
    color: #263248;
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
    padding: 22px 15px;
    overflow-y: auto;
    z-index: 1000;
    box-shadow: 4px 0 15px rgba(0,0,0,.08);
}

.brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 5px 10px 25px;
    border-bottom: 1px solid rgba(255,255,255,.12);
    margin-bottom: 22px;
}

.brand-icon {
    width: 43px;
    height: 43px;
    border-radius: 12px;
    background: linear-gradient(135deg,#6256dc,#2878f0);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 22px;
    flex-shrink: 0;
}

.brand h4 {
    font-size: 21px;
    margin: 0;
    font-weight: 700;
}

.brand small {
    color: #aebbd5;
    font-size: 11px;
}

.profile {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    background: rgba(255,255,255,.08);
    border-radius: 12px;
    margin-bottom: 25px;
}

.profile-avatar {
    width: 38px;
    height: 38px;
    border-radius: 50%;
    background: #6256dc;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    flex-shrink: 0;
}

.profile strong {
    display: block;
    font-size: 13px;
}

.profile small {
    color: #aebbd5;
    font-size: 11px;
}

.menu-title {
    color: #8494b4;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 1.2px;
    padding: 10px 12px;
    text-transform: uppercase;
}

.sidebar a {
    display: flex;
    align-items: center;
    gap: 13px;
    color: #cbd5e8;
    text-decoration: none;
    padding: 12px 14px;
    margin-bottom: 5px;
    border-radius: 9px;
    font-size: 13px;
    transition: .25s;
}

.sidebar a i {
    font-size: 17px;
    width: 20px;
    flex-shrink: 0;
}

.sidebar a:hover,
.sidebar a.active {
    background: linear-gradient(120deg,#5145dc,#2878f0);
    color: white;
}

/* MAIN CONTENT */

.main-content {
    margin-left: 255px;
    padding: 30px;
    min-height: 100vh;
}

.page-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.page-header h3 {
    font-weight: 700;
    margin-bottom: 5px;
    color: #263248;
}

.page-header p {
    color: #7b8496;
    font-size: 13px;
    margin: 0;
}

.dashboard-btn {
    background: linear-gradient(120deg,#5145dc,#2878f0);
    color: white;
    text-decoration: none;
    padding: 11px 18px;
    border-radius: 9px;
    font-size: 13px;
    font-weight: 600;
    transition: .2s;
}

.dashboard-btn:hover {
    color: white;
    opacity: .9;
    transform: translateY(-2px);
}

/* LEADERBOARD CARD */

.leaderboard-card {
    background: white;
    border: none;
    border-radius: 15px;
    padding: 25px;
    box-shadow: 0 8px 30px rgba(31,45,80,.07);
}

.card-heading {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 22px;
}

.card-heading-icon {
    width: 45px;
    height: 45px;
    background: #fff4d8;
    color: #e3a008;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 22px;
}

.card-heading h5 {
    font-weight: 700;
    margin: 0;
}

.card-heading small {
    color: #8992a3;
    font-size: 12px;
}

/* TABLE */

.table {
    vertical-align: middle;
    font-size: 13px;
}

.table thead th {
    background: #172544;
    color: white;
    padding: 15px 12px;
    font-weight: 600;
    white-space: nowrap;
}

.table tbody td {
    padding: 15px 12px;
    color: #475467;
}

.table tbody tr:hover {
    background: #f5f7ff;
}

.rank-number {
    font-weight: 700;
    color: #263248;
}

.student-name {
    font-weight: 600;
    color: #263248;
}

.marks-badge {
    background: #eef2ff;
    color: #5145dc;
    padding: 6px 12px;
    border-radius: 20px;
    font-weight: 600;
}

.percentage-badge {
    background: #e8f8ef;
    color: #198754;
    padding: 6px 12px;
    border-radius: 20px;
    font-weight: 700;
}

.empty-message {
    padding: 35px !important;
    color: #8992a3 !important;
}

/* RESPONSIVE */

@media(max-width: 900px) {

    .sidebar {
        width: 65px;
        padding: 15px 8px;
    }

    .brand {
        justify-content: center;
        padding: 5px 0 20px;
    }

    .brand h4,
    .brand small,
    .profile div:last-child,
    .menu-title,
    .sidebar a span {
        display: none;
    }

    .profile {
        justify-content: center;
        padding: 8px 0;
    }

    .sidebar a {
        justify-content: center;
        padding: 13px 5px;
    }

    .sidebar a i {
        width: auto;
        font-size: 19px;
    }

    .main-content {
        margin-left: 65px;
        padding: 20px 15px;
    }
}

@media(max-width: 576px) {

    .main-content {
        padding: 15px 10px;
    }

    .leaderboard-card {
        padding: 15px;
    }

    .page-header h3 {
        font-size: 21px;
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

        <div class="profile-avatar">A</div>

        <div>
            <strong>${empty sessionScope.username ? 'Admin' : sessionScope.username}</strong>
            <small>Administrator</small>
        </div>

    </div>

    <!-- ACADEMIC -->

    <div class="menu-title">Academic</div>

    <a href="${pageContext.request.contextPath}/dashboard">
        <i class="bi bi-grid"></i>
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

    <!-- FINANCE -->

    <div class="menu-title">Finance</div>

    <a href="${pageContext.request.contextPath}/fees">
        <i class="bi bi-wallet2"></i>
        <span>Fees</span>
    </a>

    <a href="${pageContext.request.contextPath}/fee-plans">
        <i class="bi bi-card-list"></i>
        <span>Fee Plans</span>
    </a>

    <a href="${pageContext.request.contextPath}/payroll">
        <i class="bi bi-cash-stack"></i>
        <span>Payroll</span>
    </a>

    <a href="${pageContext.request.contextPath}/expenses">
        <i class="bi bi-receipt"></i>
        <span>Expenses</span>
    </a>

    <!-- MANAGEMENT -->

    <div class="menu-title">Management</div>

    <a href="${pageContext.request.contextPath}/exams">
        <i class="bi bi-file-earmark-text"></i>
        <span>Examinations</span>
    </a>

    <a href="${pageContext.request.contextPath}/questionbank">
        <i class="bi bi-journal-bookmark"></i>
        <span>Question Bank</span>
    </a>

    <a href="${pageContext.request.contextPath}/reports">
        <i class="bi bi-bar-chart"></i>
        <span>Reports</span>
    </a>

    <!-- STUDENT PERFORMANCE -->

    <a href="${pageContext.request.contextPath}/leaderboard" class="active">
        <i class="bi bi-trophy"></i>
        <span>Leaderboard</span>
    </a>

</aside>

<!-- ================= MAIN CONTENT ================= -->

<main class="main-content">

    <!-- PAGE HEADER -->

    <div class="page-header">

        <div>
            <h3>
                <i class="bi bi-trophy-fill text-warning me-2"></i>
                Student Leaderboard
            </h3>

            <p>Track and recognize your top performing students.</p>
        </div>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="dashboard-btn">

            <i class="bi bi-grid me-2"></i>
            Back to Dashboard

        </a>

    </div>

    <!-- LEADERBOARD CARD -->

    <div class="card leaderboard-card">

        <div class="card-heading">

            <div class="card-heading-icon">
                <i class="bi bi-award-fill"></i>
            </div>

            <div>
                <h5>Top Performing Students</h5>
                <small>Student examination performance and rankings</small>
            </div>

        </div>

        <div class="table-responsive">

            <table class="table table-hover text-center">

                <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Student Name</th>
                        <th>Enrollment Number</th>
                        <th>Exam</th>
                        <th>Marks</th>
                        <th>Percentage</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="student"
                               items="${students}"
                               varStatus="status">

                        <tr>

                            <!-- RANK -->

                            <td class="rank-number">

                                <c:choose>

                                    <c:when test="${status.count == 1}">
                                        <i class="bi bi-trophy-fill text-warning fs-5"></i>
                                    </c:when>

                                    <c:when test="${status.count == 2}">
                                        <i class="bi bi-trophy-fill text-secondary fs-5"></i>
                                    </c:when>

                                    <c:when test="${status.count == 3}">
                                        <i class="bi bi-trophy-fill text-danger fs-5"></i>
                                    </c:when>

                                </c:choose>

                                ${status.count}

                            </td>

                            <!-- STUDENT NAME -->

                            <td class="student-name">
                                ${student.studentName}
                            </td>

                            <!-- ENROLLMENT NUMBER -->

                            <td>
                                ${student.enrollmentNumber}
                            </td>

                            <!-- EXAM -->

                            <td>
                                ${student.examName}
                            </td>

                            <!-- MARKS -->

                            <td>
                                <span class="marks-badge">
                                    ${student.obtainedMarks}/${student.totalMarks}
                                </span>
                            </td>

                            <!-- PERCENTAGE -->

                            <td>

                                <span class="percentage-badge">

                                    <fmt:formatNumber
                                        value="${student.percentage}"
                                        maxFractionDigits="2"/>%

                                </span>

                            </td>

                        </tr>

                    </c:forEach>

                    <!-- EMPTY DATA -->

                    <c:if test="${empty students}">

                        <tr>
                            <td colspan="6" class="empty-message">

                                <i class="bi bi-inbox fs-2 d-block mb-2"></i>

                                No student marks available.

                            </td>
                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>

    </div>

    <!-- FOOTER -->

    <p class="text-center text-secondary small mt-4">

        <i class="bi bi-shield-check text-success"></i>

        ExamOra — Examination Management System

    </p>

</main>

</body>
</html>
