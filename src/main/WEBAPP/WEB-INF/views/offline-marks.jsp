
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>ExamOra - Offline Marks Entry</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #f4f6fb;
            font-family: Arial, sans-serif;
        }

        /* Sidebar */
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
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 5px 10px 22px;
            border-bottom: 1px solid rgba(255,255,255,0.12);
        }

        .brand i {
            font-size: 30px;
            color: #6ea8fe;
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
            width: 40px;
            height: 40px;
            background: #3b82f6;
            border-radius: 50%;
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
            font-size: 11px;
            font-weight: bold;
            letter-spacing: 1px;
            padding: 15px 10px 8px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 12px;
            color: #cbd5e1;
            text-decoration: none;
            padding: 11px 13px;
            border-radius: 7px;
            margin: 3px 0;
            font-size: 14px;
            transition: 0.3s;
        }

        .sidebar a i {
            font-size: 17px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #294477;
            color: white;
        }

        /* Main content */
        .main-content {
            margin-left: 255px;
            padding: 30px;
            min-height: 100vh;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 15px;
        }

        .page-header h2 {
            font-weight: 700;
            color: #172544;
        }

        .page-header p {
            color: #64748b;
            margin-top: 5px;
        }

        .marks-card {
            max-width: 850px;
            border: none;
            border-radius: 15px;
            overflow: hidden;
        }

        .marks-card .card-header {
            background: linear-gradient(90deg, #172544, #294477);
            color: white;
            padding: 18px 22px;
            font-weight: 600;
        }

        .marks-card .card-body {
            padding: 30px;
        }

        .form-label {
            font-weight: 600;
            color: #334155;
        }

        .form-control {
            padding: 11px;
            border-radius: 8px;
        }

        .form-control:focus {
            border-color: #3b82f6;
            box-shadow: 0 0 0 0.2rem rgba(59,130,246,0.15);
        }

        .btn-primary {
            background: #2563eb;
            border: none;
            padding: 10px 22px;
            border-radius: 8px;
        }

        .btn-primary:hover {
            background: #1d4ed8;
        }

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

    <a href="${pageContext.request.contextPath}/offline-marks" class="active">
        <i class="bi bi-pencil-square"></i><span>Offline Marks Entry</span>
    </a>

    <a href="${pageContext.request.contextPath}/reports">
        <i class="bi bi-bar-chart"></i><span>Reports</span>
    </a>

</div>

<!-- MAIN CONTENT -->
<div class="main-content">

    <div class="page-header">
        <div>
            <h2>
                <i class="bi bi-pencil-square text-primary"></i>
                Offline Marks Entry
            </h2>
            <p>Enter marks obtained by students in offline examinations.</p>
        </div>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn btn-outline-primary">
            <i class="bi bi-house"></i> Dashboard
        </a>
    </div>

    <div class="card shadow marks-card">

        <div class="card-header">
            <i class="bi bi-clipboard-check"></i>
            Student Examination Marks
        </div>

        <div class="card-body">

            <form action="${pageContext.request.contextPath}/offline-marks/save"
                  method="post">

                <div class="mb-3">
                    <label class="form-label">Student Name</label>
                    <input type="text"
                           name="studentName"
                           class="form-control"
                           placeholder="Enter student name"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Enrollment Number</label>
                    <input type="text"
                           name="enrollmentNumber"
                           class="form-control"
                           placeholder="Enter enrollment number"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Exam Name</label>
                    <input type="text"
                           name="examName"
                           class="form-control"
                           placeholder="Enter examination name"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Total Marks</label>
                    <input type="number"
                           name="totalMarks"
                           class="form-control"
                           min="1"
                           placeholder="Enter total marks"
                           required>
                </div>

                <div class="mb-4">
                    <label class="form-label">Obtained Marks</label>
                    <input type="number"
                           name="obtainedMarks"
                           class="form-control"
                           min="0"
                           placeholder="Enter obtained marks"
                           required>
                </div>

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i> Save Marks
                </button>

                <a href="${pageContext.request.contextPath}/dashboard"
                   class="btn btn-secondary ms-2">
                    <i class="bi bi-arrow-left"></i> Back to Dashboard
                </a>

            </form>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
