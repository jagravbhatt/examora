
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html>

<head>

    <title>ExamOra - Student Dashboard</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        body {
            margin: 0;
            background: #f3f4fc;
            font-family: Arial, sans-serif;
        }

        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            background: #111a36;
            color: white;
            padding: 25px 15px;
            overflow-y: auto;
        }

        .brand {
            font-size: 25px;
            font-weight: bold;
            margin-bottom: 35px;
        }

        .profile {
            padding: 15px 10px;
            border-bottom: 1px solid #34415f;
            margin-bottom: 20px;
        }

        .avatar {
            width: 45px;
            height: 45px;
            background: #695cf0;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
            font-weight: bold;
        }

        .menu a {
            display: block;
            color: #c3cce0;
            text-decoration: none;
            padding: 14px;
            border-radius: 8px;
            margin-bottom: 8px;
        }

        .menu a:hover,
        .menu a.active {
            background: #5145dc;
            color: white;
        }

        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .topbar,
        .card-box {
            background: white;
            padding: 22px;
            border-radius: 14px;
            box-shadow: 0 3px 15px rgba(0,0,0,.04);
        }

        .welcome {
            background: linear-gradient(110deg,#5145dc,#8174fa);
            color: white;
            padding: 35px;
            border-radius: 16px;
            margin: 25px 0;
        }

        .card-box {
            height: 100%;
        }

        .card-box i {
            font-size: 32px;
            color: #5145dc;
        }

        .logout-btn {
            width: 100%;
            text-align: left;
        }

        @media(max-width:768px) {

            .sidebar {
                width: 65px;
                padding: 15px 5px;
            }

            .brand span,
            .profile-text,
            .menu span {
                display: none;
            }

            .brand {
                text-align: center;
            }

            .menu a {
                text-align: center;
                padding: 14px 5px;
            }

            .sidebar .btn span {
                display: none;
            }

            .sidebar .btn {
                text-align: center;
                padding: 10px 4px;
            }

            .main {
                margin-left: 65px;
                padding: 15px;
            }

        }

    </style>

</head>

<body>

<!-- STUDENT SIDEBAR -->

<div class="sidebar">

    <div class="brand">
        <i class="bi bi-mortarboard-fill"></i>
        <span>ExamOra</span>
    </div>

    <div class="profile">

        <span class="avatar">
            ${fn:toUpperCase(fn:substring(sessionScope.studentName,0,1))}
        </span>

        <span class="profile-text">
            <strong>${sessionScope.studentName}</strong>
            <br>
            <small>Student</small>
        </span>

    </div>

    <div class="menu">

        <a href="${pageContext.request.contextPath}/student/dashboard"
           class="active">
            <i class="bi bi-grid"></i>
            <span>Dashboard</span>
        </a>

        <a href="#profile">
            <i class="bi bi-person"></i>
            <span>My Profile</span>
        </a>

        <a href="#exams">
            <i class="bi bi-file-earmark-text"></i>
            <span>My Exams</span>
        </a>

        <a href="#results">
            <i class="bi bi-bar-chart"></i>
            <span>Results</span>
        </a>

        <a href="#notifications">
            <i class="bi bi-bell"></i>
            <span>Notifications</span>
        </a>

    </div>

    <hr>

    <form action="${pageContext.request.contextPath}/student/logout"
          method="post">

        <input type="hidden"
               name="${_csrf.parameterName}"
               value="${_csrf.token}">

        <button type="submit"
                class="btn btn-danger logout-btn">

            <i class="bi bi-box-arrow-right"></i>
            <span>Logout</span>

        </button>

    </form>

</div>

<!-- MAIN CONTENT -->

<div class="main">

    <div class="topbar d-flex justify-content-between align-items-center">

        <h5 class="fw-bold mb-0">Student Dashboard</h5>

        <span class="text-muted">
            <i class="bi bi-person-circle"></i>
            ${sessionScope.studentName}
        </span>

    </div>

    <div class="welcome">

        <h2 class="fw-bold">
            Welcome, ${sessionScope.studentName}!
        </h2>

        <p class="mb-0">
            Welcome to ExamOra Student Portal.
            Manage your examinations and academic activities here.
        </p>

    </div>

    <div class="row g-3">

        <div class="col-md-4">

            <div class="card-box">

                <i class="bi bi-file-earmark-text"></i>

                <h5 class="fw-bold mt-3">My Exams</h5>

                <p class="text-muted">
                    View your examination information.
                </p>

                <a href="#exams" class="btn btn-outline-primary">
                    View Exams
                </a>

            </div>

        </div>

        <div class="col-md-4">

            <div class="card-box">

                <i class="bi bi-award"></i>

                <h5 class="fw-bold mt-3">My Results</h5>

                <p class="text-muted">
                    Check your examination results.
                </p>

                <a href="#results" class="btn btn-outline-primary">
                    View Results
                </a>

            </div>

        </div>

        <div class="col-md-4">

            <div class="card-box">

                <i class="bi bi-person-badge"></i>

                <h5 class="fw-bold mt-3">My Profile</h5>

                <p class="text-muted">
                    View your registered information.
                </p>

                <a href="#profile" class="btn btn-outline-primary">
                    View Profile
                </a>

            </div>

        </div>

    </div>

    <!-- PROFILE -->

    <div class="card-box mt-4" id="profile">

        <h4 class="fw-bold mb-3">Student Information</h4>

        <p>
            <strong>Name:</strong>
            ${sessionScope.studentName}
        </p>

        <p>
            <strong>Email:</strong>
            ${sessionScope.studentEmail}
        </p>

        <p>
            <strong>Username:</strong>
            ${sessionScope.studentUsername}
        </p>

        <p>
            <strong>Role:</strong>
            Student
        </p>

    </div>

    <!-- EXAMS -->

    <div class="card-box mt-4" id="exams">

        <h4 class="fw-bold">My Exams</h4>

        <p class="text-muted">
            No examination data has been connected yet.
        </p>

    </div>

    <!-- RESULTS -->

    <div class="card-box mt-4" id="results">

        <h4 class="fw-bold">My Results</h4>

        <p class="text-muted">
            No examination results available yet.
        </p>

    </div>

    <!-- NOTIFICATIONS -->

    <div class="card-box mt-4" id="notifications">

        <h4 class="fw-bold">Notifications</h4>

        <p class="text-muted">
            No new notifications.
        </p>

    </div>

    <div class="text-center text-muted mt-4">

        © 2026 ExamOra. All Rights Reserved.

    </div>

</div>

</body>
</html>
