<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Live Exams - ExamOra</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2 class="mb-4">Live Exams</h2>

    <c:choose>
        <c:when test="${not empty exams}">

            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>Exam</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="exam" items="${exams}">
                        <tr>
                            <td>${exam.examName}</td>
                            <td>
                                <span class="badge bg-success">LIVE</span>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

        </c:when>

        <c:otherwise>
            <div class="alert alert-info">
                No live exams currently.
            </div>
        </c:otherwise>
    </c:choose>

    <a href="${pageContext.request.contextPath}/dashboard"
       class="btn btn-primary">Back to Dashboard</a>

</div>

</body>
</html>