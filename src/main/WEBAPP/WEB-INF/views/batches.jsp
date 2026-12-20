<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Batch Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            background: #f3f4fc;
            font-family: Arial, sans-serif;
            color: #26324b;
        }

        .main {
            padding: 30px;
            max-width: 1600px;
            margin: auto;
        }

        .page-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            gap: 15px;
        }

        .page-heading h2 {
            font-weight: 700;
            margin-bottom: 5px;
        }

        .page-heading p {
            color: #77808f;
            margin: 0;
        }

        .card-box {
            background: white;
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 5px 18px rgba(0,0,0,.05);
        }

        .stat-card {
            background: white;
            padding: 22px;
            border-radius: 15px;
            box-shadow: 0 5px 18px rgba(0,0,0,.05);
        }

        .stat-card h2 {
            color: #6654dc;
            font-size: 32px;
            margin-top: 10px;
        }

        .form-label {
            font-weight: 600;
            font-size: 13px;
        }

        .form-control, .form-select {
            padding: 11px;
            border-radius: 8px;
        }

        .table th {
            background: #212529;
            color: white;
            white-space: nowrap;
            padding: 13px;
        }

        .table td {
            padding: 12px;
            vertical-align: middle;
        }

        .badge {
            padding: 7px 11px;
            font-size: 12px;
        }

        .action-btn {
            border: none;
            padding: 6px 10px;
            border-radius: 6px;
            color: white;
            margin-right: 4px;
        }

        .edit-btn {
            background: #0d6efd;
        }

        .delete-btn {
            background: #dc3545;
        }

        .search-box {
            margin-bottom: 20px;
        }

        @media(max-width:768px) {
            .main {
                padding: 15px;
            }

            .page-heading {
                align-items: flex-start;
                flex-direction: column;
            }

            .card-box {
                padding: 16px;
            }
        }
    </style>
</head>

<body>

