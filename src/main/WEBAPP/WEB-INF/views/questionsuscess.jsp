
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Question Saved</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f5f9;
            font-family: Arial, sans-serif;
        }

        .success-box {
            max-width: 600px;
            margin: 100px auto;
            padding: 40px;
            background: white;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0,0,0,.1);
        }

        h2 {
            color: #198754;
        }

        .btn {
            margin: 10px;
        }
    </style>
</head>

<body>

<div class="success-box">

    <h2>Question Saved Successfully!</h2>

    <p>Your question has been added to the Question Bank.</p>

    <p><b>Subject:</b> ${subject}</p>

    <p><b>Question:</b> ${question}</p>

    <a href="${pageContext.request.contextPath}/questionbank/add"
       class="btn btn-primary">
       Add Another Question
    </a>

    <a href="${pageContext.request.contextPath}/questionbank/list"
       class="btn btn-secondary">
       View Question Bank
    </a>

</div>

</body>
</html>
