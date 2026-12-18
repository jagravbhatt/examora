
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Scheduled Exams - ExamOra</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #e0e7ff, #dbeafe);
            min-height: 100vh;
        }

        .main-card {
            background: white;
            border-radius: 18px;
            padding: 30px;
            box-shadow: 0 8px 30px rgba(0,0,0,.08);
        }

        .exam-card {
            border: 1px solid #e5e7eb;
            border-radius: 15px;
            padding: 22px;
            height: 100%;
            transition: .2s;
        }

        .exam-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(0,0,0,.08);
        }

        .exam-date {
            color: #5145dc;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container py-5">

    <div class="main-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <div>
                <h2 class="fw-bold">Scheduled Exams</h2>
                <p class="text-secondary mb-0">
                    All upcoming examinations
                </p>
            </div>

            <a href="${pageContext.request.contextPath}/exam/new"
               class="btn btn-primary">
                + Schedule Exam
            </a>

        </div>

        <c:choose>

            <c:when test="${empty exams}">

                <div class="alert alert-info">
                    No upcoming scheduled exams found.
                    Click Schedule Exam to create one.
                </div>

            </c:when>

            <c:otherwise>

                <div class="row g-4">

                    <c:forEach var="exam" items="${exams}">

                        <div class="col-md-6 col-lg-4">

                            <div class="exam-card">

                                <div class="d-flex justify-content-between mb-3">

                                    <span class="badge bg-primary">
                                        Upcoming
                                    </span>

                                    <span class="exam-date">
                                        <c:out value="${exam.examDate}"/>
                                    </span>

                                </div>

                                <h5 class="fw-bold">
                                    <c:out value="${exam.examName}"/>
                                </h5>

                                <p class="text-secondary">
                                    <c:out value="${exam.subject}"/>
                                </p>

                                <hr>

                                <p>
                                    <strong>Duration:</strong>
                                    <c:out value="${exam.duration}"/> minutes
                                </p>

                                <p>
                                    <strong>Total Marks:</strong>
                                    <c:out value="${exam.totalMarks}"/>
                                </p>

                                <div class="d-flex gap-2 mt-3">

                                    <a href="${pageContext.request.contextPath}/exam/edit/${exam.id}"
                                       class="btn btn-sm btn-outline-primary">
                                        Edit
                                    </a>

                                    <a href="${pageContext.request.contextPath}/exam/delete/${exam.id}"
                                       class="btn btn-sm btn-outline-danger"
                                       onclick="return confirm('Delete this exam?')">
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
           class="btn btn-secondary mt-4">
            Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>
