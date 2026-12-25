
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>ExamOra - Question Bank</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #f1f5f9;
            font-family: 'Segoe UI', Arial, sans-serif;
            color: #172544;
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
            padding: 22px 15px;
            overflow-y: auto;
            z-index: 1000;
            box-shadow: 5px 0 20px rgba(15, 23, 42, 0.08);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 5px 10px 22px;
            border-bottom: 1px solid rgba(255,255,255,0.12);
        }

        .brand i {
            font-size: 32px;
            color: #60a5fa;
        }

        .brand h4 {
            font-size: 21px;
            font-weight: 700;
            margin: 0;
        }

        .brand small {
            color: #aab6d3;
            font-size: 11px;
        }

        .profile {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 20px 10px;
            border-bottom: 1px solid rgba(255,255,255,0.12);
            margin-bottom: 15px;
        }

        .avatar {
            width: 42px;
            height: 42px;
            min-width: 42px;
            background: linear-gradient(135deg, #3b82f6, #6366f1);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 18px;
        }

        .profile strong {
            font-size: 14px;
        }

        .profile small {
            display: block;
            color: #aab6d3;
            font-size: 11px;
        }

        .menu-heading {
            color: #8291b5;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 1.5px;
            padding: 17px 12px 8px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 13px;
            color: #cbd5e1;
            text-decoration: none;
            padding: 11px 13px;
            border-radius: 9px;
            margin: 4px 0;
            font-size: 13.5px;
            font-weight: 500;
            transition: all 0.25s ease;
        }

        .sidebar a i {
            font-size: 18px;
            width: 21px;
        }

        .sidebar a:hover {
            background: rgba(96, 165, 250, 0.15);
            color: white;
            transform: translateX(3px);
        }

        .sidebar a.active {
            background: linear-gradient(90deg, #2563eb, #3b82f6);
            color: white;
            box-shadow: 0 5px 15px rgba(37, 99, 235, 0.25);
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
            background: white;
            padding: 22px 25px;
            border-radius: 14px;
            margin-bottom: 25px;
            box-shadow: 0 3px 15px rgba(15, 23, 42, 0.04);
        }

        .page-header h2 {
            font-weight: 700;
            font-size: 25px;
            color: #172544;
            margin-bottom: 7px;
        }

        .page-header p {
            color: #64748b;
            margin: 0;
            font-size: 14px;
        }

        .add-btn {
            background: #16a34a;
            color: white;
            padding: 11px 18px;
            border-radius: 9px;
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
        }

        .add-btn:hover {
            background: #15803d;
            color: white;
            transform: translateY(-2px);
        }

        /* QUESTION TABLE CARD */
        .question-card {
            background: white;
            border: 1px solid #edf0f5;
            border-radius: 15px;
            padding: 24px;
            box-shadow: 0 4px 15px rgba(15, 23, 42, 0.04);
        }

        .section-title {
            font-size: 19px;
            font-weight: 700;
            color: #172544;
            margin-bottom: 20px;
        }

        .table-responsive {
            border-radius: 10px;
        }

        .table {
            margin-bottom: 0;
            vertical-align: middle;
        }

        .table thead th {
            background: #172544;
            color: white;
            padding: 15px 12px;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
            border: none;
        }

        .table tbody td {
            padding: 13px 12px;
            font-size: 13px;
            color: #475569;
            border-color: #edf0f5;
        }

        .table tbody tr:hover {
            background: #f5f8ff;
        }

        .question-text {
            min-width: 200px;
            max-width: 300px;
        }

        .action-buttons {
            display: flex;
            gap: 6px;
            white-space: nowrap;
        }

        .action-buttons .btn {
            border-radius: 7px;
            font-size: 12px;
            padding: 6px 11px;
        }

        /* EMPTY STATE */
        .empty-state {
            text-align: center;
            padding: 55px 20px;
        }

        .empty-state i {
            font-size: 55px;
            color: #93b4f7;
            display: block;
            margin-bottom: 15px;
        }

        .empty-state h4 {
            color: #172544;
            font-weight: 700;
        }

        .empty-state p {
            color: #64748b;
            font-size: 14px;
        }

        .back-btn {
            display: inline-block;
            margin-top: 22px;
            padding: 10px 18px;
            border-radius: 8px;
            text-decoration: none;
            background: #e8efff;
            color: #2563eb;
            font-weight: 600;
        }

        .back-btn:hover {
            background: #2563eb;
            color: white;
        }

        .footer {
            text-align: center;
            color: #94a3b8;
            font-size: 12px;
            padding: 25px 0 5px;
        }

        /* RESPONSIVE */
        @media (max-width: 900px) {
            .sidebar {
                width: 65px;
                padding: 15px 8px;
            }

            .brand {
                justify-content: center;
                padding: 10px 0 20px;
            }

            .brand h4,
            .brand small,
            .profile div:last-child,
            .menu-heading,
            .sidebar a span {
                display: none;
            }

            .profile {
                justify-content: center;
                padding: 15px 0;
            }

            .sidebar a {
                justify-content: center;
                padding: 13px 5px;
            }

            .sidebar a i {
                font-size: 20px;
            }

            .main-content {
                margin-left: 65px;
                padding: 20px;
            }
        }

        @media (max-width: 576px) {
            .main-content {
                padding: 12px;
            }

            .page-header {
                padding: 18px;
            }

            .page-header h2 {
                font-size: 21px;
            }

            .question-card {
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <div class="brand">
        <i class="bi bi-mortarboard-fill"></i>
        <div>
            <h4>ExamOra</h4>
            <small>The Future of Examinations</small>
        </div>
    </div>

    <div class="profile">
        <div class="avatar">A</div>
        <div>
            <strong>${empty sessionScope.username ? 'Admin' : sessionScope.username}</strong>
            <small>Administrator</small>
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
        <i class="bi bi-wallet2"></i><span>Fees</span>
    </a>

    <a href="${pageContext.request.contextPath}/fee-plans">
        <i class="bi bi-tags"></i><span>Fee Plans</span>
    </a>

    <a href="${pageContext.request.contextPath}/payroll">
        <i class="bi bi-cash-stack"></i><span>Payroll</span>
    </a>

    <a href="${pageContext.request.contextPath}/expenses">
        <i class="bi bi-receipt"></i><span>Expenses</span>
    </a>

    <div class="menu-heading">MANAGEMENT</div>

    <a href="${pageContext.request.contextPath}/exams">
        <i class="bi bi-file-earmark-text"></i><span>Examinations</span>
    </a>

    <a href="${pageContext.request.contextPath}/questionbank" class="active">
        <i class="bi bi-journal-text"></i><span>Question Bank</span>
    </a>

    <a href="${pageContext.request.contextPath}/offline-marks">
        <i class="bi bi-pencil-square"></i><span>Offline Marks Entry</span>
    </a>

    <a href="${pageContext.request.contextPath}/analytics">
        <i class="bi bi-graph-up-arrow"></i><span>Analytics</span>
    </a>

    <a href="${pageContext.request.contextPath}/reports">
        <i class="bi bi-bar-chart"></i><span>Reports</span>
    </a>

</div>

<!-- MAIN CONTENT -->
<div class="main-content">

    <!-- PAGE HEADER -->
    <div class="page-header">

        <div>
            <h2>
                <i class="bi bi-journal-text text-primary"></i>
                Question Bank
            </h2>

            <p>Manage all your examination questions here.</p>
        </div>

        <a class="add-btn"
           href="${pageContext.request.contextPath}/questionbank/add">
            <i class="bi bi-plus-circle me-1"></i>
            Add New Question
        </a>

    </div>

    <!-- QUESTIONS TABLE -->
    <div class="question-card">

        <h4 class="section-title">
            <i class="bi bi-list-ul text-primary me-2"></i>
            All Questions
        </h4>

        <c:if test="${empty questions}">

            <div class="empty-state">

                <i class="bi bi-journal-x"></i>

                <h4>No Questions Available!</h4>

                <p>
                    Please click Add New Question to create your first question.
                </p>

                <a href="${pageContext.request.contextPath}/questionbank/add"
                   class="btn btn-primary mt-2">
                    <i class="bi bi-plus-circle me-1"></i>
                    Add Your First Question
                </a>

            </div>

        </c:if>

        <c:if test="${not empty questions}">

            <div class="table-responsive">

                <table class="table table-hover">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Subject</th>
                            <th>Question</th>
                            <th>Option A</th>
                            <th>Option B</th>
                            <th>Option C</th>
                            <th>Option D</th>
                            <th>Correct Answer</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach var="q" items="${questions}">

                            <tr>

                                <td>${q.id}</td>

                                <td>
                                    <span class="badge bg-primary-subtle text-primary">
                                        ${q.subject}
                                    </span>
                                </td>

                                <td class="question-text">
                                    ${q.question}
                                </td>

                                <td>${q.optionA}</td>

                                <td>${q.optionB}</td>

                                <td>${q.optionC}</td>

                                <td>${q.optionD}</td>

                                <td>
                                    <span class="badge bg-success-subtle text-success">
                                        ${q.correctAnswer}
                                    </span>
                                </td>

                                <td>
                                    <div class="action-buttons">

                                        <a href="${pageContext.request.contextPath}/questionbank/edit/${q.id}"
                                           class="btn btn-primary btn-sm">
                                            <i class="bi bi-pencil-square"></i> Edit
                                        </a>

                                        <a href="${pageContext.request.contextPath}/questionbank/delete/${q.id}"
                                           class="btn btn-danger btn-sm"
                                           onclick="return confirm('Are you sure you want to delete this question?')">
                                            <i class="bi bi-trash"></i> Delete
                                        </a>

                                    </div>
                                </td>

                            </tr>

                        </c:forEach>

                    </tbody>

                </table>

            </div>

        </c:if>

    </div>

    <!-- BACK BUTTON -->
    <a class="back-btn"
       href="${pageContext.request.contextPath}/home">
        <i class="bi bi-arrow-left me-1"></i>
        Back to Home
    </a>

    <div class="footer">
        © 2026 ExamOra - The Future of Examinations
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
