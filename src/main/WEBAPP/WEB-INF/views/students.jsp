
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Student Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f3f4fc;
            color: #252b35;
        }

        .main {
            padding: 30px;
            margin: auto;
            max-width: 1700px;
        }

        .heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 27px;
            gap: 15px;
        }

        .heading h2 {
            font-size: 36px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .heading p {
            color: #77808d;
            font-size: 17px;
        }

        .stat-card, .content-card {
            background: white;
            border-radius: 15px;
            padding: 23px;
            box-shadow: 0 4px 15px rgba(0,0,0,.04);
        }

        .stat-card h2 {
            color: #6250d8;
            font-size: 38px;
            margin-top: 12px;
        }

        .stat-card h5 {
            font-weight: 500;
        }

        .content-card {
            margin-top: 25px;
            padding: 27px;
        }

        .content-card h3 {
            font-size: 25px;
            margin-bottom: 25px;
        }

        .table th {
            background: #212529;
            color: white;
            padding: 14px 10px;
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

        @media(max-width:768px) {
            .main { padding: 15px; }
            .heading h2 { font-size: 25px; }
            .heading p { font-size: 14px; }
            .content-card { padding: 15px; }
            .heading { align-items: flex-start; }
        }
    </style>
</head>

<body>

<div class="main">

    <!-- PAGE HEADING -->
    <div class="heading">
        <div>
            <h2>Student Management</h2>
            <p>Manage and view student information.</p>
        </div>

        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/dashboard"
               class="btn btn-primary btn-lg">
                <i class="bi bi-arrow-left"></i> Back to Dashboard
            </a>
        </div>
    </div>

    <!-- ALERT MESSAGES -->
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle"></i> ${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show">
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- STATISTICS -->
    <div class="row g-3">

        <div class="col-md-4">
            <div class="stat-card">
                <h5>Total Students</h5>
                <h2>${totalStudents}</h2>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <h5>Active Students</h5>
                <h2>${activeStudents}</h2>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <h5>Inactive Students</h5>
                <h2>${totalStudents - activeStudents}</h2>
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
                <i class="bi bi-plus-lg"></i> Add Student
            </button>
        </div>

        <!-- SEARCH -->
        <form action="${pageContext.request.contextPath}/students/search"
              method="get" class="search-box">

            <div class="input-group">
                <input type="text"
                       name="name"
                       class="form-control"
                       placeholder="Search by student name..."
                       value="${searchName}">

                <button class="btn btn-primary" type="submit">
                    <i class="bi bi-search"></i> Search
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
                            <td class="fw-semibold">${student.studentName}</td>
                            <td>${student.email}</td>
                            <td>${student.course}</td>

                            <td>
                                <c:choose>
                                    <c:when test="${student.status == 'ACTIVE'}">
                                        <span class="badge status-active">Active</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge status-inactive">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <!-- UPDATE -->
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
                            <td colspan="6" class="text-center py-5 text-secondary">
                                <i class="bi bi-people fs-1 d-block mb-2"></i>
                                No students found.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>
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
                        <i class="bi bi-person-plus"></i> Add New Student
                    </h5>
                    <button type="button" class="btn-close"
                            data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Student Name</label>
                            <input type="text" name="studentName"
                                   class="form-control" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <input type="email" name="email"
                                   class="form-control" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Phone</label>
                            <input type="text" name="phone"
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
                            <select name="course" class="form-select" required>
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
                            <select name="status" class="form-select" required>
                                <option value="ACTIVE">Active</option>
                                <option value="INACTIVE">Inactive</option>
                            </select>
                        </div>

                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary"
                            data-bs-dismiss="modal">Cancel</button>

                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-save"></i> Save Student
                    </button>
                </div>

            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
