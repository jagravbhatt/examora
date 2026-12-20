
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Student Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            margin: 0;
            background: #f4f6fb;
            font-family: Arial, sans-serif;
        }

        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            background: #242b45;
            color: white;
            padding: 25px 15px;
        }

        .brand {
            font-size: 27px;
            font-weight: bold;
            text-align: center;
            margin-bottom: 35px;
            color: #a5b4fc;
        }

        .sidebar a {
            display: block;
            padding: 13px 15px;
            margin: 7px 0;
            text-decoration: none;
            color: #e5e7eb;
            border-radius: 8px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #667eea;
            color: white;
        }

        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .topbar {
            background: white;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-box {
            background: white;
            border-radius: 12px;
            padding: 22px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.05);
            height: 100%;
        }

        .card-box h6 {
            color: #777;
        }

        .card-box h2 {
            color: #5145bd;
            font-weight: bold;
        }

        .profile-card {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;
        }

        .logout {
            color: #fecaca !important;
        }

        @media(max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }

            .main {
                margin-left: 0;
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <div class="brand">ExamOra</div>

    <a href="${pageContext.request.contextPath}/student/dashboard"
       class="active">🏠 Dashboard</a>

    <a href="${pageContext.request.contextPath}/student/profile">
        👤 My Profile
    </a>

    <a href="${pageContext.request.contextPath}/student/exams">
        📝 My Exams
    </a>

    <a href="${pageContext.request.contextPath}/student/attendance">
        📅 Attendance
    </a>

    <a href="${pageContext.request.contextPath}/student/fees">
        💰 My Fees
    </a>

    <a href="${pageContext.request.contextPath}/student/results">
        📊 My Results
    </a>

    <a href="${pageContext.request.contextPath}/student/logout"
       class="logout">🚪 Logout</a>

</div>

<!-- MAIN CONTENT -->
<div class="main">

    <!-- TOPBAR -->
    <div class="topbar">
        <div>
            <h3 class="mb-1">Student Dashboard</h3>
            <small class="text-muted">Welcome to ExamOra</small>
        </div>

        <div>
            <strong>
                <c:out value="${student.name}"/>
            </strong>
        </div>
    </div>

    <!-- STUDENT PROFILE -->
    <div class="profile-card">
        <h3>
            Welcome,
            <c:out value="${student.name}"/>!
        </h3>

        <p class="mb-1">
            Student ID:
            <c:out value="${student.id}"/>
        </p>

        <p class="mb-1">
            Course:
            <c:out value="${student.course}"/>
        </p>

        <p class="mb-0">
            Batch:
            <c:out value="${student.batch}"/>
        </p>
    </div>

    <!-- STATISTICS -->
    <div class="row g-4 mb-4">

        <div class="col-md-3 col-sm-6">
            <div class="card-box">
                <h6>Total Exams</h6>
                <h2>0</h2>
                <small class="text-muted">My examinations</small>
            </div>
        </div>

        <div class="col-md-3 col-sm-6">
            <div class="card-box">
                <h6>Attendance</h6>
                <h2>0%</h2>
                <small class="text-muted">Overall attendance</small>
            </div>
        </div>

        <div class="col-md-3 col-sm-6">
            <div class="card-box">
                <h6>Pending Fees</h6>
                <h2>₹0</h2>
                <small class="text-muted">Outstanding amount</small>
            </div>
        </div>

        <div class="col-md-3 col-sm-6">
            <div class="card-box">
                <h6>Results</h6>
                <h2>0</h2>
                <small class="text-muted">Published results</small>
            </div>
        </div>

    </div>

    <!-- PERSONAL INFORMATION -->
    <div class="card-box mb-4">

        <h4 class="mb-4">My Personal Information</h4>

        <div class="row g-3">

            <div class="col-md-6">
                <strong>Full Name:</strong>
                <c:out value="${student.name}"/>
            </div>

            <div class="col-md-6">
                <strong>Student ID:</strong>
                <c:out value="${student.id}"/>
            </div>

            <div class="col-md-6">
                <strong>Email:</strong>
                <c:out value="${student.email}"/>
            </div>

            <div class="col-md-6">
                <strong>Mobile:</strong>
                <c:out value="${student.mobile}"/>
            </div>

            <div class="col-md-6">
                <strong>Course:</strong>
                <c:out value="${student.course}"/>
            </div>

            <div class="col-md-6">
                <strong>Batch:</strong>
                <c:out value="${student.batch}"/>
            </div>

            <div class="col-md-6">
                <strong>Status:</strong>
                <span class="badge bg-success">
                    <c:out value="${student.status}"/>
                </span>
            </div>

        </div>

    </div>

    <!-- QUICK LINKS -->
    <div class="card-box">

        <h4 class="mb-3">Quick Access</h4>

        <div class="row g-3">

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/student/exams"
                   class="btn btn-primary w-100">
                    View My Exams
                </a>
            </div>

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/student/attendance"
                   class="btn btn-success w-100">
                    View Attendance
                </a>
            </div>

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/student/fees"
                   class="btn btn-warning w-100">
                    View My Fees
                </a>
            </div>

        </div>

    </div>

</div>

</body>
</html>
