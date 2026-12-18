
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Draft Exams</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f3f6fc;
            font-family: Arial, sans-serif;
        }

        .header {
            background: linear-gradient(135deg, #243b55, #141e30);
            color: white;
            padding: 30px;
            border-radius: 15px;
        }

        .draft-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            margin-bottom: 20px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.07);
            transition: 0.3s;
        }

        .draft-card:hover {
            transform: translateY(-4px);
        }

        .draft-badge {
            background: #fff0c2;
            color: #946200;
            padding: 7px 15px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .exam-title {
            color: #243b55;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container py-5">

    <div class="header mb-4">
        <h2>📝 Draft Exams</h2>
        <p class="mb-0">Manage your saved examination drafts.</p>
    </div>

    <div class="d-flex justify-content-between mb-4">

        <h4>Your Draft Exams</h4>

        <span class="badge bg-warning text-dark fs-6">
            Total Drafts: ${draftCount}
        </span>

    </div>

    <c:choose>

        <c:when test="${empty exams}">

            <div class="alert alert-info p-4">
                <h5>No Draft Exams Available!</h5>
                <p>Save an exam as a draft to display it here.</p>

                <a href="${pageContext.request.contextPath}/exam/new"
                   class="btn btn-primary">
                    Create New Exam
                </a>
            </div>

        </c:when>

        <c:otherwise>

            <div class="row">

                <c:forEach var="exam" items="${exams}">

                    <div class="col-md-6 col-lg-4">

                        <div class="draft-card">

                            <div class="d-flex justify-content-between mb-3">

                                <span class="draft-badge">DRAFT</span>

                                <small>ID: ${exam.id}</small>

                            </div>

                            <h5 class="exam-title">
                                <c:out value="${exam.examName}"/>
                            </h5>

                            <hr>

                            <p>
                                <strong>Subject:</strong>
                                <c:out value="${exam.subject}"/>
                            </p>

                            <p>
                                <strong>Exam Date:</strong>
                                ${exam.examDate}
                            </p>

                            <p>
                                <strong>Duration:</strong>
                                ${exam.duration} Minutes
                            </p>

                            <p>
                                <strong>Total Marks:</strong>
                                ${exam.totalMarks}
                            </p>

                            <div class="d-flex gap-2 mt-3">

                                <a href="${pageContext.request.contextPath}/exam/edit/${exam.id}"
                                   class="btn btn-primary btn-sm">
                                    Edit
                                </a>

                                <a href="${pageContext.request.contextPath}/exam/delete-draft/${exam.id}"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Delete this draft?');">
                                    Delete
                                </a>

                            </div>

                        </div>

                    </div>

                </c:forEach>

            </div>

        </c:otherwise>

    </c:choose>

    <a href="${pageContext.request.contextPath}/dashboard"
       class="btn btn-outline-primary mt-3">
        Back to Dashboard
    </a>

</div>

</body>
</html>
