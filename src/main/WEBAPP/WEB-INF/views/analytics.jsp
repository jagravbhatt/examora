
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>ExamOra - Analytics Dashboard</title>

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

        .top-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 30px;
            background: white;
            padding: 22px 25px;
            border-radius: 14px;
            box-shadow: 0 3px 15px rgba(15, 23, 42, 0.04);
        }

        .top-header h2 {
            font-weight: 700;
            color: #172544;
            margin-bottom: 7px;
            font-size: 25px;
        }

        .top-header p {
            color: #64748b;
            margin: 0;
            font-size: 14px;
        }

        .back-btn {
            border-radius: 9px;
            padding: 10px 18px;
            font-weight: 600;
            background: #2563eb;
            border: none;
        }

        .back-btn:hover {
            background: #1d4ed8;
        }

        /* ANALYTICS CARDS */
        .analytics-card {
            border: 1px solid #edf0f5;
            border-radius: 15px;
            padding: 23px;
            background: white;
            box-shadow: 0 4px 15px rgba(15, 23, 42, 0.04);
            height: 100%;
            transition: all 0.3s ease;
        }

        .analytics-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(15, 23, 42, 0.09);
        }

        .card-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
        }

        .card-icon {
            width: 52px;
            height: 52px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 14px;
            font-size: 24px;
        }

        .blue-icon {
            background: #e8efff;
            color: #2563eb;
        }

        .green-icon {
            background: #dcfce7;
            color: #16a34a;
        }

        .orange-icon {
            background: #ffedd5;
            color: #ea580c;
        }

        .purple-icon {
            background: #f3e8ff;
            color: #9333ea;
        }

        .card-label {
            color: #64748b;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .card-number {
            font-size: 32px;
            font-weight: 750;
            color: #172544;
            margin: 0;
        }

        .card-description {
            color: #94a3b8;
            font-size: 12px;
            margin-top: 8px;
        }

        /* CONTENT PANELS */
        .content-panel {
            background: white;
            border: 1px solid #edf0f5;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 4px 15px rgba(15, 23, 42, 0.04);
            margin-top: 28px;
        }

        .panel-title {
            font-weight: 700;
            font-size: 18px;
            color: #172544;
            margin-bottom: 8px;
        }

        .panel-description {
            color: #64748b;
            font-size: 13px;
            margin-bottom: 0;
        }

        .analytics-placeholder {
            min-height: 210px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            background: linear-gradient(135deg, #f8faff, #eef4ff);
            border: 1px dashed #cbd5e1;
            border-radius: 12px;
            margin-top: 20px;
            padding: 25px;
        }

        .analytics-placeholder i {
            font-size: 45px;
            color: #6b9bea;
            margin-bottom: 12px;
        }

        .analytics-placeholder h5 {
            font-weight: 650;
            color: #172544;
        }

        .analytics-placeholder p {
            color: #64748b;
            font-size: 13px;
            margin: 0;
            max-width: 500px;
        }

        /* QUICK ACTIONS */
        .quick-action-btn {
            border-radius: 10px;
            padding: 15px;
            font-weight: 600;
            transition: all 0.25s ease;
        }

        .quick-action-btn:hover {
            transform: translateY(-3px);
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

            .top-header {
                padding: 18px;
            }

            .top-header h2 {
                font-size: 21px;
            }

            .content-panel {
                padding: 18px;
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

    <a href="${pageContext.request.contextPath}/questionbank">
        <i class="bi bi-journal-text"></i><span>Question Bank</span>
    </a>

    <a href="${pageContext.request.contextPath}/offline-marks">
        <i class="bi bi-pencil-square"></i><span>Offline Marks Entry</span>
    </a>

    <a href="${pageContext.request.contextPath}/analytics" class="active">
        <i class="bi bi-graph-up-arrow"></i><span>Analytics</span>
    </a>

    <a href="${pageContext.request.contextPath}/reports">
        <i class="bi bi-bar-chart"></i><span>Reports</span>
    </a>

</div>

<!-- MAIN CONTENT -->
<div class="main-content">

    <!-- HEADER -->
    <div class="top-header">
        <div>
            <h2>
                <i class="bi bi-graph-up-arrow text-primary"></i>
                Analytics Dashboard
            </h2>
            <p>Monitor examination performance and academic statistics.</p>
        </div>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn btn-primary back-btn">
            <i class="bi bi-house-door"></i> Main Dashboard
        </a>
    </div>

    <!-- ANALYTICS CARDS -->
    <div class="row g-4">

        <!-- TOTAL EXAMS -->
        <div class="col-xl-4 col-md-6">
            <div class="analytics-card">
                <div class="card-top">
                    <div>
                        <div class="card-label">Total Exams</div>
                        <h2 class="card-number">${totalExams}</h2>
                    </div>

                    <div class="card-icon blue-icon">
                        <i class="bi bi-file-earmark-text"></i>
                    </div>
                </div>

                <div class="card-description">
                    <i class="bi bi-bar-chart-line"></i>
                    Overall examinations in the system
                </div>
            </div>
        </div>

        <!-- PERFORMANCE -->
        <div class="col-xl-4 col-md-6">
            <div class="analytics-card">
                <div class="card-top">
                    <div>
                        <div class="card-label">Performance Analysis</div>
                        <h2 class="card-number">
                            <i class="bi bi-graph-up text-success"></i>
                        </h2>
                    </div>

                    <div class="card-icon green-icon">
                        <i class="bi bi-award"></i>
                    </div>
                </div>

                <div class="card-description">
                    Student examination performance overview
                </div>
            </div>
        </div>

        <!-- REPORTS -->
        <div class="col-xl-4 col-md-6">
            <div class="analytics-card">
                <div class="card-top">
                    <div>
                        <div class="card-label">Academic Reports</div>
                        <h2 class="card-number">
                            <i class="bi bi-file-earmark-bar-graph text-primary"></i>
                        </h2>
                    </div>

                    <div class="card-icon purple-icon">
                        <i class="bi bi-pie-chart"></i>
                    </div>
                </div>

                <div class="card-description">
                    Examination reports and statistics
                </div>
            </div>
        </div>

    </div>

    <!-- ANALYTICS OVERVIEW -->
    <div class="content-panel">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div>
                <h5 class="panel-title">Examination Analytics Overview</h5>
                <p class="panel-description">
                    View and analyze your examination data.
                </p>
            </div>

            <span class="badge text-bg-primary p-2">
                <i class="bi bi-activity"></i> Analytics
            </span>
        </div>

        <div class="analytics-placeholder">
            <i class="bi bi-bar-chart-line"></i>
            <h5>Examination Performance</h5>
            <p>
                Your examination performance charts can be displayed here
                when the corresponding student marks data is connected.
            </p>
        </div>

    </div>

    <!-- QUICK ACTIONS -->
    <div class="content-panel">

        <h5 class="panel-title">Quick Actions</h5>
        <p class="panel-description">
            Quickly access examination management features.
        </p>

        <div class="row g-3 mt-2">

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/exams"
                   class="btn btn-outline-primary quick-action-btn w-100">
                    <i class="bi bi-file-earmark-text me-2"></i>
                    Manage Exams
                </a>
            </div>

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/offline-marks"
                   class="btn btn-outline-success quick-action-btn w-100">
                    <i class="bi bi-pencil-square me-2"></i>
                    Enter Offline Marks
                </a>
            </div>

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/reports"
                   class="btn btn-outline-dark quick-action-btn w-100">
                    <i class="bi bi-file-earmark-bar-graph me-2"></i>
                    View Reports
                </a>
            </div>

        </div>

    </div>

    <div class="footer">
        © 2026 ExamOra - The Future of Examinations
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
