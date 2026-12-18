
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

<title>ExamOra - Fee Plans</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
rel="stylesheet">

<style>

body {
    background: #f4f6fb;
    font-family: Arial, sans-serif;
}

.main-content {
    margin-left: 250px;
    padding: 30px;
}

.page-heading {
    font-weight: 700;
    color: #202b46;
}

.stat-card {
    background: white;
    padding: 22px;
    border-radius: 14px;
    box-shadow: 0 3px 15px rgba(0,0,0,.05);
    height: 100%;
}

.stat-icon {
    width: 48px;
    height: 48px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #edf1ff;
    color: #536dfe;
    font-size: 23px;
}

.content-card {
    background: white;
    padding: 25px;
    border-radius: 14px;
    margin-top: 25px;
    box-shadow: 0 3px 15px rgba(0,0,0,.05);
}

.form-control,
.form-select {
    padding: 11px;
    border-radius: 8px;
}

.table th {
    background: #f3f5fa;
    white-space: nowrap;
}

.table td {
    vertical-align: middle;
}

.status {
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 600;
}

.active-status {
    background: #d9f8e6;
    color: #16834b;
}

.inactive-status {
    background: #eeeeee;
    color: #555;
}

.price-box {
    background: #f4f6ff;
    border: 1px solid #dfe4ff;
    border-radius: 10px;
    padding: 15px;
}

@media(max-width: 900px) {
    .main-content {
        margin-left: 0;
        padding: 15px;
    }
}

</style>

</head>

<body>

<%@ include file="sidebar.jsp" %>

