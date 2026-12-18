
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Attendance Management</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6fa;
            font-family: Arial, sans-serif;
        }

        .main-content {
            padding: 30px;
        }

        .attendance-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .page-title {
            font-weight: 700;
            margin-bottom: 25px;
        }

        .table th {
            background: #f0f2f7;
        }

        .badge-present { background: #198754; }
        .badge-absent { background: #dc3545; }
        .badge-late { background: #fd7e14; }
        .badge-leave { background: #6c757d; }
    </style>
</head>

<body>

<div class="container-fluid main-content">

    <h2 class="page-title">Attendance Management</h2>

    <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <!-- ADD / UPDATE FORM -->

    <div class="attendance-card">

        <h4>
            <c:choose>
                <c:when test="${not empty attendance.id}">
                    Update Attendance
                </c:when>
                <c:otherwise>
                    Add Attendance
                </c:otherwise>
            </c:choose>
        </h4>

        <c:choose>
            <c:when test="${not empty attendance.id}">
                <form method="post"
                      action="${pageContext.request.contextPath}/attendance/update/${attendance.id}">
            </c:when>
            <c:otherwise>
                <form method="post"
                      action="${pageContext.request.contextPath}/attendance/save">
            </c:otherwise>
        </c:choose>

            <input type="hidden"
                   name="${_csrf.parameterName}"
                   value="${_csrf.token}">

            <div class="row mt-3">

                <div class="col-md-4 mb-3">
                    <label class="form-label">Select Student</label>

                    <select name="studentId" class="form-select" required>
                        <option value="">Select Student</option>

                        <c:forEach items="${students}" var="s">
                            <option value="${s.id}"
                                <c:if test="${not empty attendance.student and attendance.student.id == s.id}">
                                    selected
                                </c:if>>
                                ${s.studentName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">Select Batch</label>

                    <select name="batchId" class="form-select" required>
                        <option value="">Select Batch</option>

                        <c:forEach items="${batches}" var="b">
                            <option value="${b.id}"
                                <c:if test="${not empty attendance.batch and attendance.batch.id == b.id}">
                                    selected
                                </c:if>>
                                ${b.batchName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">Attendance Date</label>

                    <input type="date"
                           name="attendanceDate"
                           class="form-control"
                           value="${attendance.attendanceDate}"
                           required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">Attendance Status</label>

                    <select name="status" class="form-select" required>
                        <option value="">Select Status</option>

                        <option value="PRESENT"
                            <c:if test="${attendance.status == 'PRESENT'}">selected</c:if>>
                            Present
                        </option>

                        <option value="ABSENT"
                            <c:if test="${attendance.status == 'ABSENT'}">selected</c:if>>
                            Absent
                        </option>

                        <option value="LATE"
                            <c:if test="${attendance.status == 'LATE'}">selected</c:if>>
                            Late
                        </option>

                        <option value="LEAVE"
                            <c:if test="${attendance.status == 'LEAVE'}">selected</c:if>>
                            Leave
                        </option>
                    </select>
                </div>

                <div class="col-md-8 mb-3">
                    <label class="form-label">Remarks</label>

                    <input type="text"
                           name="remarks"
                           class="form-control"
                           value="${attendance.remarks}"
                           placeholder="Enter remarks">
                </div>

            </div>

            <button type="submit" class="btn btn-primary">
                <c:choose>
                    <c:when test="${not empty attendance.id}">
                        Update Attendance
                    </c:when>
                    <c:otherwise>
                        Save Attendance
                    </c:otherwise>
                </c:choose>
            </button>

            <c:if test="${not empty attendance.id}">
                <a href="${pageContext.request.contextPath}/attendance"
                   class="btn btn-secondary">
                    Cancel
                </a>
            </c:if>

        </form>
    </div>

    <!-- SEARCH FORM -->

    <div class="attendance-card">

        <h4>Search Attendance</h4>

        <form method="get"
              action="${pageContext.request.contextPath}/attendance/search"
              class="row mt-3">

            <div class="col-md-4 mb-2">
                <label class="form-label">Date</label>
                <input type="date" name="date"
                       value="${searchDate}"
                       class="form-control">
            </div>

            <div class="col-md-4 mb-2">
                <label class="form-label">Status</label>

                <select name="status" class="form-select">
                    <option value="">All Status</option>
                    <option value="PRESENT">Present</option>
                    <option value="ABSENT">Absent</option>
                    <option value="LATE">Late</option>
                    <option value="LEAVE">Leave</option>
                </select>
            </div>

            <div class="col-md-4 mb-2 d-flex align-items-end">
                <button class="btn btn-primary me-2" type="submit">
                    Search
                </button>

                <a href="${pageContext.request.contextPath}/attendance"
                   class="btn btn-secondary">
                    Reset
                </a>
            </div>

        </form>
    </div>

    <!-- ATTENDANCE TABLE -->

    <div class="attendance-card">

        <h4>Attendance Records</h4>

        <div class="table-responsive mt-3">

            <table class="table table-bordered table-hover">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student</th>
                        <th>Batch</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th>Remarks</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach items="${attendanceList}" var="a">

                        <tr>
                            <td>${a.id}</td>
                            <td>${a.student.studentName}</td>
                            <td>${a.batch.batchName}</td>
                            <td>${a.attendanceDate}</td>

                            <td>
                                <c:choose>
                                    <c:when test="${a.status == 'PRESENT'}">
                                        <span class="badge badge-present">Present</span>
                                    </c:when>
                                    <c:when test="${a.status == 'ABSENT'}">
                                        <span class="badge badge-absent">Absent</span>
                                    </c:when>
                                    <c:when test="${a.status == 'LATE'}">
                                        <span class="badge badge-late">Late</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-leave">Leave</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>${a.remarks}</td>

                            <td>
                                <a href="${pageContext.request.contextPath}/attendance/edit/${a.id}"
                                   class="btn btn-sm btn-warning">
                                    Edit
                                </a>

                                <form method="post"
                                      action="${pageContext.request.contextPath}/attendance/delete/${a.id}"
                                      style="display:inline;">

                                    <input type="hidden"
                                           name="${_csrf.parameterName}"
                                           value="${_csrf.token}">

                                    <button type="submit"
                                            class="btn btn-sm btn-danger"
                                            onclick="return confirm('Delete this attendance record?')">
                                        Delete
                                    </button>
                                </form>
                            </td>
                        </tr>

                    </c:forEach>

                    <c:if test="${empty attendanceList}">
                        <tr>
                            <td colspan="7" class="text-center">
                                No attendance records found.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>

        </div>
    </div>

</div>

</body>
</html>
