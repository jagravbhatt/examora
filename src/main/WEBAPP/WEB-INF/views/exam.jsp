
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create New Exam | ExamOra</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #f4f6fb;
    font-family: Arial, sans-serif;
    color: #263248;
}

/* SIDEBAR */
.sidebar {
    width: 255px;
    height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
    background: linear-gradient(180deg, #111a36, #172544);
    color: white;
    padding: 22px 15px;
    overflow-y: auto;
    z-index: 1000;
    box-shadow: 4px 0 15px rgba(0,0,0,.08);
}

.brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 5px 10px 25px;
    border-bottom: 1px solid rgba(255,255,255,.12);
    margin-bottom: 22px;
}

.brand-icon {
    width: 43px;
    height: 43px;
    border-radius: 12px;
    background: linear-gradient(135deg,#6256dc,#2878f0);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 22px;
    flex-shrink: 0;
}

.brand h4 {
    font-size: 21px;
    margin: 0;
    font-weight: 700;
}

.brand small {
    color: #aebbd5;
    font-size: 11px;
}

.profile {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    background: rgba(255,255,255,.08);
    border-radius: 12px;
    margin-bottom: 25px;
}

.profile-avatar {
    width: 38px;
    height: 38px;
    border-radius: 50%;
    background: #6256dc;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    flex-shrink: 0;
}

.profile strong {
    display: block;
    font-size: 13px;
}

.profile small {
    color: #aebbd5;
    font-size: 11px;
}

.menu-title {
    color: #8494b4;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 1.2px;
    padding: 10px 12px;
    text-transform: uppercase;
}

.sidebar a {
    display: flex;
    align-items: center;
    gap: 13px;
    color: #cbd5e8;
    text-decoration: none;
    padding: 12px 14px;
    margin-bottom: 5px;
    border-radius: 9px;
    font-size: 13px;
    transition: .25s;
}

.sidebar a i {
    font-size: 17px;
    width: 20px;
    flex-shrink: 0;
}

.sidebar a:hover,
.sidebar a.active {
    background: linear-gradient(120deg,#5145dc,#2878f0);
    color: white;
}

/* MAIN CONTENT */
.main-content {
    margin-left: 255px;
    padding: 30px;
    min-height: 100vh;
}

.page-wrapper {
    max-width: 850px;
    margin: 15px auto;
}

.form-card {
    background: #fff;
    border-radius: 16px;
    overflow: hidden;
    border: none;
    box-shadow: 0 8px 30px rgba(31,45,80,.09);
}

.form-header {
    background: linear-gradient(120deg,#5145dc,#2878f0);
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
    background: linear-gradient(120deg,#5145dc,#2878f0);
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

/* RESPONSIVE SIDEBAR */
@media(max-width: 900px) {
    .sidebar {
        width: 65px;
        padding: 15px 8px;
    }

    .brand {
        justify-content: center;
        padding: 5px 0 20px;
    }

    .brand h4,
    .brand small,
    .profile div:last-child,
    .menu-title,
    .sidebar a span {
        display: none;
    }

    .profile {
        justify-content: center;
        padding: 8px 0;
    }

    .sidebar a {
        justify-content: center;
        padding: 13px 5px;
    }

    .sidebar a i {
        width: auto;
        font-size: 19px;
    }

    .main-content {
        margin-left: 65px;
        padding: 20px 15px;
    }
}

@media(max-width: 576px) {
    .page-wrapper {
        margin: 5px auto;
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

<!-- ================= SIDEBAR ================= -->

<aside class="sidebar">

    <div class="brand">
        <div class="brand-icon">
            <i class="bi bi-mortarboard-fill"></i>
        </div>

        <div>
            <h4>ExamOra</h4>
            <small>The Future of Examinations</small>
        </div>
    </div>

    <div class="profile">
        <div class="profile-avatar">A</div>

        <div>
            <strong>${empty sessionScope.username ? 'Admin' : sessionScope.username}</strong>
            <small>Administrator</small>
        </div>
    </div>

    <!-- ACADEMIC -->
    <div class="menu-title">Academic</div>

    <a href="${pageContext.request.contextPath}/dashboard">
        <i class="bi bi-grid"></i>
        <span>Dashboard</span>
    </a>

    <a href="${pageContext.request.contextPath}/students">
        <i class="bi bi-people"></i>
        <span>Students</span>
    </a>

    <a href="${pageContext.request.contextPath}/batches">
        <i class="bi bi-collection"></i>
        <span>Batches</span>
    </a>

    <a href="${pageContext.request.contextPath}/attendance">
        <i class="bi bi-calendar-check"></i>
        <span>Attendance</span>
    </a>

    <!-- FINANCE -->
    <div class="menu-title">Finance</div>

    <a href="${pageContext.request.contextPath}/fees">
        <i class="bi bi-wallet2"></i>
        <span>Fees</span>
    </a>

    <a href="${pageContext.request.contextPath}/fee-plans">
        <i class="bi bi-card-list"></i>
        <span>Fee Plans</span>
    </a>

    <a href="${pageContext.request.contextPath}/payroll">
        <i class="bi bi-cash-stack"></i>
        <span>Payroll</span>
    </a>

    <a href="${pageContext.request.contextPath}/expenses">
        <i class="bi bi-receipt"></i>
        <span>Expenses</span>
    </a>

    <!-- MANAGEMENT -->
    <div class="menu-title">Management</div>

    <a href="${pageContext.request.contextPath}/exams" class="active">
        <i class="bi bi-file-earmark-text"></i>
        <span>Examinations</span>
    </a>

    <a href="${pageContext.request.contextPath}/questionbank">
        <i class="bi bi-journal-bookmark"></i>
        <span>Question Bank</span>
    </a>

    <a href="${pageContext.request.contextPath}/reports">
        <i class="bi bi-bar-chart"></i>
        <span>Reports</span>
    </a>

</aside>

<!-- ================= MAIN CONTENT ================= -->

<main class="main-content">

<div class="page-wrapper">

    <!-- PAGE HEADING -->
    <div class="mb-4">

        <a href="${pageContext.request.contextPath}/dashboard"
           class="text-decoration-none text-secondary small">

            <i class="bi bi-arrow-left"></i>
            Back to <u>Dashboard</u>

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
                                Back to <u>Dashboard</u>

                            </a>

                        </div>

                    </div>

                </div>

            </form>

        </div>
    </div>

    <!-- FOOTER -->
    <p class="text-center text-secondary small mt-4">
        <i class="bi bi-shield-check text-success"></i>
        ExamOra — Examination Management System
    </p>

</div>

</main>

</body>
</html>
