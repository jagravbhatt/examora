
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Fees Plans</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: #f4f6fb;
            font-family: Arial, sans-serif;
        }

        .sidebar {
            width: 250px;
            min-height: 100vh;
            background: #172554;
            color: white;
            position: fixed;
            top: 0;
            left: 0;
            padding: 25px 15px;
        }

        .sidebar h3 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: bold;
        }

        .sidebar a {
            display: block;
            color: #dbeafe;
            text-decoration: none;
            padding: 12px 15px;
            border-radius: 7px;
            margin-bottom: 7px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #2563eb;
            color: white;
        }

        .main-content {
            margin-left: 250px;
            padding: 30px;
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

        @media(max-width: 900px) {
            .sidebar {
                position: relative;
                width: 100%;
                min-height: auto;
            }

            .main-content {
                margin-left: 0;
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h3><i class="bi bi-mortarboard-fill"></i> ExamOra</h3>

    <a href="${pageContext.request.contextPath}/dashboard">
        <i class="bi bi-speedometer2"></i> Dashboard
    </a>

    <a href="${pageContext.request.contextPath}/students">
        <i class="bi bi-people"></i> Student Management
    </a>

    <a href="${pageContext.request.contextPath}/batches">
        <i class="bi bi-collection"></i> Batches
    </a>

    <a href="${pageContext.request.contextPath}/attendance">
        <i class="bi bi-calendar-check"></i> Attendance
    </a>

    <a href="${pageContext.request.contextPath}/teaching-mode">
        <i class="bi bi-book"></i> Teaching Mode
    </a>

    <a href="${pageContext.request.contextPath}/fees">
        <i class="bi bi-wallet2"></i> Fees
    </a>

    <a href="${pageContext.request.contextPath}/fee-plans" class="active">
        <i class="bi bi-card-list"></i> Fees Plans
    </a>

    <a href="${pageContext.request.contextPath}/payroll">
        <i class="bi bi-wallet2"></i> Payroll
    </a>

    <a href="${pageContext.request.contextPath}/expenses">
        <i class="bi bi-receipt"></i> Expenses
    </a>
</div>

<!-- MAIN CONTENT -->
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
            <i class="bi bi-grid"></i> Available Course Fee Plans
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
            <i class="bi bi-table"></i> Fee Plan Details
        </h5>

        <div class="table-responsive">

            <table class="table table-bordered table-hover"
                   id="plansTable">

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

</div>

</body>
</html>
