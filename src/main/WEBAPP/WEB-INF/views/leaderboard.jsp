
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Leaderboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h4 class="mb-4">Top performing students</h4>

    <div class="card shadow p-4">

        <div class="table-responsive">

            <table class="table table-hover text-center">

                <thead class="table-dark">
                    <tr>
                        <th>Rank</th>
                        <th>Student Name</th>
                        <th>Enrollment Number</th>
                        <th>Exam</th>
                        <th>Marks</th>
                        <th>Percentage</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="student"
                               items="${students}"
                               varStatus="status">

                        <tr>
                            <td>
                                <c:choose>
                                    <c:when test="${status.count == 1}">
                                        <i class="bi bi-trophy-fill text-warning"></i>
                                    </c:when>
                                    <c:when test="${status.count == 2}">
                                        <i class="bi bi-trophy-fill text-secondary"></i>
                                    </c:when>
                                    <c:when test="${status.count == 3}">
                                        <i class="bi bi-trophy-fill text-danger"></i>
                                    </c:when>
                                </c:choose>
                                ${status.count}
                            </td>

                            <td>${student.studentName}</td>
                            <td>${student.enrollmentNumber}</td>
                            <td>${student.examName}</td>

                            <td>
                                ${student.obtainedMarks}/${student.totalMarks}
                            </td>

                            <td>
                                <fmt:formatNumber
                                    value="${student.percentage}"
                                    maxFractionDigits="2"/>%
                            </td>
                        </tr>

                    </c:forEach>

                    <c:if test="${empty students}">
                        <tr>
                            <td colspan="6">
                                No student marks available.
                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

        </div>

    </div>

    <a href="${pageContext.request.contextPath}/dashboard"
       class="btn btn-primary mt-4">
        Back to Dashboard
    </a>

</div>

</body>
</html>
