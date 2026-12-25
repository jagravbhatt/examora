
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>ExamOra - All Exams</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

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
            color: #252b3b;
        }

        /* SIDEBAR */
        .sidebar {
            width: 255px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: linear-gradient(180deg, #101a35 0%, #1b2b4d 100%);
            color: white;
            padding: 24px 15px;
            overflow-y: auto;
            z-index: 1000;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 0 10px 25px;
            border-bottom: 1px solid rgba(255,255,255,.12);
        }

        .brand-icon {
            width: 43px;
            height: 43px;
            border-radius: 12px;
            background: #5145dc;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
        }

        .brand h4 {
            font-size: 21px;
            font-weight: 700;
            margin: 0;
        }

        .brand small {
            color: #aab6d0;
            font-size: 11px;
        }

        .profile {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 22px 10px;
            border-bottom: 1px solid rgba(255,255,255,.12);
            margin-bottom: 20px;
        }

        .profile-avatar {
            width: 39px;
            height: 39px;
            border-radius: 50%;
            background: #5145dc;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .profile-name {
            font-size: 14px;
            font-weight: 600;
        }

        .profile-role {
            color: #aab6d0;
            font-size: 11px;
        }

        .menu-heading {
            color: #8998b8;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 1.3px;
            padding: 12px 12px 8px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 13px;
            color: #c4cee0;
            text-decoration: none;
            padding: 12px 13px;
            margin: 4px 0;
            border-radius: 9px;
            font-size: 13px;
            transition: .25s;
        }

        .sidebar a i {
            font-size: 17px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #5145dc;
            color: white;
        }

        /* MAIN CONTENT */
        .main-content {
            margin-left: 255px;
            padding: 30px;
            min-height: 100vh;
        }

        .page-title {
            font-size: 27px;
            font-weight: 700;
        }

        .page-subtitle {
            color: #8b93a5;
            font-size: 14px;
        }

        .exam-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 3px 15px rgba(0,0,0,.05);
        }

        .create-btn {
            background: #5145dc;
            color: white;
            border: none;
            padding: 11px 18px;
            border-radius: 9px;
            text-decoration: none;
            font-weight: 600;
            transition: .2s;
        }

        .create-btn:hover {
            background: #4034bd;
            color: white;
        }

        .table {
            border-collapse: separate;
            border-spacing: 0;
        }

        .table thead th {
            background: #202b45;
            color: white;
            padding: 16px;
            font-size: 13px;
            white-space: nowrap;
        }

        .table thead th:first-child {
            border-radius: 8px 0 0 0;
        }

        .table thead th:last-child {
            border-radius: 0 8px 0 0;
        }

        .table tbody td {
            padding: 17px 16px;
            vertical-align: middle;
            font-size: 14px;
        }

        .table tbody tr:hover {
            background: #f8f9ff;
        }

        .exam-id {
            background: #edf0ff;
            color: #5145dc;
            padding: 6px 10px;
            border-radius: 7px;
            font-weight: bold;
        }

        .edit-btn {
            display: inline-block;
            background: #edf2ff;
            color: #5145dc;
            border: none;
            padding: 7px 12px;
            border-radius: 7px;
            text-decoration: none;
            font-size: 13px;
            margin: 2px;
        }

        .edit-btn:hover {
            background: #5145dc;
            color: white;
        }

        .delete-btn {
            background: #fff0f0;
            color: #dc3545;
            border: none;
            padding: 7px 12px;
            border-radius: 7px;
            font-size: 13px;
            margin: 2px;
        }

        .delete-btn:hover {
            background: #dc3545;
            color: white;
        }

        .back-btn {
            color: #5145dc;
            text-decoration: none;
            font-weight: 600;
        }

        .back-btn:hover {
            color: #4034bd;
        }

        @media(max-width: 900px) {
            .sidebar {
                width: 65px;
                padding: 20px 7px;
            }

            .brand {
                justify-content: center;
                padding: 0 0 20px;
            }

            .brand h4,
            .brand small,
            .profile-name,
            .profile-role,
            .profile .profile-avatar + div,
            .menu-heading,
            .sidebar a span {
                display: none;
            }

            .profile {
                justify-content: center;
                padding: 18px 0;
            }

            .sidebar a {
                justify-content: center;
                padding: 13px 5px;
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

            .exam-card {
                padding: 15px;
            }

            .page-title {
                font-size: 22px;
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
            <h4>ExamOra</h4>
            <small>The Future of Examinations</small>
        </div>
    </div>

    <div class="profile">
        <div class="profile-avatar">A</div>
        <div>
            <div class="profile-name">
                ${empty sessionScope.username ? 'Admin' : sessionScope.username}
            </div>
            <div class="profile-role">Administrator</div>
        </div>
    </div>

    <div class="menu-heading">ACADEMIC</div>

    <a href="${pageContext.request.contextPath}/dashboard">
        <i class="bi bi-grid"></i><span>Dashboard</span>
    </a>

    <a href="${pageContext.request.contextPath}/students">
        <i class="bi bi-people"></i><span>Students</span>
    </a>

    <a href="${pageContext.request.contextPath}/batches">
        <i class="bi bi-collection"></i><span>Batches</span>
    </a>

    <a href="${pageContext.request.contextPath}/attendance">
        <i class="bi bi-calendar-check"></i><span>Attendance</span>
    </a>

    <div class="menu-heading">FINANCE</div>

    <a href="${pageContext.request.contextPath}/fees">
        <i class="bi bi-cash-stack"></i><span>Fees</span>
    </a>

    <a href="${pageContext.request.contextPath}/fee-plans">
        <i class="bi bi-wallet2"></i><span>Fee Plans</span>
    </a>

    <a href="${pageContext.request.contextPath}/payroll">
        <i class="bi bi-credit-card"></i><span>Payroll</span>
    </a>

    <a href="${pageContext.request.contextPath}/expenses">
        <i class="bi bi-receipt"></i><span>Expenses</span>
    </a>

    <div class="menu-heading">MANAGEMENT</div>

    <a href="${pageContext.request.contextPath}/exams" class="active">
        <i class="bi bi-file-earmark-text"></i><span>Examinations</span>
    </a>

    <a href="${pageContext.request.contextPath}/questionbank">
        <i class="bi bi-journal-text"></i><span>Question Bank</span>
    </a>

    <a href="${pageContext.request.contextPath}/offline-marks">
        <i class="bi bi-pencil-square"></i><span>Offline Marks Entry</span>
    </a>

    <a href="${pageContext.request.contextPath}/analytics">
        <i class="bi bi-bar-chart"></i><span>Analytics</span>
    </a>

    <a href="${pageContext.request.contextPath}/reports">
        <i class="bi bi-file-earmark-bar-graph"></i><span>Reports</span>
    </a>

</div>

<!-- MAIN CONTENT -->
<div class="main-content">

    <!-- PAGE HEADING -->
    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

        <div>
            <h2 class="page-title">
                <i class="bi bi-file-earmark-text text-primary"></i>
                All Exams
            </h2>

            <p class="page-subtitle mb-0">
                View, manage and organize all your examinations.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/exam/new"
           class="create-btn">
            <i class="bi bi-plus-lg"></i>
            Create New Exam
        </a>

    </div>

    <!-- EXAM TABLE -->
    <div class="exam-card">

        <div class="d-flex justify-content-between align-items-center mb-4">

            <h5 class="fw-bold mb-0">
                Examination List
            </h5>

            <span class="badge bg-primary-subtle text-primary p-2">
                All Records
            </span>

        </div>

        <div class="table-responsive">

            <table class="table table-hover align-middle mb-0">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Exam Name</th>
                        <th>Subject</th>
                        <th>Duration</th>
                        <th>Total Marks</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="exam" items="${exams}">

                        <tr>

                            <td>
                                <span class="exam-id">
                                    ${exam.id}
                                </span>
                            </td>

                            <td class="fw-semibold">
                                ${exam.examName}
                            </td>

                            <td>
                                <span class="badge bg-info-subtle text-info-emphasis">
                                    ${exam.subject}
                                </span>
                            </td>

                            <td>
                                <i class="bi bi-clock text-secondary"></i>
                                ${exam.duration} Minutes
                            </td>

                            <td class="fw-semibold">
                                ${exam.totalMarks}
                            </td>

                            <!-- EDIT AND DELETE BUTTONS -->
                            <td class="text-center">

                                <a href="${pageContext.request.contextPath}/exam/edit/${exam.id}"
                                   class="edit-btn">
                                    <i class="bi bi-pencil-square"></i>
                                    Edit
                                </a>

                                <form action="${pageContext.request.contextPath}/exam/delete/${exam.id}"
                                      method="post"
                                      style="display:inline;"
                                      onsubmit="return confirm('Are you sure you want to delete this exam?');">

                                    <button type="submit" class="delete-btn">
                                        <i class="bi bi-trash"></i>
                                        Delete
                                    </button>

                                </form>

                            </td>

                        </tr>

                    </c:forEach>

                    <!-- NO EXAMS FOUND -->
                    <c:if test="${empty exams}">

                        <tr>
                            <td colspan="6" class="text-center py-5">

                                <i class="bi bi-folder2-open fs-1 text-secondary"></i>

                                <h6 class="mt-3">
                                    No Exams Found
                                </h6>

                                <p class="text-secondary mb-0">
                                    Create your first exam to get started.
                                </p>

                            </td>
                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>
    </div>

    <!-- BACK BUTTON -->
    <div class="mt-4">
        <a href="${pageContext.request.contextPath}/dashboard"
           class="back-btn">
            <i class="bi bi-arrow-left"></i>
            Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>
