
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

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
            background: #f4f6fb;
            font-family: Arial, sans-serif;
        }

        .sidebar {
            width: 250px;
            min-height: 100vh;
            background: #172554;
            color: white;
            position: fixed;
            left: 0;
            top: 0;
            padding: 25px 15px;
        }

        .brand {
            font-size: 25px;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .tagline {
            font-size: 12px;
            color: #cbd5e1;
            margin-bottom: 30px;
        }

        .sidebar a {
            display: block;
            color: #dbeafe;
            text-decoration: none;
            padding: 12px 14px;
            border-radius: 8px;
            margin-bottom: 7px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #2563eb;
            color: white;
        }

        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .content-card {
            background: white;
            padding: 25px;
            border-radius: 13px;
            box-shadow: 0 3px 15px rgba(0,0,0,.05);
            margin-bottom: 20px;
        }

        .summary-card {
            background: white;
            padding: 22px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,.05);
            height: 100%;
        }

        .summary-card i {
            font-size: 27px;
            color: #2563eb;
        }

        .summary-number {
            font-size: 25px;
            font-weight: bold;
            margin-top: 10px;
        }

        .table th {
            background: #eff6ff;
        }

        @media(max-width: 768px) {
            .sidebar {
                position: relative;
                width: 100%;
                min-height: auto;
            }

            .main {
                margin-left: 0;
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<div class="sidebar">

    <div class="brand">ExamOra</div>
    <div class="tagline">The Future of Examinations</div>

    <div class="mb-3">
        <i class="bi bi-person-circle"></i>
        <strong><c:out value="${student.studentName}"/></strong>
    </div>

    <a href="${pageContext.request.contextPath}/student/dashboard"
       class="${section == 'dashboard' ? 'active' : ''}">
        <i class="bi bi-speedometer2 me-2"></i> Dashboard
    </a>

    <a href="${pageContext.request.contextPath}/student/dashboard?section=profile"
       class="${section == 'profile' ? 'active' : ''}">
        <i class="bi bi-person me-2"></i> My Profile
    </a>

    <a href="${pageContext.request.contextPath}/student/dashboard?section=course"
       class="${section == 'course' ? 'active' : ''}">
        <i class="bi bi-book me-2"></i> My Course
    </a>

    <a href="${pageContext.request.contextPath}/student/dashboard?section=batch"
       class="${section == 'batch' ? 'active' : ''}">
        <i class="bi bi-people me-2"></i> My Batch
    </a>

    <a href="${pageContext.request.contextPath}/student/dashboard?section=attendance"
       class="${section == 'attendance' ? 'active' : ''}">
        <i class="bi bi-calendar-check me-2"></i> Attendance
    </a>

    <a href="${pageContext.request.contextPath}/student/dashboard?section=exams"
       class="${section == 'exams' ? 'active' : ''}">
        <i class="bi bi-file-text me-2"></i> My Exams
    </a>

    <a href="${pageContext.request.contextPath}/student/dashboard?section=results"
       class="${section == 'results' ? 'active' : ''}">
        <i class="bi bi-award me-2"></i> My Results
    </a>

    <a href="${pageContext.request.contextPath}/student/dashboard?section=fees"
       class="${section == 'fees' ? 'active' : ''}">
        <i class="bi bi-wallet me-2"></i> My Fees
    </a>

    <hr>

    <a href="${pageContext.request.contextPath}/student/logout">
        <i class="bi bi-box-arrow-right me-2"></i> Logout
    </a>

</div>

<div class="main">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3>Welcome, <c:out value="${student.studentName}"/>!</h3>
            <p class="text-secondary mb-0">
                Your personal academic dashboard
            </p>
        </div>

        <span class="badge bg-primary p-2">STUDENT</span>
    </div>

    <c:choose>

        <%-- DASHBOARD --%>
        <c:when test="${section == 'dashboard'}">

            <div class="row g-3 mb-4">

                <div class="col-md-3">
                    <div class="summary-card">
                        <i class="bi bi-book"></i>
                        <div>My Course</div>
                        <div class="summary-number">
                            <c:out value="${empty student.course ? 'Not Assigned' : student.course}"/>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="summary-card">
                        <i class="bi bi-calendar-check"></i>
                        <div>Attendance</div>
                        <div class="summary-number">
                            <c:out value="${attendancePercentage}"/>%
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="summary-card">
                        <i class="bi bi-file-text"></i>
                        <div>Total Exams</div>
                        <div class="summary-number">
                            ${examList.size()}
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="summary-card">
                        <i class="bi bi-wallet"></i>
                        <div>Pending Fees</div>
                        <div class="summary-number">
                            ₹ <c:out value="${pendingFees}"/>
                        </div>
                    </div>
                </div>

            </div>

            <div class="content-card">
                <h5>My Academic Information</h5>

                <table class="table table-bordered mt-3">
                    <tr>
                        <th>Student Name</th>
                        <td><c:out value="${student.studentName}"/></td>
                    </tr>
                    <tr>
                        <th>Email</th>
                        <td><c:out value="${student.email}"/></td>
                    </tr>
                    <tr>
                        <th>Phone</th>
                        <td><c:out value="${student.phone}"/></td>
                    </tr>
                    <tr>
                        <th>Course</th>
                        <td><c:out value="${student.course}"/></td>
                    </tr>
                    <tr>
                        <th>Batch</th>
                        <td>
                            <c:choose>
                                <c:when test="${not empty batch}">
                                    <c:out value="${batch.batchName}"/>
                                </c:when>
                                <c:otherwise>Not Assigned</c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    <tr>
                        <th>Status</th>
                        <td><c:out value="${student.status}"/></td>
                    </tr>
                </table>
            </div>

        </c:when>

        <%-- PROFILE --%>
        <c:when test="${section == 'profile'}">

            <div class="content-card">
                <h4><i class="bi bi-person"></i> My Profile</h4>

                <table class="table table-bordered mt-4">
                    <tr><th>Student ID</th><td><c:out value="${student.id}"/></td></tr>
                    <tr><th>Name</th><td><c:out value="${student.studentName}"/></td></tr>
                    <tr><th>Email</th><td><c:out value="${student.email}"/></td></tr>
                    <tr><th>Phone</th><td><c:out value="${student.phone}"/></td></tr>
                    <tr><th>Gender</th><td><c:out value="${student.gender}"/></td></tr>
                    <tr><th>Status</th><td><c:out value="${student.status}"/></td></tr>
                </table>
            </div>

        </c:when>

        <%-- COURSE --%>
        <c:when test="${section == 'course'}">

            <div class="content-card">
                <h4><i class="bi bi-book"></i> My Course</h4>

                <p class="mt-4">
                    <strong>Course Name:</strong>
                    <c:out value="${empty student.course ? 'Not Assigned' : student.course}"/>
                </p>

                <p class="text-secondary">
                    Your course information will appear here after the
                    administration assigns your course.
                </p>
            </div>

        </c:when>

        <%-- BATCH --%>
        <c:when test="${section == 'batch'}">

            <div class="content-card">
                <h4><i class="bi bi-people"></i> My Batch</h4>

                <c:choose>
                    <c:when test="${not empty batch}">
                        <table class="table table-bordered mt-4">
                            <tr><th>Batch Name</th><td><c:out value="${batch.batchName}"/></td></tr>
                            <tr><th>Course</th><td><c:out value="${batch.courseName}"/></td></tr>
                            <tr><th>Trainer</th><td><c:out value="${batch.trainerName}"/></td></tr>
                            <tr><th>Start Date</th><td><c:out value="${batch.startDate}"/></td></tr>
                            <tr><th>End Date</th><td><c:out value="${batch.endDate}"/></td></tr>
                            <tr><th>Start Time</th><td><c:out value="${batch.startTime}"/></td></tr>
                            <tr><th>End Time</th><td><c:out value="${batch.endTime}"/></td></tr>
                            <tr><th>Teaching Mode</th><td><c:out value="${batch.teachingMode}"/></td></tr>
                            <tr><th>Status</th><td><c:out value="${batch.status}"/></td></tr>
                        </table>
                    </c:when>
                    <c:otherwise>
                        <p class="mt-4 text-secondary">
                            Your batch has not been assigned yet.
                        </p>
                    </c:otherwise>
                </c:choose>
            </div>

        </c:when>

        <%-- ATTENDANCE --%>
        <c:when test="${section == 'attendance'}">

            <div class="content-card">
                <h4><i class="bi bi-calendar-check"></i> My Attendance</h4>

                <div class="row mt-4 mb-3">
                    <div class="col-md-4">
                        <strong>Present:</strong> ${presentCount}
                    </div>
                    <div class="col-md-4">
                        <strong>Absent:</strong> ${absentCount}
                    </div>
                    <div class="col-md-4">
                        <strong>Percentage:</strong>
                        ${attendancePercentage}%
                    </div>
                </div>

                <div class="table-responsive">
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>Batch</th>
                                <th>Status</th>
                                <th>Remarks</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="a" items="${attendanceList}">
                                <tr>
                                    <td><c:out value="${a.attendanceDate}"/></td>
                                    <td><c:out value="${a.batch.batchName}"/></td>
                                    <td><c:out value="${a.status}"/></td>
                                    <td><c:out value="${a.remarks}"/></td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty attendanceList}">
                                <tr>
                                    <td colspan="4" class="text-center">
                                        No attendance records found.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

        </c:when>

        <%-- EXAMS --%>
        <c:when test="${section == 'exams'}">

            <div class="content-card">
                <h4><i class="bi bi-file-text"></i> My Exams</h4>

                <div class="table-responsive mt-4">
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th>Exam Name</th>
                                <th>Subject</th>
                                <th>Date</th>
                                <th>Duration</th>
                                <th>Total Marks</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="exam" items="${examList}">
                                <tr>
                                    <td><c:out value="${exam.examName}"/></td>
                                    <td><c:out value="${exam.subject}"/></td>
                                    <td><c:out value="${exam.examDate}"/></td>
                                    <td><c:out value="${exam.duration}"/> minutes</td>
                                    <td><c:out value="${exam.totalMarks}"/></td>
                                    <td><c:out value="${exam.status}"/></td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty examList}">
                                <tr>
                                    <td colspan="6" class="text-center">
                                        No exams available.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

        </c:when>

        <%-- RESULTS --%>
        <c:when test="${section == 'results'}">

            <div class="content-card">
                <h4><i class="bi bi-award"></i> My Results</h4>

                <div class="alert alert-info mt-4">
                    Result records are not connected yet.
                    A Result entity and repository are required before
                    actual marks and grades can be displayed.
                </div>
            </div>

        </c:when>

        <%-- FEES --%>
        <c:when test="${section == 'fees'}">

            <div class="content-card">
                <h4><i class="bi bi-wallet"></i> My Fees</h4>

                <div class="row mt-4 mb-3">
                    <div class="col-md-4">
                        <strong>Total Fees</strong>
                        <h4>₹ <c:out value="${totalFees}"/></h4>
                    </div>
                    <div class="col-md-4">
                        <strong>Paid Fees</strong>
                        <h4 class="text-success">
                            ₹ <c:out value="${paidFees}"/>
                        </h4>
                    </div>
                    <div class="col-md-4">
                        <strong>Pending Fees</strong>
                        <h4 class="text-danger">
                            ₹ <c:out value="${pendingFees}"/>
                        </h4>
                    </div>
                </div>

                <div class="table-responsive">
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th>Course</th>
                                <th>Total Fees</th>
                                <th>Paid</th>
                                <th>Pending</th>
                                <th>Payment Date</th>
                                <th>Mode</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="fee" items="${feeList}">
                                <tr>
                                    <td><c:out value="${fee.course}"/></td>
                                    <td>₹ <c:out value="${fee.totalFees}"/></td>
                                    <td>₹ <c:out value="${fee.paidAmount}"/></td>
                                    <td>₹ <c:out value="${fee.pendingAmount}"/></td>
                                    <td><c:out value="${fee.paymentDate}"/></td>
                                    <td><c:out value="${fee.paymentMode}"/></td>
                                    <td><c:out value="${fee.status}"/></td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty feeList}">
                                <tr>
                                    <td colspan="7" class="text-center">
                                        No fee records found.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

        </c:when>

        <c:otherwise>
            <div class="content-card">
                <h4>Section not found</h4>
                <a href="${pageContext.request.contextPath}/student/dashboard">
                    Return to Dashboard
                </a>
            </div>
        </c:otherwise>

    </c:choose>

    <div class="text-center text-secondary mt-4">
        ExamOra Student Portal
    </div>

</div>

</body>
</html>