<div class="main-content">

    <!-- HEADER -->

    <div class="d-flex justify-content-between align-items-center mb-4">

        <div>
            <h2 class="page-heading">
                <i class="bi bi-wallet2"></i>
                Course Fee Plans
            </h2>

            <p class="text-muted">
                Manage course fees, batch types and faculty assignments.
            </p>
        </div>

        <button class="btn btn-primary"
                onclick="document.getElementById('planForm').scrollIntoView({behavior:'smooth'})">

            <i class="bi bi-plus-lg"></i>
            Add Fee Plan

        </button>

    </div>

    <!-- ALERTS -->

    <c:if test="${param.success == 'true'}">
        <div class="alert alert-success">
            Fee plan saved successfully!
        </div>
    </c:if>

    <c:if test="${param.deleted == 'true'}">
        <div class="alert alert-success">
            Fee plan deleted successfully!
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">
            ${error}
        </div>
    </c:if>

    <!-- DASHBOARD CARDS -->

    <div class="row g-3">

        <div class="col-md-4">
            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-layers"></i>
                </div>

                <p class="text-muted mt-3 mb-1">
                    Total Plans
                </p>

                <h3>${totalPlans}</h3>

            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-check-circle"></i>
                </div>

                <p class="text-muted mt-3 mb-1">
                    Active Plans
                </p>

                <h3>${activePlans}</h3>

            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-pause-circle"></i>
                </div>

                <p class="text-muted mt-3 mb-1">
                    Inactive Plans
                </p>

                <h3>${inactivePlans}</h3>

            </div>
        </div>

    </div>

    <!-- FEE PLAN FORM -->

    <div class="content-card" id="planForm">

        <h5 class="mb-4">

            <i class="bi bi-pencil-square"></i>

            <c:choose>

                <c:when test="${not empty plan.id}">
                    Edit Fee Plan
                </c:when>

                <c:otherwise>
                    Create New Fee Plan
                </c:otherwise>

            </c:choose>

        </h5>

        <form action="${pageContext.request.contextPath}/fee-plans/save"
              method="post">

            <input type="hidden"
                   name="id"
                   value="${plan.id}">

            <div class="row g-3">

                <!-- PLAN NAME -->

                <div class="col-md-6">

                    <label class="form-label">
                        Plan Name
                    </label>

                    <input type="text"
                           name="planName"
                           value="${plan.planName}"
                           class="form-control"
                           placeholder="Example: Java General Batch"
                           required>

                </div>

                <!-- COURSE -->

                <div class="col-md-6">

                    <label class="form-label">
                        Course
                    </label>

                    <select name="course"
                            class="form-select"
                            required>

                        <option value="">Select Course</option>

                        <option value="Java Full Stack"
                        ${plan.course == 'Java Full Stack' ? 'selected' : ''}>
                            Java Full Stack
                        </option>

                        <option value="Python Full Stack"
                        ${plan.course == 'Python Full Stack' ? 'selected' : ''}>
                            Python Full Stack
                        </option>

                        <option value="Web Development"
                        ${plan.course == 'Web Development' ? 'selected' : ''}>
                            Web Development
                        </option>

                        <option value="C Programming"
                        ${plan.course == 'C Programming' ? 'selected' : ''}>
                            C Programming
                        </option>

                        <option value="C++ Programming"
                        ${plan.course == 'C++ Programming' ? 'selected' : ''}>
                            C++ Programming
                        </option>

                        <option value="Data Structures"
                        ${plan.course == 'Data Structures' ? 'selected' : ''}>
                            Data Structures
                        </option>

                        <option value="Kids Coding"
                        ${plan.course == 'Kids Coding' ? 'selected' : ''}>
                            Kids Coding
                        </option>

                        <option value="Other"
                        ${plan.course == 'Other' ? 'selected' : ''}>
                            Other
                        </option>

                    </select>

                </div>

                <!-- BATCH TYPE -->

                <div class="col-md-6">

                    <label class="form-label">
                        Batch Type
                    </label>

                    <select name="batchType"
                            id="batchType"
                            class="form-select"
                            onchange="setBatchDetails()"
                            required>

                        <option value="">Select Batch</option>

                        <option value="GENERAL"
                        ${plan.batchType == 'GENERAL' ? 'selected' : ''}>
                            General Batch
                        </option>

                        <option value="CLUB"
                        ${plan.batchType == 'CLUB' ? 'selected' : ''}>
                            Club Batch
                        </option>

                        <option value="ONE_TO_ONE"
                        ${plan.batchType == 'ONE_TO_ONE' ? 'selected' : ''}>
                            1-to-1 Personal
                        </option>

                        <option value="SUPER_50"
                        ${plan.batchType == 'SUPER_50' ? 'selected' : ''}>
                            Super 50 Batch
                        </option>

                        <option value="KIDS"
                        ${plan.batchType == 'KIDS' ? 'selected' : ''}>
                            Kids Batch
                        </option>

                        <option value="ADVANCED"
                        ${plan.batchType == 'ADVANCED' ? 'selected' : ''}>
                            Advanced Batch
                        </option>

                    </select>

                </div>

                <!-- COURSE LEVEL -->

                <div class="col-md-6">

                    <label class="form-label">
                        Course Level
                    </label>

                    <select name="courseLevel"
                            class="form-select">

                        <option value="">Select Level</option>

                        <option value="Beginner"
                        ${plan.courseLevel == 'Beginner' ? 'selected' : ''}>
                            Beginner
                        </option>

                        <option value="Intermediate"
                        ${plan.courseLevel == 'Intermediate' ? 'selected' : ''}>
                            Intermediate
                        </option>

                        <option value="Advanced"
                        ${plan.courseLevel == 'Advanced' ? 'selected' : ''}>
                            Advanced
                        </option>

                    </select>

                </div>

                <!-- FEE -->

                <div class="col-md-6">

                    <label class="form-label">
                        Course Fees (₹)
                    </label>

                    <input type="number"
                           name="amount"
                           id="amount"
                           value="${plan.amount}"
                           class="form-control"
                           min="0.01"
                           step="0.01"
                           placeholder="Enter fee amount"
                           required>

                    <small class="text-muted">
                        Automatically suggested for General, Club and 1-to-1.
                        You can adjust the amount.
                    </small>

                </div>

                <!-- DISCOUNT -->

                <div class="col-md-6">

                    <label class="form-label">
                        Discount (₹)
                    </label>

                    <input type="number"
                           name="discount"
                           value="${plan.discount}"
                           class="form-control"
                           min="0"
                           step="0.01"
                           placeholder="Enter discount">

                </div>

                <!-- DURATION -->

                <div class="col-md-6">

                    <label class="form-label">
                        Duration
                    </label>

                    <select name="duration"
                            class="form-select"
                            required>

                        <option value="">Select Duration</option>

                        <option value="3 Months"
                        ${plan.duration == '3 Months' ? 'selected' : ''}>
                            3 Months
                        </option>

                        <option value="6 Months"
                        ${plan.duration == '6 Months' ? 'selected' : ''}>
                            6 Months
                        </option>

                        <option value="12 Months"
                        ${plan.duration == '12 Months' ? 'selected' : ''}>
                            12 Months
                        </option>

                        <option value="18 Months"
                        ${plan.duration == '18 Months' ? 'selected' : ''}>
                            18 Months
                        </option>

                        <option value="24 Months"
                        ${plan.duration == '24 Months' ? 'selected' : ''}>
                            24 Months
                        </option>

                    </select>

                </div>

                <!-- MAIN FACULTY -->

                <div class="col-md-6">

                    <label class="form-label">
                        Main Faculty
                    </label>

                    <input type="text"
                           name="facultyName"
                           value="${plan.facultyName}"
                           class="form-control"
                           placeholder="Enter main faculty name"
                           required>

                </div>

                <!-- ASSISTANT FACULTY -->

                <div class="col-md-6">

                    <label class="form-label">
                        Assistant Faculty / Mentor
                    </label>

                    <input type="text"
                           name="assistantFaculty"
                           value="${plan.assistantFaculty}"
                           class="form-control"
                           placeholder="Enter assistant faculty">

                </div>

                <!-- MAX STUDENTS -->

                <div class="col-md-6">

                    <label class="form-label">
                        Maximum Students
                    </label>

                    <input type="number"
                           name="maxStudents"
                           value="${plan.maxStudents}"
                           class="form-control"
                           min="1"
                           placeholder="Example: 30">

                </div>

                <!-- STATUS -->

                <div class="col-md-6">

                    <label class="form-label">
                        Plan Status
                    </label>

                    <select name="status"
                            class="form-select">

                        <option value="ACTIVE"
                        ${plan.status == 'ACTIVE' || empty plan.status ? 'selected' : ''}>
                            Active
                        </option>

                        <option value="INACTIVE"
                        ${plan.status == 'INACTIVE' ? 'selected' : ''}>
                            Inactive
                        </option>

                    </select>

                </div>

                <!-- DESCRIPTION -->

                <div class="col-12">

                    <label class="form-label">
                        Description
                    </label>

                    <textarea name="description"
                              class="form-control"
                              rows="3"
                              placeholder="Enter plan details">${plan.description}</textarea>

                </div>

            </div>

            <!-- FINAL PRICE PREVIEW -->

            <div class="price-box mt-4">

                <div class="d-flex justify-content-between">

                    <strong>Final Course Fee</strong>

                    <h4 class="text-primary mb-0">
                        ₹ <span id="finalAmount">0.00</span>
                    </h4>

                </div>

            </div>

            <!-- BUTTONS -->

            <div class="mt-4">

                <button type="submit"
                        class="btn btn-primary px-4">

                    <i class="bi bi-save"></i>
                    Save Fee Plan

                </button>

                <a href="${pageContext.request.contextPath}/fee-plans"
                   class="btn btn-secondary px-4">

                    Cancel

                </a>

            </div>

        </form>

    </div>

    <!-- SEARCH AND LIST -->

    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <h5 class="mb-0">
                All Course Fee Plans
            </h5>

            <form action="${pageContext.request.contextPath}/fee-plans/search"
                  method="get"
                  class="d-flex gap-2">

                <input type="text"
                       name="name"
                       value="${searchName}"
                       class="form-control"
                       placeholder="Search plan name..."
                       required>

                <button class="btn btn-primary">
                    <i class="bi bi-search"></i>
                </button>

                <a href="${pageContext.request.contextPath}/fee-plans"
                   class="btn btn-outline-secondary">
                    Reset
                </a>

            </form>

        </div>

        <div class="table-responsive">

            <table class="table table-hover">

                <thead>

                <tr>
                    <th>ID</th>
                    <th>Plan Name</th>
                    <th>Course</th>
                    <th>Batch</th>
                    <th>Amount</th>
                    <th>Discount</th>
                    <th>Final Fee</th>
                    <th>Duration</th>
                    <th>Main Faculty</th>
                    <th>Assistant</th>
                    <th>Max Students</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>

                </thead>

                <tbody>

                <c:forEach var="p" items="${plans}">

                    <tr>

                        <td>${p.id}</td>

                        <td>
                            <strong>${p.planName}</strong>
                        </td>

                        <td>${p.course}</td>

                        <td>${p.batchType}</td>

                        <td>₹ ${p.amount}</td>

                        <td>₹ ${p.discount}</td>

                        <td>
                            <strong class="text-success">
                                ₹ ${p.finalAmount}
                            </strong>
                        </td>

                        <td>${p.duration}</td>

                        <td>${p.facultyName}</td>

                        <td>${p.assistantFaculty}</td>

                        <td>${p.maxStudents}</td>

                        <td>

                            <c:choose>

                                <c:when test="${p.status == 'ACTIVE'}">

                                    <span class="status active-status">
                                        ACTIVE
                                    </span>

                                </c:when>

                                <c:otherwise>

                                    <span class="status inactive-status">
                                        INACTIVE
                                    </span>

                                </c:otherwise>

                            </c:choose>

                        </td>

                        <td>

                            <a href="${pageContext.request.contextPath}/fee-plans/edit/${p.id}"
                               class="btn btn-warning btn-sm">

                                <i class="bi bi-pencil"></i>

                            </a>

                            <a href="${pageContext.request.contextPath}/fee-plans/delete/${p.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Are you sure you want to delete this fee plan?')">

                                <i class="bi bi-trash"></i>

                            </a>

                        </td>

                    </tr>

                </c:forEach>

                <c:if test="${empty plans}">

                    <tr>

                        <td colspan="13"
                            class="text-center text-muted py-4">

                            No fee plans found.

                        </td>

                    </tr>

                </c:if>

                </tbody>

            </table>

        </div>

    </div>

</div>

<!-- JAVASCRIPT -->

<script>

function setBatchDetails() {

    const batch = document.getElementById("batchType");

    const amount = document.getElementById("amount");

    const prices = {

        "GENERAL": 500000,

        "CLUB": 700000,

        "ONE_TO_ONE": 250000

    };

    if (prices[batch.value] !== undefined) {

        amount.value = prices[batch.value];

    } else if (
        batch.value === "SUPER_50" ||
        batch.value === "KIDS" ||
        batch.value === "ADVANCED"
    ) {

        amount.value = "";

    }

    calculateFinalAmount();

}

function calculateFinalAmount() {

    const amount = parseFloat(
        document.getElementById("amount").value
    ) || 0;

    const discountInput = document.querySelector(
        'input[name="discount"]'
    );

    const discount = parseFloat(discountInput.value) || 0;

    const finalAmount = Math.max(0, amount - discount);

    document.getElementById("finalAmount").innerText =
        finalAmount.toLocaleString("en-IN", {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        });

}

document.getElementById("amount").addEventListener(
    "input", calculateFinalAmount
);

document.querySelector('input[name="discount"]').addEventListener(
    "input", calculateFinalAmount
);

calculateFinalAmount();

</script>

</body>
</html>
