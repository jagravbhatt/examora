
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Question Bank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f7f8fc;
            font-family: Arial, sans-serif;
        }

        .container-fluid {
            margin-top: 40px;
        }

        h2 {
            color: #0d6efd;
            font-weight: bold;
            margin-bottom: 30px;
        }

        .card {
            padding: 25px;
            border: none;
            border-radius: 12px;
        }

        table {
            margin-top: 20px;
        }

        th {
            white-space: nowrap;
        }

        td {
            vertical-align: middle;
        }
    </style>
</head>

<body>

<div class="container-fluid px-4">

    <div class="card shadow-sm">

        <h2 class="text-center">
            Question Bank
        </h2>

        <!-- Question Table -->
        <div class="table-responsive">

            <table class="table table-bordered table-striped">

                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Subject</th>
                        <th>Question</th>
                        <th>Option A</th>
                        <th>Option B</th>
                        <th>Option C</th>
                        <th>Option D</th>
                        <th>Correct Answer</th>
                        <th>Attachment</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="q" items="${questions}">
                        <tr>
                            <td><c:out value="${q.id}"/></td>
                            <td><c:out value="${q.subject}"/></td>
                            <td><c:out value="${q.question}"/></td>
                            <td><c:out value="${q.optionA}"/></td>
                            <td><c:out value="${q.optionB}"/></td>
                            <td><c:out value="${q.optionC}"/></td>
                            <td><c:out value="${q.optionD}"/></td>
                            <td><c:out value="${q.correctAnswer}"/></td>
                            <td><c:out value="${q.fileName}"/></td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty questions}">
                        <tr>
                            <td colspan="9" class="text-center text-danger">
                                No Questions Found
                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

        </div>

        <!-- Total Questions -->
        <p class="text-success fw-bold">
            Total Questions:
            <c:out value="${questions.size()}" default="0"/>
        </p>

        <!-- Dashboard and Add Buttons -->
        <div class="mt-3">

            <a href="${pageContext.request.contextPath}/dashboard"
               class="btn btn-secondary">
                &larr; Back to Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/questionbank/add"
               class="btn btn-primary">
                + Add Question
            </a>

        </div>

    </div>

</div>

</body>
</html>
