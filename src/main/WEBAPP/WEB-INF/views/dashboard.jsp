```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            color: #26324b;
            background: #f3f4fc;
        }

        a { text-decoration: none; }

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
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: white;
            color: #5145dc;
            font-size: 23px;
        }

        .brand h6 { margin: 0; font-size: 18px; font-weight: 800; }
        .brand small { color: #aebbd5; font-size: 10px; }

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

        .profile small { color: #aebbd5; }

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

        .menu a:hover, .menu a.active {
            color: white;
            background: linear-gradient(100deg,#5145dc,#695cf0);
        }

        .menu i { font-size: 17px; }

        /* MAIN */
        .main { margin-left: 255px; min-height: 100vh; }

        .topbar {
            height: 72px;
            background: rgba(255,255,255,.95);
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

        .topbar h6 { font-weight: 800; margin: 0; }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 17px;
        }

        .notification { color: #68758d; font-size: 21px; }

        .content {
            padding: 35px;
            max-width: 1600px;
            margin: auto;
        }

        /* ADMIN HEADER */
        .admin-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
            gap: 15px;
        }

        .admin-heading h1 {
            font-size: 38px;
            font-weight: 800;
            color: #26324b;
            margin-bottom: 8px;
        }

        .admin-heading p {
            font-size: 19px;
            color: #77839b;
            margin: 0;
        }

        .notification-btn {
            background: #1672ed;
            color: white;
            border: none;
            border-radius: 9px;
            padding: 13px 19px;
            font-size: 15px;
        }

        .notification-btn:hover { background: #075bc8; color: white; }

        /* DASHBOARD IMAGE CARDS */
        .dashboard-image-card {
            position: relative;
            height: 350px;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(35,45,80,.12);
            transition: .4s ease;
            background: #172544;
            isolation: isolate;
        }

        .dashboard-image-card:hover { transform: translateY(-5px); }

        .dashboard-image-card img {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            opacity: .70;
            transition: transform .6s ease, opacity .6s ease;
            z-index: -2;
        }

        .dashboard-image-card:hover img {
            transform: scale(1.08);
            opacity: .90;
        }

        .dashboard-image-card::after {
            content: "";
            position: absolute;
            inset: 0;
            background:
                linear-gradient(90deg,rgba(10,20,45,.55),rgba(10,20,45,.15)),
                linear-gradient(to top,rgba(10,20,45,.90),transparent 85%);
            z-index: -1;
        }

        .image-overlay {
            position: absolute;
            inset: 0;
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            align-items: flex-start;
            padding: 30px;
            color: white;
        }

        .image-overlay h3 {
            font-size: 27px;
            font-weight: 800;
            margin-bottom: 12px;
        }

        .image-overlay p {
            font-size: 15px;
            margin-bottom: 18px;
            color: #f1f4fa;
        }

        .image-overlay .btn {
            width: fit-content;
            font-weight: 700;
            border-radius: 9px;
            padding: 12px 18px;
        }

        /* MANAGEMENT MODULES */
        .management-card {
            background: white;
            border: 1px solid #edf0f6;
            border-radius: 19px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 7px 25px rgba(35,45,80,.04);
        }

        .management-card h4 {
            font-size: 25px;
            font-weight: 800;
            margin-bottom: 30px;
            color: #26324b;
        }

        .module-btn {
            display: block;
            text-align: center;
            padding: 21px 10px;
            border: 1px solid #2878e8;
            border-radius: 9px;
            color: #2878e8;
            font-size: 18px;
            text-decoration: none;
            transition: .25s;
        }

        .module-btn:hover {
            background: #1769e8;
            color: white;
            transform: translateY(-3px);
        }

        /* SECTION CARDS */
        .section-card {
            background: rgba(255,255,255,.96);
            border: 1px solid #edf0f6;
            border-radius: 19px;
            padding: 24px;
            box-shadow: 0 7px 25px rgba(35,45,80,.06);
            margin-bottom: 22px;
        }

        .section-title {
            font-size: 16px;
            font-weight: 800;
            color: #27334e;
            margin-bottom: 22px;
        }

        .chart-container {
            position: relative;
            width: 100%;
            height: 290px;
        }

        /* QUICK ACTIONS */
        .quick-action {
            display: block;
            text-align: center;
            padding: 23px 10px;
            border-radius: 15px;
            transition: .25s;
            height: 100%;
        }

        .quick-action:hover {
            transform: translateY(-5px);
            box-shadow: 0 9px 20px rgba(30,40,80,.09);
        }

        .quick-action i {
            display: block;
            font-size: 27px;
            margin-bottom: 12px;
        }

        .quick-action span { font-size: 12px; font-weight: 700; }

        .qa1 { background:#efefff; color:#5145dc; }
        .qa2 { background:#f8edff; color:#9333a8; }
        .qa3 { background:#eaf4ff; color:#2563a9; }
        .qa4 { background:#e9faf2; color:#13855d; }
        .qa5 { background:#fff7e5; color:#a66a12; }
        .qa6 { background:#f0f2f5; color:#555; }

        /* PERFORMER */
        .performer {
            min-height: 315px;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            color: #8993a8;
            text-align: center;
        }

        .performer i { font-size: 47px; margin-bottom: 15px; color: #a7b1c5; }
        .performer strong { font-size: 17px; color: #56627a; }
        .performer small { margin-top: 8px; font-size: 12px; }

        .leaderboard-btn {
            background: #5145dc;
            color: white;
            padding: 12px 22px;
            border-radius: 10px;
            margin-top: 23px;
            font-size: 12px;
            font-weight: 700;
        }

        .leaderboard-btn:hover { color: white; background: #4034bd; }

        .summary-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 15px;
            margin-bottom: 12px;
            border-radius: 12px;
            background: #f5f7fc;
        }

        .summary-item h3 { font-size: 24px; font-weight: 800; margin: 0; }

        .footer {
            text-align: center;
            color: #8993a8;
            font-size: 11px;
            padding: 20px 0 5px;
        }

        /* RESPONSIVE */
        @media(max-width:768px) {
            .sidebar { width: 65px; }

            .brand {
                padding: 15px 10px;
                justify-content: center;
            }

            .brand h6, .brand small, .profile div:not(.avatar),
            .menu-title, .menu a span { display: none; }

            .profile { justify-content: center; padding: 14px 5px; }
            .menu { margin: 5px; padding: 3px; }

            .menu a { justify-content: center; padding: 13px 5px; }

            .main { margin-left: 65px; }

            .topbar { padding: 10px 13px; height: 65px; }
            .content { padding: 16px 12px; }

            .admin-heading {
                align-items: flex-start;
                flex-direction: column;
                margin-bottom: 25px;
            }

            .admin-heading h1 { font-size: 27px; }
            .admin-heading p { font-size: 14px; }

            .dashboard-image-card { height: 260px; }
            .management-card { padding: 20px; }
            .module-btn { font-size: 14px; padding: 16px 7px; }
            .section-card { padding: 17px; }
            .chart-container { height: 250px; }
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

    <div class="menu-title">FINANCE</div>

    <div class="menu">
        <a href="${pageContext.request.contextPath}/fees">
            <i class="bi bi-currency-rupee"></i><span>Fees</span>
        </a>
        <a href="${pageContext.request.contextPath}/fee-plans">
            <i class="bi bi-wallet2"></i><span>Fee Plans</span>
        </a>
        <a href="${pageContext.request.contextPath}/payroll">
            <i class="bi bi-credit-card"></i><span>Payroll</span>
        </a>
        <a href="${pageContext.request.contextPath}/expenses">
            <i class="bi bi-graph-down"></i><span>Expenses</span>
        </a>
    </div>

    <div class="menu-title">MANAGEMENT</div>

    <div class="menu">
        <a href="${pageContext.request.contextPath}/exams">
            <i class="bi bi-file-earmark-text"></i><span>All Exams</span>
        </a>
        <a href="${pageContext.request.contextPath}/exams/drafts">
            <i class="bi bi-file-earmark"></i><span>Draft Exams</span>
        </a>
        <a href="${pageContext.request.contextPath}/questionbank">
            <i class="bi bi-book"></i><span>Question Bank</span>
        </a>
        <a href="${pageContext.request.contextPath}/analytics">
            <i class="bi bi-bar-chart"></i><span>Reports</span>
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
            <i class="bi bi-bell notification"></i>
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

    <!-- CONTENT -->
    <div class="content">

        <!-- ADMIN HEADING -->
        <div class="admin-heading">
            <div>
                <h1>Admin Dashboard</h1>
                <p>Welcome to ExamOra Management System</p>
            </div>

            <a href="${pageContext.request.contextPath}/notifications"
               class="notification-btn">
                <i class="bi bi-bell me-1"></i>
                Notifications
            </a>
        </div>

        <!-- TWO LARGE DASHBOARD IMAGES -->
        <div class="row g-4 mb-4">

            <div class="col-lg-6 col-md-6">
                <div class="dashboard-image-card">

                    <img
                        src="https://images.unsplash.com/photo-1434030216411-0b793f4b4173?auto=format&fit=crop&w=1200&q=85"
                        alt="Online Examination"
                        loading="lazy">

                    <div class="image-overlay">
                        <h3>Online Examination</h3>
                        <p>Manage and conduct examinations easily.</p>

                        <a href="${pageContext.request.contextPath}/exams"
                           class="btn btn-light">
                            View All Exams
                            <i class="bi bi-arrow-right ms-1"></i>
                        </a>
                    </div>

                </div>
            </div>

            <div class="col-lg-6 col-md-6">
                <div class="dashboard-image-card">

                    <img
                        src="https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1200&q=85"
                        alt="Student Management"
                        loading="lazy">

                    <div class="image-overlay">
                        <h3>Student Management</h3>
                        <p>Manage students and their academic progress.</p>

                        <a href="${pageContext.request.contextPath}/students"
                           class="btn btn-light">
                            View Students
                            <i class="bi bi-arrow-right ms-1"></i>
                        </a>
                    </div>

                </div>
            </div>

        </div>

        <!-- MANAGEMENT MODULES -->
        <div class="management-card">
            <h4>Management Modules</h4>

            <div class="row g-3">

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/students" class="module-btn">
                        <i class="bi bi-people me-1"></i> Manage Students
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/batches" class="module-btn">
                        <i class="bi bi-layers me-1"></i> Manage Batches
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/attendance" class="module-btn">
                        <i class="bi bi-calendar-check me-1"></i> Manage Attendance
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/fees" class="module-btn">
                        <i class="bi bi-cash-stack me-1"></i> Manage Fees
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/fee-plans" class="module-btn">
                        <i class="bi bi-wallet me-1"></i> Fee Plans
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/payroll" class="module-btn">
                        <i class="bi bi-credit-card me-1"></i> Payroll
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/expenses" class="module-btn">
                        <i class="bi bi-graph-down me-1"></i> Expenses
                    </a>
                </div>

            </div>
        </div>

        <!-- PIE AND BAR CHARTS -->
        <div class="row g-4 mb-4">

            <div class="col-lg-5">
                <div class="section-card h-100">
                    <div class="section-title">
                        <i class="bi bi-pie-chart-fill text-primary me-2"></i>
                        Exam Status Pie Chart
                    </div>
                    <div class="chart-container">
                        <canvas id="examPieChart"></canvas>
                    </div>
                </div>
            </div>

            <div class="col-lg-7">
                <div class="section-card h-100">
                    <div class="section-title">
                        <i class="bi bi-bar-chart-fill text-success me-2"></i>
                        Exam Status Bar Chart
                    </div>
                    <div class="chart-container">
                        <canvas id="examBarChart"></canvas>
                    </div>
                </div>
            </div>

        </div>

        <!-- QUICK ACTIONS -->
        <div class="section-card">
            <div class="section-title">
                <i class="bi bi-lightning-charge-fill text-warning me-2"></i>
                Quick Actions
            </div>

            <div class="row g-3">

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/exam/new" class="quick-action qa1">
                        <i class="bi bi-plus-circle"></i>
                        <span>New Exam</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/questionbank" class="quick-action qa2">
                        <i class="bi bi-book"></i>
                        <span>Question Bank</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/exams" class="quick-action qa3">
                        <i class="bi bi-clipboard2-data"></i>
                        <span>All Exams</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/analytics" class="quick-action qa4">
                        <i class="bi bi-bar-chart-line"></i>
                        <span>Analytics</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/leaderboard" class="quick-action qa5">
                        <i class="bi bi-trophy"></i>
                        <span>Leaderboard</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/offline-marks" class="quick-action qa6">
                        <i class="bi bi-pencil-square"></i>
                        <span>Offline Marks</span>
                    </a>
                </div>

            </div>
        </div>

        <!-- PERFORMANCE AND EXAM SUMMARY -->
        <div class="row g-4">

            <div class="col-lg-6">
                <div class="section-card h-100">
                    <div class="section-title">
                        <i class="bi bi-award-fill text-warning me-2"></i>
                        Top Performers
                    </div>

                    <div class="performer">
                        <i class="bi bi-people"></i>
                        <strong>No Data Available</strong>
                        <small>Student performance will appear here.</small>

                        <a href="${pageContext.request.contextPath}/leaderboard"
                           class="leaderboard-btn">
                            <i class="bi bi-trophy me-1"></i>
                            View Leaderboard
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-lg-6">
                <div class="section-card h-100">

                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <div class="section-title mb-0">
                            <i class="bi bi-speedometer2 text-primary me-2"></i>
                            Exam Management Summary
                        </div>

                        <span class="badge rounded-pill bg-primary-subtle text-primary">
                            Overview
                        </span>
                    </div>

                    <div class="summary-item">
                        <div>
                            <strong>Total Examinations</strong><br>
                            <small class="text-secondary">All created exams</small>
                        </div>
                        <h3 class="text-primary">
                            <c:out value="${totalExams}" default="0"/>
                        </h3>
                    </div>

                    <div class="summary-item">
                        <div>
                            <strong>Scheduled Exams</strong><br>
                            <small class="text-secondary">Upcoming examinations</small>
                        </div>
                        <h3 class="text-info">
                            <c:out value="${scheduledCount}" default="0"/>
                        </h3>
                    </div>

                    <div class="summary-item">
                        <div>
                            <strong>Draft Exams</strong><br>
                            <small class="text-secondary">Unpublished examinations</small>
                        </div>
                        <h3 class="text-warning">
                            <c:out value="${draftCount}" default="0"/>
                        </h3>
                    </div>

                    <div class="summary-item">
                        <div>
                            <strong>Completed Exams</strong><br>
                            <small class="text-secondary">Finished examinations</small>
                        </div>
                        <h3 class="text-success">
                            <c:out value="${completedCount}" default="0"/>
                        </h3>
                    </div>

                    <a href="${pageContext.request.contextPath}/exams"
                       class="btn btn-primary w-100 py-2">
                        <i class="bi bi-arrow-right-circle me-2"></i>
                        Manage All Examinations
                    </a>

                </div>
            </div>

        </div>

        <!-- FOOTER -->
        <div class="footer">
            © 2026 ExamOra. All Rights Reserved. | Admin Dashboard
        </div>

    </div>
</div>

<!-- JAVASCRIPT -->
<script>

    const scheduled = Number('${scheduledCount}') || 0;
    const draft = Number('${draftCount}') || 0;
    const completed = Number('${completedCount}') || 0;

    const labels = ['Scheduled', 'Draft', 'Completed'];
    const values = [scheduled, draft, completed];
    const colors = ['#388df7', '#f7a51a', '#10c99a'];

    // PIE CHART
    new Chart(document.getElementById('examPieChart'), {
        type: 'pie',
        data: {
            labels: labels,
            datasets: [{
                data: values,
                backgroundColor: colors,
                borderColor: '#ffffff',
                borderWidth: 3,
                hoverOffset: 10
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { position: 'bottom' },
                tooltip: {
                    callbacks: {
                        label: function(context) {
                            return context.label + ': ' + context.raw + ' exams';
                        }
                    }
                }
            }
        }
    });

    // BAR CHART
    new Chart(document.getElementById('examBarChart'), {
        type: 'bar',
        data: {
            labels: labels,
            datasets: [{
                label: 'Number of Exams',
                data: values,
                backgroundColor: colors,
                borderRadius: 8,
                maxBarThickness: 65
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: { precision: 0 }
                }
            },
            plugins: {
                legend: { display: false }
            }
        }
    });

    // USER PROFILE AND GREETING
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

</script>

</body>
</html>
```