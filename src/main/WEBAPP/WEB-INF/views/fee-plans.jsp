
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Fee Plans</title>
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
            color: #26324b;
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

        .main-content {
            margin-left: 255px;
            padding: 30px;
            min-height: 100vh;
        }

        .page-heading {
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
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #edf1ff;
            color: #536dfe;
            font-size: 23px;
        }

        .content-card {
            background: white;
            padding: 25px;
            border-radius: 14px;
            margin-top: 25px;
            box-shadow: 0 3px 15px rgba(0,0,0,.05);
        }

        .plan-card {
            background: white;
            border: none;
            border-radius: 14px;
            box-shadow: 0 3px 15px rgba(0,0,0,.07);
            height: 100%;
            transition: .2s;
        }

        .plan-card:hover {
            transform: translateY(-5px);
        }

        .plan-card .card-body {
            padding: 25px;
        }

        .plan-price {
            color: #2563eb;
            font-weight: 700;
            margin: 15px 0;
        }

        .plan-card ul {
            padding-left: 20px;
            line-height: 2;
        }

        .plan-card li::marker {
            color: #198754;
        }

        .plan-label {
            background: #edf1ff;
            color: #3451c7;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .table th {
            background: #f3f5fa;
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

        .active-status {
            background: #d9f8e6;
            color: #16834b;
        }

        .inactive-status {
            background: #eeeeee;
            color: #555;
        }

        /* RESPONSIVE SIDEBAR */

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

            .main-content {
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
                ${empty sessionScope.username ? 'Admin' : sessionScope.username}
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

        <a href="${pageContext.request.contextPath}/fees">
            <i class="bi bi-cash-stack"></i>
            <span>Fees</span>
        </a>

        <a href="${pageContext.request.contextPath}/fee-plans" class="active">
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

<div class="main-content">

    <!-- HEADER -->

    <div class="mb-4">

        <h2 class="page-heading">
            <i class="bi bi-wallet2"></i>
            Course Fee Plans
        </h2>

        <p class="text-muted">
            Manage course fees, batch types and faculty assignments.
        </p>

    </div>


    <!-- STATISTICS -->

    <div class="row g-3">

        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="bi bi-layers"></i>
                </div>
                <p class="text-muted mt-3 mb-1">Total Plans</p>
                <h3>5</h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="bi bi-check-circle"></i>
                </div>
                <p class="text-muted mt-3 mb-1">Active Plans</p>
                <h3>5</h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="bi bi-currency-rupee"></i>
                </div>
                <p class="text-muted mt-3 mb-1">Highest Plan Price</p>
                <h3>₹7,00,000</h3>
            </div>
        </div>

    </div>


    <!-- PRICING PLANS -->

    <div class="content-card">

        <h4 class="mb-2">
            <i class="bi bi-grid"></i>
            Available Course Fee Plans
        </h4>

        <p class="text-muted mb-4">
            Select a suitable learning batch according to your requirements.
        </p>

        <div class="row g-4">

            <!-- GENERAL -->

            <div class="col-md-6 col-xl-4">
                <div class="card plan-card">
                    <div class="card-body">

                        <span class="plan-label">POPULAR PLAN</span>

                        <h4 class="mt-3">General Batch</h4>

                        <h2 class="plan-price">₹5,00,000</h2>

                        <hr>

                        <ul>
                            <li>Group Classes</li>
                            <li>Study Material</li>
                            <li>Regular Tests</li>
                            <li>Faculty Support</li>
                        </ul>

                        <span class="badge bg-success">Active</span>

                    </div>
                </div>
            </div>


            <!-- CLUB -->

            <div class="col-md-6 col-xl-4">
                <div class="card plan-card">
                    <div class="card-body">

                        <span class="plan-label">PREMIUM PLAN</span>

                        <h4 class="mt-3">Club Batch</h4>

                        <h2 class="plan-price">₹7,00,000</h2>

                        <hr>

                        <ul>
                            <li>Advanced Group Classes</li>
                            <li>Study Material</li>
                            <li>Weekly Tests</li>
                            <li>Priority Faculty Support</li>
                        </ul>

                        <span class="badge bg-success">Active</span>

                    </div>
                </div>
            </div>


            <!-- ONE TO ONE -->

            <div class="col-md-6 col-xl-4">
                <div class="card plan-card">
                    <div class="card-body">

                        <span class="plan-label">PERSONAL PLAN</span>

                        <h4 class="mt-3">One-to-One</h4>

                        <h2 class="plan-price">₹2,50,000</h2>

                        <hr>

                        <ul>
                            <li>Personal Classes</li>
                            <li>Individual Attention</li>
                            <li>Flexible Timings</li>
                            <li>Personal Faculty Support</li>
                        </ul>

                        <span class="badge bg-success">Active</span>

                    </div>
                </div>
            </div>


            <!-- SUPER 50 -->

            <div class="col-md-6 col-xl-4">
                <div class="card plan-card">
                    <div class="card-body">

                        <span class="plan-label">SPECIAL PLAN</span>

                        <h4 class="mt-3">Super 50</h4>

                        <h2 class="plan-price">₹3,50,000</h2>

                        <hr>

                        <ul>
                            <li>Limited 50 Students</li>
                            <li>Competitive Preparation</li>
                            <li>Mock Tests</li>
                            <li>Expert Faculty</li>
                        </ul>

                        <span class="badge bg-success">Active</span>

                    </div>
                </div>
            </div>


            <!-- KIDS -->

            <div class="col-md-6 col-xl-4">
                <div class="card plan-card">
                    <div class="card-body">

                        <span class="plan-label">KIDS PLAN</span>

                        <h4 class="mt-3">Kids Batch</h4>

                        <h2 class="plan-price">₹50,000</h2>

                        <hr>

                        <ul>
                            <li>Basic Computer Education</li>
                            <li>Fun Learning</li>
                            <li>Practical Activities</li>
                            <li>Beginner Friendly</li>
                        </ul>

                        <span class="badge bg-success">Active</span>

                    </div>
                </div>
            </div>

        </div>

    </div>


    <!-- FEE PLAN TABLE -->

    <div class="content-card">

        <h5 class="mb-3">
            <i class="bi bi-table"></i>
            Fee Plan Details
        </h5>

        <div class="table-responsive">

            <table class="table table-bordered table-hover" id="plansTable">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Plan Name</th>
                        <th>Batch Type</th>
                        <th>Course Fee</th>
                        <th>Discount</th>
                        <th>Final Fee</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>

                    <tr>
                        <td>1</td>
                        <td>General Batch</td>
                        <td>GENERAL</td>
                        <td>₹5,00,000</td>
                        <td>₹0</td>
                        <td>₹5,00,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

                    <tr>
                        <td>2</td>
                        <td>Club Batch</td>
                        <td>CLUB</td>
                        <td>₹7,00,000</td>
                        <td>₹0</td>
                        <td>₹7,00,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

                    <tr>
                        <td>3</td>
                        <td>One-to-One</td>
                        <td>ONE_TO_ONE</td>
                        <td>₹2,50,000</td>
                        <td>₹0</td>
                        <td>₹2,50,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

                    <tr>
                        <td>4</td>
                        <td>Super 50</td>
                        <td>SUPER_50</td>
                        <td>₹3,50,000</td>
                        <td>₹0</td>
                        <td>₹3,50,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

                    <tr>
                        <td>5</td>
                        <td>Kids Batch</td>
                        <td>KIDS</td>
                        <td>₹50,000</td>
                        <td>₹0</td>
                        <td>₹50,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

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
