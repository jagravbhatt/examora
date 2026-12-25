
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Student Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background: #f3f4fc;
            color: #26324b;
        }

        a {
            text-decoration: none;
        }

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
            min-width: 44px;
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: white;
            color: #5145dc;
            font-size: 23px;
        }

        .brand h6 {
            margin: 0;
            font-size: 18px;
            font-weight: 800;
        }

        .brand small {
            color: #aebbd5;
            font-size: 10px;
        }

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

        .profile small {
            color: #aebbd5;
        }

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

        .menu a:hover,
        .menu a.active {
            color: white;
            background: linear-gradient(100deg,#5145dc,#695cf0);
        }

        .menu i {
            font-size: 17px;
        }

        /* MAIN AREA */
        .main {
            margin-left: 255px;
            min-height: 100vh;
        }

        /* TOPBAR */
        .topbar {
            height: 72px;
            background: rgba(255,255,255,.96);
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

        .topbar h6 {
            font-weight: 800;
            margin: 0;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 17px;
        }

        .notification {
            color: #68758d;
            font-size: 21px;
        }

        /* PAGE CONTENT */
        .main-content {
            padding: 30px;
            max-width: 1700px;
            margin: auto;
        }

        .heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 27px;
            gap: 15px;
        }

        .heading h2 {
            font-size: 32px;
            font-weight: 800;
            margin-bottom: 8px;
            color: #26324b;
        }

        .heading p {
            color: #77808d;
            font-size: 15px;
            margin: 0;
        }

        /* STATISTICS */
        .stat-card,
        .content-card {
            background: white;
            border-radius: 15px;
            padding: 23px;
            box-shadow: 0 4px 15px rgba(0,0,0,.04);
            border: 1px solid #edf0f6;
        }

        .stat-card h2 {
            color: #6250d8;
            font-size: 38px;
            font-weight: 800;
            margin-top: 12px;
        }

        .stat-card h5 {
            font-weight: 600;
            font-size: 15px;
        }

        .stat-icon {
            font-size: 25px;
            color: #6250d8;
        }

        /* CONTENT CARD */
        .content-card {
            margin-top: 25px;
            padding: 27px;
        }

        .content-card h3 {
            font-size: 23px;
            font-weight: 800;
            margin-bottom: 25px;
        }

        /* TABLE */
        .table th {
            background: #212c48;
            color: white;
            padding: 14px 10px;
            white-space: nowrap;
        }

        .table td {
            padding: 13px 10px;
            vertical-align: middle;
        }

        .status-active {
            background: #198754;
            color: white;
        }

        .status-inactive {
            background: #dc3545;
            color: white;
        }

        /* SEARCH */
        .search-box {
            margin-bottom: 20px;
        }

        .search-box input {
            height: 47px;
        }

        .btn-primary {
            background: #1671ed;
            border-color: #1671ed;
        }

        .btn-primary:hover {
            background: #075ac8;
        }

        .footer {
            text-align: center;
            color: #8993a8;
            font-size: 11px;
            padding: 25px 0 5px;
        }

        /* RESPONSIVE */
        @media(max-width:768px) {

            .sidebar {
                width: 65px;
            }

            .brand {
                padding: 15px 10px;
                justify-content: center;
            }

            .brand h6,
            .brand small,
            .profile div:not(.avatar),
            .menu-title,
            .menu a span {
                display: none;
            }

            .profile {
                justify-content: center;
                padding: 14px 5px;
            }

            .menu {
                margin: 5px;
                padding: 3px;
            }

            .menu a {
                justify-content: center;
                padding: 13px 5px;
            }

            .main {
                margin-left: 65px;
            }

            .topbar {
                padding: 10px 13px;
                height: 65px;
            }

            .main-content {
                padding: 16px 12px;
            }

            .heading {
                align-items: flex-start;
                flex-direction: column;
            }

            .heading h2 {
                font-size: 25px;
            }

            .heading p {
                font-size: 13px;
            }

            .content-card {
                padding: 15px;
            }

            .stat-card {
                padding: 17px;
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
            <h6>ExamOra</h6>
            <small>The Future of Examinations</small>
        </div>
    </div>

    <!-- USER PROFILE -->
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

    <!-- FINANCE -->
    <div class="menu-title">FINANCE</div>

    <div class="menu">

        <a href="${pageContext.request.contextPath}/fees">
            <i class="bi bi-currency-rupee"></i>
            <span>Fees</span>
        </a>

        <a href="${pageContext.request.contextPath}/fee-plans">
            <i class="bi bi-wallet2"></i>
            <span>Fee Plans</span>
        </a>

        <a href="${pageContext.request.contextPath}/payroll">
            <i class="bi bi-credit-card"></i>
            <span>Payroll</span>
        </a>

        <a href="${pageContext.request.contextPath}/expenses">
            <i class="bi bi-graph-down"></i>
            <span>Expenses</span>
        </a>

    </div>

    <!-- MANAGEMENT -->
    <div class="menu-title">MANAGEMENT</div>

    <div class="menu">

        <a href="${pageContext.request.contextPath}/exams">
            <i class="bi bi-file-earmark-text"></i>
            <span>All Exams</span>
        </a>

        <a href="${pageContext.request.contextPath}/exams/drafts">
            <i class="bi bi-file-earmark"></i>
            <span>Draft Exams</span>
        </a>

        <a href="${pageContext.request.contextPath}/questionbank">
            <i class="bi bi-book"></i>
            <span>Question Bank</span>
        </a>

        <a href="${pageContext.request.contextPath}/analytics">
            <i class="bi bi-bar-chart"></i>
            <span>Reports</span>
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

            <a href="${pageContext.request.contextPath}/notifications">
                <i class="bi bi-bell notification"></i>
            </a>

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

    <!-- PAGE CONTENT -->
    <div class="main-content">

        <!-- HEADING -->
        <div class="heading">

            <div>
                <h2>Student Management</h2>
                <p>Manage and view student information.</p>
            </div>

            <a href="${pageContext.request.contextPath}/dashboard"
               class="btn btn-primary btn-lg">

                <i class="bi bi-arrow-left"></i>
                Back to Dashboard

            </a>

        </div>

        <!-- SUCCESS MESSAGE -->
        <c:if test="${not empty success}">
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle"></i>
                ${success}
                <button type="button" class="btn-close"
                        data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- ERROR MESSAGE -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show">
                ${error}
                <button type="button" class="btn-close"
                        data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- STATISTICS -->
        <div class="row g-3">

            <div class="col-md-4">
                <div class="stat-card">

                    <i class="bi bi-people-fill stat-icon"></i>

                    <h5>Total Students</h5>

                    <h2>
                        <c:out value="${totalStudents}" default="0"/>
                    </h2>

                </div>
            </div>

            <div class="col-md-4">
                <div class="stat-card">

                    <i class="bi bi-person-check-fill text-success fs-4"></i>

                    <h5>Active Students</h5>

                    <h2>
                        <c:out value="${activeStudents}" default="0"/>
                    </h2>

                </div>
            </div>

            <div class="col-md-4">
                <div class="stat-card">

                    <i class="bi bi-person-x-fill text-danger fs-4"></i>

                    <h5>Inactive Students</h5>

                    <h2>
                        <c:out value="${totalStudents - activeStudents}" default="0"/>
                    </h2>

                </div>
            </div>

        </div>

        <!-- STUDENT TABLE -->
        <div class="content-card">

            <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

                <h3 class="mb-0">All Students</h3>

                <button class="btn btn-primary"
                        data-bs-toggle="modal"
                        data-bs-target="#addStudentModal">

                    <i class="bi bi-plus-lg"></i>
                    Add Student

                </button>

            </div>

            <!-- SEARCH -->
            <form action="${pageContext.request.contextPath}/students/search"
                  method="get"
                  class="search-box">

                <div class="input-group">

                    <input type="text"
                           name="name"
                           class="form-control"
                           placeholder="Search by student name..."
                           value="${searchName}">

                    <button class="btn btn-primary" type="submit">
                        <i class="bi bi-search"></i>
                        Search
                    </button>

                    <a href="${pageContext.request.contextPath}/students"
                       class="btn btn-secondary">
                        Reset
                    </a>

                </div>

            </form>

            <!-- TABLE -->
            <div class="table-responsive">

                <table class="table table-bordered table-hover">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Course</th>
                            <th>Status</th>
                            <th style="min-width:150px;">Actions</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach var="student" items="${students}">

                            <tr>

                                <td>${student.id}</td>

                                <td class="fw-semibold">
                                    ${student.studentName}
                                </td>

                                <td>${student.email}</td>

                                <td>${student.course}</td>

                                <td>

                                    <c:choose>

                                        <c:when test="${student.status == 'ACTIVE'}">
                                            <span class="badge status-active">
                                                Active
                                            </span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="badge status-inactive">
                                                Inactive
                                            </span>
                                        </c:otherwise>

                                    </c:choose>

                                </td>

                                <td>

                                    <!-- EDIT -->
                                    <a href="${pageContext.request.contextPath}/students/edit/${student.id}"
                                       class="btn btn-sm btn-outline-primary"
                                       title="Edit Student">

                                        <i class="bi bi-pencil-square"></i>

                                    </a>

                                    <!-- DELETE -->
                                    <form action="${pageContext.request.contextPath}/students/delete/${student.id}"
                                          method="post"
                                          class="d-inline"
                                          onsubmit="return confirm('Are you sure you want to delete this student?');">

                                        <button type="submit"
                                                class="btn btn-sm btn-outline-danger"
                                                title="Delete Student">

                                            <i class="bi bi-trash"></i>

                                        </button>

                                    </form>

                                </td>

                            </tr>

                        </c:forEach>

                        <c:if test="${empty students}">

                            <tr>

                                <td colspan="6"
                                    class="text-center py-5 text-secondary">

                                    <i class="bi bi-people fs-1 d-block mb-2"></i>

                                    No students found.

                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>

        </div>

        <!-- FOOTER -->
        <div class="footer">
            © 2026 ExamOra. All Rights Reserved. | Student Management
        </div>

    </div>

</div>

<!-- ADD STUDENT MODAL -->
<div class="modal fade" id="addStudentModal" tabindex="-1">

    <div class="modal-dialog modal-lg modal-dialog-centered">

        <div class="modal-content">

            <form action="${pageContext.request.contextPath}/students/save"
                  method="post">

                <div class="modal-header">

                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-person-plus"></i>
                        Add New Student
                    </h5>

                    <button type="button"
                            class="btn-close"
                            data-bs-dismiss="modal"></button>

                </div>

                <div class="modal-body">

                    <div class="row g-3">

                        <div class="col-md-6">

                            <label class="form-label">Student Name</label>

                            <input type="text"
                                   name="studentName"
                                   class="form-control"
                                   required>

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Email</label>

                            <input type="email"
                                   name="email"
                                   class="form-control"
                                   required>

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Phone</label>

                            <input type="text"
                                   name="phone"
                                   class="form-control">

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Gender</label>

                            <select name="gender" class="form-select">

                                <option value="">Select Gender</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>

                            </select>

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Course</label>

                            <select name="course"
                                    class="form-select"
                                    required>

                                <option value="">Select Course</option>
                                <option value="Java">Java</option>
                                <option value="Python">Python</option>
                                <option value="C Programming">C Programming</option>
                                <option value="Full Stack">Full Stack</option>
                                <option value="Spring Boot">Spring Boot</option>
                                <option value="Web Development">Web Development</option>

                            </select>

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Status</label>

                            <select name="status"
                                    class="form-select"
                                    required>

                                <option value="ACTIVE">Active</option>
                                <option value="INACTIVE">Inactive</option>

                            </select>

                        </div>

                    </div>

                </div>

                <div class="modal-footer">

                    <button type="button"
                            class="btn btn-secondary"
                            data-bs-dismiss="modal">

                        Cancel

                    </button>

                    <button type="submit" class="btn btn-primary">

                        <i class="bi bi-save"></i>
                        Save Student

                    </button>

                </div>

            </form>

        </div>

    </div>

</div>

<!-- JAVASCRIPT -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>

    // USER PROFILE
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
