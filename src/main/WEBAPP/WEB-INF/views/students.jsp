
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Students</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            background: #f4f6fb;
            font-family: Arial, sans-serif;
        }

        .admin-layout { display: flex; min-height: 100vh; }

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
            background: linear-gradient(135deg,#8065ef,#5540d8);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: bold;
        }

        .sidebar-section { padding: 15px; }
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
        }

        .sidebar-menu a:hover,
        .sidebar-menu a.active {
            background: #5945e6;
            color: white;
        }

        .sidebar-menu i { font-size: 21px; width: 22px; }

        .main-content {
            flex: 1;
            min-width: 0;
            padding: 30px;
        }

        .card-box {
            background: white;
            padding: 22px;
            margin: 20px 0;
            border-radius: 12px;
            box-shadow: 0 2px 10px #00000010;
        }

        .stats { display: flex; gap: 15px; flex-wrap: wrap; }
        .stat {
            flex: 1;
            min-width: 150px;
            background: white;
            padding: 18px;
            border-radius: 10px;
        }

        input, select {
            width: 100%;
            padding: 11px;
            margin: 7px 0 14px;
            border: 1px solid #ddd;
            border-radius: 6px;
        }

        .table-wrap { overflow-x: auto; }

        table {
            width: 100%;
            min-width: 750px;
            border-collapse: collapse;
        }

        th, td {
            padding: 13px;
            border-bottom: 1px solid #eee;
            text-align: left;
        }

        th { background: #f1f3f9; }

        .message {
            padding: 12px;
            background: #e1f5e8;
            margin: 10px 0;
        }

        .error {
            padding: 12px;
            background: #ffe5e5;
            margin: 10px 0;
        }

        @media(max-width: 700px) {
            .admin-layout { flex-direction: column; }
            .admin-sidebar { width: 100%; min-height: auto; }
            .main-content { padding: 15px; }
        }
    </style>
</head>

<body>

<c:set var="currentPath" value="${pageContext.request.servletPath}" />

<div class="admin-layout">

    <aside class="admin-sidebar">

        <div class="sidebar-profile">
            <div class="admin-avatar">A</div>
            <div>
                <h3>Admin</h3>
                <p>ExamOra Management</p>
            </div>
        </div>

        <div class="sidebar-section">
            <h4>ACADEMIC</h4>

            <div class="sidebar-menu">

                <a href="${pageContext.request.contextPath}/dashboard">
                    <i class="bi bi-grid"></i> Dashboard
                </a>

                <a href="${pageContext.request.contextPath}/students"
                   class="active">
                    <i class="bi bi-mortarboard"></i> Students
                </a>

                <a href="${pageContext.request.contextPath}/batches">
                    <i class="bi bi-layers"></i> Batches
                </a>

                <a href="${pageContext.request.contextPath}/attendance">
                    <i class="bi bi-clipboard-check"></i> Attendance
                </a>

                <a href="${pageContext.request.contextPath}/teaching-mode">
                    <i class="bi bi-easel"></i> Teaching Mode
                </a>

            </div>
        </div>

        <div class="sidebar-section">
            <h4>FINANCE</h4>

            <div class="sidebar-menu">
                <a href="${pageContext.request.contextPath}/fees">
                    <i class="bi bi-currency-rupee"></i> Fees
                </a>
                <a href="${pageContext.request.contextPath}/fee-plans">
                    <i class="bi bi-wallet2"></i> Fee Plans
                </a>
                <a href="${pageContext.request.contextPath}/payroll">
                    <i class="bi bi-credit-card"></i> Payroll
                </a>
                <a href="${pageContext.request.contextPath}/expenses">
                    <i class="bi bi-graph-down"></i> Expenses
                </a>
            </div>
        </div>

    </aside>

    <main class="main-content">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
            <h2>Student Management</h2>
            <a class="btn btn-primary"
               href="${pageContext.request.contextPath}/dashboard">
                Back to Dashboard
            </a>
        </div>

        <c:if test="${not empty success}">
            <div class="message">${success}</div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <div class="stats">
            <div class="stat">
                <h5>Total Students</h5>
                <h2>${totalStudents}</h2>
            </div>
            <div class="stat">
                <h5>Active Students</h5>
                <h2>${activeStudents}</h2>
            </div>
            <div class="stat">
                <h5>New Students Today</h5>
                <h2>${newStudents}</h2>
            </div>
        </div>

        <!-- ADD STUDENT -->
        <div class="card-box">
            <h4>Add New Student</h4>

            <form action="${pageContext.request.contextPath}/students/save"
                  method="post">

                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">

                <label>Student Name</label>
                <input type="text" name="studentName"
                       placeholder="Enter student name" required>

                <label>Email</label>
                <input type="email" name="email"
                       placeholder="Enter email" required>

                <label>Phone</label>
                <input type="text" name="phone"
                       placeholder="Enter phone number" required>

                <label>Gender</label>
                <select name="gender" required>
                    <option value="">Select Gender</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                </select>

                <label>Course</label>
                <input type="text" name="course"
                       placeholder="Enter course" required>

                <label>Status</label>
                <select name="status">
                    <option value="Active">Active</option>
                    <option value="Inactive">Inactive</option>
                </select>

                <button class="btn btn-primary" type="submit">
                    Save Student
                </button>
            </form>
        </div>

        <!-- SEARCH -->
        <div class="card-box">
            <h4>Search Students</h4>

            <form action="${pageContext.request.contextPath}/students/search"
                  method="get">
                <input type="text" name="name"
                       value="${searchName}"
                       placeholder="Search by student name">

                <button class="btn btn-primary" type="submit">Search</button>

                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/students">
                    Show All
                </a>
            </form>
        </div>

        <!-- STUDENT TABLE -->
        <div class="card-box">
            <h4>All Students</h4>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Gender</th>
                            <th>Course</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach var="s" items="${students}">
                            <tr>
                                <td>${s.id}</td>
                                <td>${s.studentName}</td>
                                <td>${s.email}</td>
                                <td>${s.phone}</td>
                                <td>${s.gender}</td>
                                <td>${s.course}</td>
                                <td>${s.status}</td>

                                <td>
                                    <a class="btn btn-success btn-sm"
                                       href="${pageContext.request.contextPath}/students/edit/${s.id}">
                                        Edit
                                    </a>

                                    <form action="${pageContext.request.contextPath}/students/delete/${s.id}"
                                          method="post"
                                          style="display:inline"
                                          onsubmit="return confirm('Delete this student?');">

                                        <input type="hidden"
                                               name="${_csrf.parameterName}"
                                               value="${_csrf.token}">

                                        <button class="btn btn-danger btn-sm"
                                                type="submit">
                                            Delete
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>

                        <c:if test="${empty students}">
                            <tr>
                                <td colspan="8">No students found.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

    </main>
</div>

</body>
</html>
