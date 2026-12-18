
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Create New Exam | Testing Institute</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6fb;
            font-family: Arial, sans-serif;
            color: #263248;
        }

        .page-wrapper {
            max-width: 850px;
            margin: 45px auto;
            padding: 0 15px;
        }

        .form-card {
            background: #fff;
            border-radius: 16px;
            overflow: hidden;
            border: none;
            box-shadow: 0 8px 30px rgba(31, 45, 80, .09);
        }

        .form-header {
            background: linear-gradient(120deg, #5145dc, #2878f0);
            color: white;
            padding: 27px 30px;
        }

        .form-header h2 {
            font-size: 26px;
            font-weight: 700;
            margin: 0;
        }

        .form-header p {
            font-size: 13px;
            margin: 7px 0 0;
            color: #e5eaff;
        }

        .form-body {
            padding: 35px 30px;
        }

        .form-label {
            font-weight: 600;
            font-size: 14px;
            margin-bottom: 9px;
        }

        .input-group-text {
            background: #f7f8fc;
            color: #6256dc;
            border-color: #e1e5ed;
            padding: 12px 15px;
        }

        .form-control {
            border-color: #e1e5ed;
            padding: 13px 14px;
            font-size: 14px;
            border-radius: 8px;
        }

        .input-group .form-control {
            border-radius: 0 8px 8px 0;
        }

        .input-group .input-group-text {
            border-radius: 8px 0 0 8px;
        }

        .form-control:focus {
            border-color: #6256dc;
            box-shadow: 0 0 0 .2rem rgba(98,86,220,.10);
        }

        .form-section-title {
            font-size: 15px;
            font-weight: 700;
            margin-bottom: 22px;
            color: #344054;
        }

        .save-btn {
            background: linear-gradient(120deg, #5145dc, #2878f0);
            color: white;
            border: none;
            border-radius: 9px;
            padding: 14px;
            font-size: 16px;
            font-weight: 600;
            transition: .2s;
        }

        .save-btn:hover {
            color: white;
            opacity: .92;
            transform: translateY(-1px);
        }

        .draft-btn {
            background: #f0a500;
            color: white;
            border: none;
            border-radius: 9px;
            padding: 14px;
            font-size: 16px;
            font-weight: 600;
        }

        .draft-btn:hover {
            background: #dc9700;
            color: white;
        }

        .back-btn {
            border: 1px solid #d8deea;
            background: white;
            color: #475467;
            border-radius: 9px;
            padding: 13px;
            font-weight: 600;
            text-decoration: none;
            display: block;
            text-align: center;
        }

        .back-btn:hover {
            background: #f4f6fb;
            color: #5145dc;
        }

        .form-footer {
            border-top: 1px solid #edf0f5;
            padding-top: 22px;
            margin-top: 28px;
        }

        .required {
            color: #dc3545;
        }

        @media(max-width: 576px) {
            .page-wrapper {
                margin: 20px auto;
            }

            .form-header {
                padding: 22px;
            }

            .form-body {
                padding: 24px 18px;
            }

            .form-header h2 {
                font-size: 22px;
            }
        }
    </style>
</head>

<body>

<div class="page-wrapper">

    <!-- PAGE HEADING -->
    <div class="mb-4">

        <a href="${pageContext.request.contextPath}/dashboard"
           class="text-decoration-none text-secondary small">

            <i class="bi bi-arrow-left"></i>
            Back to Dashboard

        </a>

        <h4 class="fw-bold mt-3 mb-1">
            Examination Management
        </h4>

        <p class="text-secondary small mb-0">
            Create and configure a new examination.
        </p>

    </div>

    <!-- FORM CARD -->
    <div class="card form-card">

        <!-- HEADER -->
        <div class="form-header">

            <div class="d-flex align-items-center gap-3">

                <div class="bg-white bg-opacity-25 rounded-3 p-3">
                    <i class="bi bi-file-earmark-plus fs-3"></i>
                </div>

                <div>
                    <h2>Create New Exam</h2>
                    <p>Enter the examination details below.</p>
                </div>

            </div>

        </div>

        <!-- FORM BODY -->
        <div class="form-body">

            <form action="${pageContext.request.contextPath}/exam/save"
                  method="post">

                <div class="form-section-title">
                    <i class="bi bi-info-circle text-primary me-2"></i>
                    Basic Exam Information
                </div>

                <!-- EXAM NAME -->
                <div class="mb-4">

                    <label class="form-label">
                        Exam Name <span class="required">*</span>
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-file-text"></i>
                        </span>

                        <input type="text"
                               name="examName"
                               class="form-control"
                               placeholder="Enter exam name"
                               required
                               maxlength="100">

                    </div>

                </div>

                <!-- SUBJECT -->
                <div class="mb-4">

                    <label class="form-label">
                        Subject <span class="required">*</span>
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-book"></i>
                        </span>

                        <input type="text"
                               name="subject"
                               class="form-control"
                               placeholder="Enter subject name"
                               required
                               maxlength="100">

                    </div>

                </div>

                <!-- EXAM DATE -->
                <div class="mb-4">

                    <label class="form-label">
                        Exam Date
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-calendar"></i>
                        </span>

                        <input type="date"
                               name="examDate"
                               class="form-control">

                    </div>

                </div>

                <!-- DURATION -->
                <div class="mb-4">

                    <label class="form-label">
                        Duration (Minutes) <span class="required">*</span>
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-clock"></i>
                        </span>

                        <input type="number"
                               name="duration"
                               class="form-control"
                               placeholder="Example: 60"
                               min="1"
                               required>

                    </div>

                    <small class="text-secondary">
                        Enter the total examination time in minutes.
                    </small>

                </div>

                <!-- TOTAL MARKS -->
                <div class="mb-4">

                    <label class="form-label">
                        Total Marks <span class="required">*</span>
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-award"></i>
                        </span>

                        <input type="number"
                               name="totalMarks"
                               class="form-control"
                               placeholder="Example: 100"
                               min="1"
                               required>

                    </div>

                </div>

                <!-- BUTTONS -->
                <div class="form-footer">

                    <div class="row g-3">

                        <div class="col-md-6">

                            <button type="submit"
                                    formaction="${pageContext.request.contextPath}/exam/save"
                                    class="btn save-btn w-100">

                                <i class="bi bi-calendar-check me-2"></i>
                                Schedule Exam

                            </button>

                        </div>

                        <div class="col-md-6">

                            <button type="submit"
                                    formaction="${pageContext.request.contextPath}/exam/save-draft"
                                    class="btn draft-btn w-100">

                                <i class="bi bi-file-earmark me-2"></i>
                                Save as Draft

                            </button>

                        </div>

                        <div class="col-12">

                            <a href="${pageContext.request.contextPath}/dashboard"
                               class="back-btn">

                                <i class="bi bi-arrow-left me-2"></i>
                                Back to Dashboard

                            </a>

                        </div>

                    </div>

                </div>

            </form>

        </div>

    </div>

    <p class="text-center text-secondary small mt-4">

        <i class="bi bi-shield-check text-success"></i>
        Testing Institute — Examination Management System

    </p>

</div>

</body>
</html>