<div class="main">

    <!-- PAGE HEADER -->
    <div class="page-heading">
        <div>
            <h2>Batch Management</h2>
            <p>Add, update, delete and manage your batches.</p>
        </div>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn btn-primary">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <!-- MESSAGES -->
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">
            ${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show">
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- STATISTICS -->
    <div class="row g-4 mb-4">

        <div class="col-md-6">
            <div class="stat-card">
                <h5>Total Batches</h5>
                <h2>${totalBatches}</h2>
            </div>
        </div>

        <div class="col-md-6">
            <div class="stat-card">
                <h5>Active Batches</h5>
                <h2>${activeBatches}</h2>
            </div>
        </div>

    </div>

    <!-- ADD / UPDATE FORM -->
    <div class="card-box">

        <c:choose>
            <c:when test="${not empty batch.id}">
                <h4 class="mb-4">
                    <i class="bi bi-pencil-square text-primary"></i>
                    Update Batch
                </h4>
            </c:when>
            <c:otherwise>
                <h4 class="mb-4">
                    <i class="bi bi-plus-circle text-primary"></i>
                    Add New Batch
                </h4>
            </c:otherwise>
        </c:choose>

        <c:choose>
            <c:when test="${not empty batch.id}">
                <form action="${pageContext.request.contextPath}/batches/update/${batch.id}"
                      method="post">
            </c:when>
            <c:otherwise>
                <form action="${pageContext.request.contextPath}/batches/save"
                      method="post">
            </c:otherwise>
        </c:choose>

            <div class="row g-3">

                <div class="col-md-4">
                    <label class="form-label">Batch Name</label>
                    <input type="text" name="batchName" class="form-control"
                           value="<c:out value='${batch.batchName}'/>"
                           placeholder="Enter batch name" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Course</label>
                    <input type="text" name="courseName" class="form-control"
                           value="<c:out value='${batch.courseName}'/>"
                           placeholder="Java / Python / Full Stack" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Faculty</label>
                    <input type="text" name="trainerName" class="form-control"
                           value="<c:out value='${batch.trainerName}'/>"
                           placeholder="Faculty name" required>
                </div>

                <div class="col-md-3">
                    <label class="form-label">Start Date</label>
                    <input type="date" name="startDate" class="form-control"
                           value="${batch.startDate}" required>
                </div>

                <div class="col-md-3">
                    <label class="form-label">End Date</label>
                    <input type="date" name="endDate" class="form-control"
                           value="${batch.endDate}" required>
                </div>

                <div class="col-md-3">
                    <label class="form-label">Start Time</label>
                    <input type="time" name="startTime" class="form-control"
                           value="${batch.startTime}" required>
                </div>

                <div class="col-md-3">
                    <label class="form-label">End Time</label>
                    <input type="time" name="endTime" class="form-control"
                           value="${batch.endTime}" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Number of Students</label>
                    <input type="number" name="capacity" class="form-control"
                           value="${batch.capacity}"
                           min="1" placeholder="Enter student capacity" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Teaching Mode</label>
                    <select name="teachingMode" class="form-select" required>
                        <option value="">Select Mode</option>
                        <option value="Online"
                            ${batch.teachingMode == 'Online' ? 'selected' : ''}>Online</option>
                        <option value="Offline"
                            ${batch.teachingMode == 'Offline' ? 'selected' : ''}>Offline</option>
                        <option value="Hybrid"
                            ${batch.teachingMode == 'Hybrid' ? 'selected' : ''}>Hybrid</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Status</label>
                    <select name="status" class="form-select" required>
                        <option value="">Select Status</option>
                        <option value="Active"
                            ${batch.status == 'Active' ? 'selected' : ''}>Active</option>
                        <option value="Inactive"
                            ${batch.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
                    </select>
                </div>

                <div class="col-12 mt-4">
                    <c:choose>
                        <c:when test="${not empty batch.id}">
                            <button type="submit" class="btn btn-success px-4">
                                <i class="bi bi-check-circle"></i> Update Batch
                            </button>

                            <a href="${pageContext.request.contextPath}/batches"
                               class="btn btn-secondary px-4">
                                Cancel
                            </a>
                        </c:when>
                        <c:otherwise>
                            <button type="submit" class="btn btn-primary px-4">
                                <i class="bi bi-plus-circle"></i> Add Batch
                            </button>

                            <button type="reset" class="btn btn-secondary px-4">
                                Clear
                            </button>
                        </c:otherwise>
                    </c:choose>
                </div>

            </div>
        </form>
    </div>

    <!-- BATCH TABLE -->
    <div class="card-box">

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h4 class="mb-0">Batch Information</h4>
            <span class="badge bg-primary">Database Records</span>
        </div>

        <input type="text" id="searchBatch"
               class="form-control search-box"
               placeholder="Search batch, course, faculty or status...">

        <div class="table-responsive">

            <table class="table table-bordered table-striped" id="batchTable">

                <thead>
                    <tr>
                        <th>Batch ID</th>
                        <th>Batch Name</th>
                        <th>Course</th>
                        <th>Faculty</th>
                        <th>Timing</th>
                        <th>Students</th>
                        <th>Teaching Mode</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="b" items="${batches}">
                        <tr>

                            <td>${b.id}</td>
                            <td><strong><c:out value="${b.batchName}"/></strong></td>
                            <td><c:out value="${b.courseName}"/></td>
                            <td><c:out value="${b.trainerName}"/></td>

                            <td>
                                ${b.startTime} - ${b.endTime}
                            </td>

                            <td>${b.capacity}</td>

                            <td>
                                <c:choose>
                                    <c:when test="${b.teachingMode == 'Online'}">
                                        <span class="badge bg-primary">Online</span>
                                    </c:when>
                                    <c:when test="${b.teachingMode == 'Offline'}">
                                        <span class="badge bg-success">Offline</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark">Hybrid</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${b.status == 'Active'}">
                                        <span class="badge bg-success">Active</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td class="text-nowrap">

                                <a href="${pageContext.request.contextPath}/batches/edit/${b.id}"
                                   class="action-btn edit-btn">
                                    <i class="bi bi-pencil-square"></i>
                                </a>

                                <form action="${pageContext.request.contextPath}/batches/delete/${b.id}"
                                      method="post"
                                      style="display:inline;"
                                      onsubmit="return confirm('Are you sure you want to delete this batch?');">

                                    <button type="submit" class="action-btn delete-btn">
                                        <i class="bi bi-trash"></i>
                                    </button>

                                </form>

                            </td>

                        </tr>
                    </c:forEach>

                    <c:if test="${empty batches}">
                        <tr>
                            <td colspan="9" class="text-center text-muted py-4">
                                No batches found. Add your first batch above.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>

        </div>
    </div>

    <div class="text-center text-secondary small mb-3">
        © 2026 ExamOra. All Rights Reserved.
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // SEARCH BATCHES
    document.getElementById("searchBatch").addEventListener("keyup", function () {

        let searchValue = this.value.toLowerCase();

        document.querySelectorAll("#batchTable tbody tr").forEach(function(row) {

            let rowText = row.innerText.toLowerCase();

            row.style.display = rowText.includes(searchValue) ? "" : "none";
        });
    });
</script>

</body>
</html>	