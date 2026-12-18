
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Draft Exams</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2 class="mb-4">Draft Exams</h2>

    <div class="card shadow-sm">
        <div class="card-body">

            <table class="table table-bordered">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Exam Name</th>
                        <th>Exam Date</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="exam" items="${exams}">
                        <tr>
                            <td>${exam.id}</td>
                            <td>${exam.examName}</td>
                            <td>${exam.examDate}</td>
                        </tr>
                    </c:forEach>
                </tbody>

            </table>

            <a href="/dashboard" class="btn btn-primary">
                Back to Dashboard
            </a>

        </div>
    </div>

</div>

</body>
</html>
