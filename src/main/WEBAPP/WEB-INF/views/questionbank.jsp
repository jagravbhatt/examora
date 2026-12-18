
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Question Bank</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 25px;
        }

        .container {
            width: 90%;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
        }

        h1 {
            color: #333;
        }

        .add-btn {
            display: inline-block;
            background: #198754;
            color: white;
            padding: 12px 18px;
            text-decoration: none;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #343a40;
            color: white;
        }

        tr:nth-child(even) {
            background: #f2f2f2;
        }

        .delete-btn {
            color: white;
            background: #dc3545;
            padding: 7px 12px;
            text-decoration: none;
            border-radius: 4px;
        }

        .back-btn {
            display: inline-block;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Question Bank</h1>

    <p>Manage all your examination questions here.</p>

    <a class="add-btn"
       href="${pageContext.request.contextPath}/questionbank/add">
       + Add New Question
    </a>

    <h2>All Questions</h2>

    <c:if test="${empty questions}">
        <h3>No Questions Available!</h3>
        <p>Please click Add New Question to create your first question.</p>
    </c:if>

    <c:if test="${not empty questions}">

        <table>

            <tr>
                <th>ID</th>
                <th>Subject</th>
                <th>Question</th>
                <th>Option A</th>
                <th>Option B</th>
                <th>Option C</th>
                <th>Option D</th>
                <th>Correct Answer</th>
                <th>Action</th>
            </tr>

            <c:forEach var="q" items="${questions}">

                <tr>
                    <td>${q.id}</td>
                    <td>${q.subject}</td>
                    <td>${q.question}</td>
                    <td>${q.optionA}</td>
                    <td>${q.optionB}</td>
                    <td>${q.optionC}</td>
                    <td>${q.optionD}</td>
                    <td>${q.correctAnswer}</td>

                    <td>
                    
<td>
    <a href="${pageContext.request.contextPath}/questionbank/edit/${q.id}"
       class="btn btn-primary btn-sm">
        Edit
    </a>

    <a href="${pageContext.request.contextPath}/questionbank/delete/${q.id}"
       class="btn btn-danger btn-sm"
       onclick="return confirm('Are you sure you want to delete this question?')">
        Delete
    </a>
</td>
                </tr>

            </c:forEach>

        </table>

    </c:if>

    <a class="back-btn"
       href="${pageContext.request.contextPath}/home">
       Back to home
    </a>

</div>

</body>
</html>
