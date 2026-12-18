
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f4f6fb;
            font-family: Arial, sans-serif;
        }

        .admin-layout {
            display: flex;
            min-height: 100vh;
        }

        .admin-sidebar {
            width: 280px;
            min-height: 100vh;
            background: #111c36;
            color: white;
            flex-shrink: 0;
        }

        .sidebar-profile {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 22px;
            border-bottom: 1px solid #28334e;
        }

        .admin-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, #8065ef, #5540d8);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: bold;
        }

        .sidebar-profile h3 {
            margin: 0 0 5px;
            font-size: 17px;
        }

        .sidebar-profile p {
            margin: 0;
            color: #aebbd2;
            font-size: 13px;
        }

        .sidebar-section {
            padding: 15px;
        }

        .sidebar-section h4 {
            color: #8795b0;
            font-size: 12px;
            letter-spacing: 2px;
            margin: 15px 10px;
        }

        .sidebar-menu {
            background: #1e2b47;
            border-radius: 16px;
            padding: 8px;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 16px;
            margin-bottom: 5px;
            border-radius: 12px;
            text-decoration: none;
            color: #c2cde0;
            font-size: 15px;
            font-weight: 600;
            transition: .3s;
        }

        .sidebar-menu a i {
            font-size: 21px;
            width: 22px;
        }

        .sidebar-menu a:hover {
            background: #2c3a59;
            color: white;
        }

        .sidebar-menu a.active {
            background: linear-gradient(120deg, #5945e6, #6855ef);
            color: white;
        }

        .main-content {
            flex: 1;
            min-width: 0;
            padding: 30px;
        }

        .dashboard-card {
            display: block;
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 3px 15px rgba(0,0,0,.04);
            height: 100%;
            text-decoration: none;
            color: #17213a;
            transition: .3s;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,.09);
        }

        .dashboard-card i {
            font-size: 28px;
            color: #6855ef;
        }

        .dashboard-card h3 {
            margin-top: 15px;
            font-weight: bold;
        }

        .dashboard-card p {
            color: #777;
            margin-bottom: 0;
        }

        .welcome-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-top: 25px;
            box-shadow: 0 3px 15px rgba(0,0,0,.04);
        }

        @media(max-width: 768px) {
            .admin-sidebar {
                width: 220px;
            }

            .sidebar-menu a {
                padding: 13px 10px;
            }

            .main-content {
                padding: 15px;
            }
        }

        @media(max-width: 500px) {
            .admin-layout {
                flex-direction: column;
            }

            .admin-sidebar {
                width: 100%;
                min-height: auto;
            }

            .main-content {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<c:set var="currentPath" value="${pageContext.request.servletPath}" />

<div class="admin-layout">

    <!-- SIDEBAR -->
    <aside class="admin-sidebar">

        <div class="sidebar-profile">
            <div class="admin-avatar">A</div>
            <div>
                <h3>Admin</h3>
                <p>Good morning 🌞</p>
            </div>
        </div>

        <!-- ACADEMIC -->
        <div class="sidebar-section">
            <h4>ACADEMIC</h4>

            <div class="sidebar-menu">

                <a href="${pageContext.request.contextPath}/dashboard"
                   class="${currentPath eq '/dashboard' ? 'active' : ''}">
                    <i class="bi bi-grid"></i>
                    <span>Dashboard</span>
                </a>

                <a href="${pageContext.request.contextPath}/students"
                   class="${currentPath eq '/students' ? 'active' : ''}">
                    <i class="bi bi-mortarboard"></i>
                    <span>Students</span>
                </a>

                <a href="${pageContext.request.contextPath}/batches"
                   class="${currentPath eq '/batches' ? 'active' : ''}">
                    <i class="bi bi-layers"></i>
                    <span>Batches</span>
                </a>

                <a href="${pageContext.request.contextPath}/attendance"
                   class="${currentPath eq '/attendance' ? 'active' : ''}">
                    <i class="bi bi-clipboard-check"></i>
                    <span>Attendance</span>
                </a>

            </div>
        </div>

        <!-- FINANCE -->
        <div class="sidebar-section">
            <h4>FINANCE</h4>

            <div class="sidebar-menu">

                <a href="${pageContext.request.contextPath}/fees"
                   class="${currentPath eq '/fees' ? 'active' : ''}">
                    <i class="bi bi-currency-rupee"></i>
                    <span>Fees</span>
                </a>

                <a href="${pageContext.request.contextPath}/fee-plans"
                   class="${currentPath eq '/fee-plans' ? 'active' : ''}">
                    <i class="bi bi-wallet2"></i>
                    <span>Fee Plans</span>
                </a>

                <a href="${pageContext.request.contextPath}/payroll"
                   class="${currentPath eq '/payroll' ? 'active' : ''}">
                    <i class="bi bi-credit-card"></i>
                    <span>Payroll</span>
                </a>

                <a href="${pageContext.request.contextPath}/expenses"
                   class="${currentPath eq '/expenses' ? 'active' : ''}">
                    <i class="bi bi-graph-down"></i>
                    <span>Expenses</span>
                </a>

            </div>
        </div>

    </aside>

    <!-- MAIN CONTENT -->
    <main class="main-content">

        <!-- HEADER -->
        <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">

            <div>
                <h2 class="fw-bold">Admin Dashboard</h2>
                <p class="text-secondary">
                    Welcome to ExamOra Management System
                </p>
            </div>

            <a href="${pageContext.request.contextPath}/notifications"
               class="btn btn-primary">
                <i class="bi bi-bell"></i> Notifications
            </a>

        </div>

        <!-- DASHBOARD CARDS -->
        <div class="row g-4">

            <div class="col-md-6 col-xl-3">
                <a href="${pageContext.request.contextPath}/students"
                   class="dashboard-card">
                    <i class="bi bi-people"></i>
                    <h3><c:out value="${totalStudents}" default="0"/></h3>
                    <p>Total Students</p>
                </a>
            </div>

            <div class="col-md-6 col-xl-3">
                <a href="${pageContext.request.contextPath}/batches"
                   class="dashboard-card">
                    <i class="bi bi-collection"></i>
                    <h3><c:out value="${totalBatches}" default="0"/></h3>
                    <p>Total Batches</p>
                </a>
            </div>

            <div class="col-md-6 col-xl-3">
                <a href="${pageContext.request.contextPath}/fees"
                   class="dashboard-card">
                    <i class="bi bi-currency-rupee"></i>
                    <h3>₹<c:out value="${totalFees}" default="0"/></h3>
                    <p>Total Fees Collected</p>
                </a>
            </div>

            <div class="col-md-6 col-xl-3">
                <a href="${pageContext.request.contextPath}/attendance"
                   class="dashboard-card">
                    <i class="bi bi-person-check"></i>
                    <h3><c:out value="${todayAttendance}" default="0"/></h3>
                    <p>Today's Attendance</p>
                </a>
            </div>

        </div>

        <!-- QUICK ACCESS -->
        <div class="welcome-card">

            <h4 class="fw-bold mb-4">Management Modules</h4>

            <div class="row g-3">

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/students"
                       class="btn btn-outline-primary w-100 p-3">
                        <i class="bi bi-people"></i> Manage Students
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/batches"
                       class="btn btn-outline-primary w-100 p-3">
                        <i class="bi bi-layers"></i> Manage Batches
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/attendance"
                       class="btn btn-outline-primary w-100 p-3">
                        <i class="bi bi-calendar-check"></i> Manage Attendance
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/fees"
                       class="btn btn-outline-primary w-100 p-3">
                        <i class="bi bi-cash"></i> Manage Fees
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/fee-plans"
                       class="btn btn-outline-primary w-100 p-3">
                        <i class="bi bi-wallet"></i> Fee Plans
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/payroll"
                       class="btn btn-outline-primary w-100 p-3">
                        <i class="bi bi-credit-card"></i> Payroll
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/expenses"
                       class="btn btn-outline-primary w-100 p-3">
                        <i class="bi bi-graph-down"></i> Expenses
                    </a>
                </div>

            </div>

        </div>

        <!-- WELCOME -->
        <div class="welcome-card">

            <h4 class="fw-bold">Welcome to ExamOra</h4>

            <p class="text-secondary mb-0">
                Manage students, batches, attendance, fees, payroll
                and expenses from one place.
            </p>

        </div>

    </main>

</div>

</body>
</html>
