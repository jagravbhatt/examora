```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <title>All Exams</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        body {
            background: #f4f6fb;
            font-family: Arial, sans-serif;
            color: #252b3b;
        }

        .main-container {
            padding: 35px;
        }

        .page-title {
            font-weight: 700;
            font-size: 27px;
        }

        .page-subtitle {
            color: #8b93a5;
            font-size: 14px;
        }

        .exam-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 3px 15px rgba(0,0,0,.05);
        }

        .create-btn {
            background: #5145dc;
            color: white;
            border: none;
            padding: 11px 18px;
            border-radius: 9px;
            text-decoration: none;
            font-weight: 600;
        }

        .create-btn:hover {
            background: #4034bd;
            color: white;
        }

        .table thead th {
            background: #202b45;
            color: white;
            padding: 16px;
            font-size: 13px;
            white-space: nowrap;
        }

        .table tbody td {
            padding: 17px 16px;
            vertical-align: middle;
            font-size: 14px;
        }

        .table tbody tr:hover {
            background: #f8f9ff;
        }

        .exam-id {
            background: #edf0ff;
            color: #5145dc;
            padding: 6px 10px;
            border-radius: 7px;
            font-weight: bold;
        }

        .edit-btn {
            background: #edf2ff;
            color: #5145dc;
            border: none;
            padding: 7px 12px;
            border-radius: 7px;
            text-decoration: none;
            font-size: 13px;
        }

        .edit-btn:hover {
            background: #5145dc;
            color: white;
        }

        .delete-btn {
            background: #fff0f0;
            color: #dc3545;
            border: none;
            padding: 7px 12px;
            border-radius: 7px;
            font-size: 13px;
        }

        .delete-btn:hover {
            background: #dc3545;
            color: white;
        }

        .back-btn {
            color: #5145dc;
            text-decoration: none;
            font-weight: 600;
        }

        @media(max-width: 768px) {
            .main-container {
                padding: 15px;
            }

            .exam-card {
                padding: 15px;
            }
        }

    </style>

</head>

<body>
<div class="container-fluid main-container">

    <!-- PAGE HEADING -->

    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

        <div>

            <h2 class="page-title">

                <i class="bi bi-file-earmark-text text-primary"></i>
                All Exams

            </h2>

            <p class="page-subtitle mb-0">
                View, manage and organize all your examinations.
            </p>

        </div>

        <a href="${pageContext.request.contextPath}/exam/new"
           class="create-btn">

            <i class="bi bi-plus-lg"></i>
            Create New Exam

        </a>

    </div>


    <!-- EXAM TABLE -->

    <div class="exam-card">

        <div class="d-flex justify-content-between align-items-center mb-4">

            <h5 class="fw-bold mb-0">
                Examination List
            </h5>

            <span class="badge bg-primary-subtle text-primary p-2">
                All Records
            </span>

        </div>


        <div class="table-responsive">

            <table class="table table-hover align-middle mb-0">

                <thead>

                    <tr>

                        <th>ID</th>
                        <th>Exam Name</th>
                        <th>Subject</th>
                        <th>Duration</th>
                        <th>Total Marks</th>
                        <th class="text-center">Action</th>

                    </tr>

                </thead>


                <tbody>

                    <c:forEach var="exam" items="${exams}">

                        <tr>

                            <td>

                                <span class="exam-id">
                                    ${exam.id}
                                </span>

                            </td>


                            <td class="fw-semibold">

                                ${exam.examName}

                            </td>


                            <td>

                                <span class="badge bg-info-subtle text-info-emphasis">
                                    ${exam.subject}
                                </span>

                            </td>


                            <td>

                                <i class="bi bi-clock text-secondary"></i>
                                ${exam.duration} Minutes

                            </td>


                            <td class="fw-semibold">

                                ${exam.totalMarks}

                            </td>


                            <!-- EDIT AND DELETE BUTTONS -->

                            <td class="text-center">

                                <!-- Edit Button -->

                                <a href="${pageContext.request.contextPath}/exam/edit/${exam.id}"
                                   class="edit-btn">

                                    <i class="bi bi-pencil-square"></i>
                                    Edit

                                </a>


                                <!-- Delete Button -->

                                <form action="${pageContext.request.contextPath}/exam/delete/${exam.id}"
                                      method="post"
                                      style="display:inline;"
                                      onsubmit="return confirm('Are you sure you want to delete this exam?');">

                                    <button type="submit" class="delete-btn">

                                        <i class="bi bi-trash"></i>
                                        Delete

                                    </button>

                                </form>

                            </td>

                        </tr>

                    </c:forEach>


                    <!-- NO EXAMS FOUND -->

                    <c:if test="${empty exams}">

                        <tr>

                            <td colspan="6" class="text-center py-5">

                                <i class="bi bi-folder2-open fs-1 text-secondary"></i>

                                <h6 class="mt-3">
                                    No Exams Found
                                </h6>

                                <p class="text-secondary">
                                    Create your first exam to get started.
                                </p>

                            </td>

                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>

    </div>


    <!-- BACK BUTTON -->

    <div class="mt-4">

        <a href="${pageContext.request.contextPath}/dashboard"
           class="back-btn">

            <i class="bi bi-arrow-left"></i>
            Back to Dashboard

        </a>

    </div>

</div>

</body>
</html>
