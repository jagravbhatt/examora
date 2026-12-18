
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Batch Management</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6fa;
            font-family: Arial, sans-serif;
        }

        .main-content {
            padding: 30px;
        }

        .content-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .page-title {
            font-weight: 700;
            margin-bottom: 25px;
        }
    </style>
</head>

<body>

<div class="container-fluid main-content">

    <h2 class="page-title">Batch Management</h2>

    <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <!-- ADD / UPDATE BATCH -->

    <div class="content-card">

        <h4>
            <c:choose>
                <c:when test="${not empty batch.id}">
                    Update Batch
                </c:when>
                <c:otherwise>
                    Create New Batch
                </c:otherwise>
            </c:choose>
        </h4>

        <c:choose>
            <c:when test="${not empty batch.id}">
                <form method="post"
                      action="${pageContext.request.contextPath}/batches/update/${batch.id}">
            </c:when>

            <c:otherwise>
                <form method="post"
                      action="${pageContext.request.contextPath}/batches/save">
            </c:otherwise>
        </c:choose>

            <input type="hidden"
                   name="${_csrf.parameterName}"
                   value="${_csrf.token}">

            <div class="row mt-3">

                <div class="col-md-4 mb-3">
                    <label class="form-label">Batch Name</label>
                    <input type="text" name="batchName"
                           class="form-control"
                           value="${batch.batchName}" required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">Course Name</label>
                    <input type="text" name="courseName"
                           class="form-control"
                           value="${batch.courseName}" required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">Trainer Name</label>
                    <input type="text" name="trainerName"
                           class="form-control"
                           value="${batch.trainerName}" required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">Start Date</label>
                    <input type="date" name="startDate"
                           class="form-control"
                           value="${batch.startDate}" required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">End Date</label>
                    <input type="date" name="endDate"
                           class="form-control"
                           value="${batch.endDate}" required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">Start Time</label>
                    <input type="time" name="startTime"
                           class="form-control"
                           value="${batch.startTime}" required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">End Time</label>
                    <input type="time" name="endTime"
                           class="form-control"
                           value="${batch.endTime}" required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">Batch Capacity</label>
                    <input type="number" name="capacity"
                           class="form-control"
                           value="${batch.capacity}"
                           min="1" required>
                </div>

                <!-- TEACHING MODE -->

                <div class="col-md-4 mb-3">
                    <label class="form-label">Teaching Mode</label>

                    <select name="teachingMode"
                            class="form-select" required>

                        <option value="">Select Teaching Mode</option>

                        <option value="ONLINE"
                            <c:if test="${batch.teachingMode == 'ONLINE'}">
                                selected
                            </c:if>>
                            Online
                        </option>

                        <option value="OFFLINE"
                            <c:if test="${batch.teachingMode == 'OFFLINE'}">
                                selected
                            </c:if>>
                            Offline
                        </option>

                        <option value="HYBRID"
                            <c:if test="${batch.teachingMode == 'HYBRID'}">
                                selected
                            </c:if>>
                            Hybrid
                        </option>

                    </select>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label">Status</label>

                    <select name="status" class="form-select" required>

                        <option value="Active"
                            <c:if test="${batch.status == 'Active'}">
                                selected
                            </c:if>>
                            Active
                        </option>

                        <option value="Inactive"
                            <c:if test="${batch.status == 'Inactive'}">
                                selected
                            </c:if>>
                            Inactive
                        </option>

                        <option value="Completed"
                            <c:if test="${batch.status == 'Completed'}">
                                selected
                            </c:if>>
                            Completed
                        </option>

                    </select>
                </div>

            </div>

            <button type="submit" class="btn btn-primary">
                <c:choose>
                    <c:when test="${not empty batch.id}">
                        Update Batch
                    </c:when>
                    <c:otherwise>
                        Save Batch
                    </c:otherwise>
                </c:choose>
            </button>

            <c:if test="${not empty batch.id}">
                <a href="${pageContext.request.contextPath}/batches"
                   class="btn btn-secondary">
                    Cancel
                </a>
            </c:if>

        </form>

    </div>

    <!-- BATCH LIST -->

    <div class="content-card">

        <h4>All Batches</h4>

        <p>Total Batches: <strong>${totalBatches}</strong></p>

        <div class="table-responsive">

            <table class="table table-bordered table-hover">

                <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Batch Name</th>
                        <th>Course</th>
                        <th>Trainer</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th>Time</th>
                        <th>Capacity</th>
                        <th>Teaching Mode</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach items="${batches}" var="b">

                        <tr>
                            <td>${b.id}</td>
                            <td>${b.batchName}</td>
                            <td>${b.courseName}</td>
                            <td>${b.trainerName}</td>
                            <td>${b.startDate}</td>
                            <td>${b.endDate}</td>

                            <td>
                                ${b.startTime} - ${b.endTime}
                            </td>

                            <td>${b.capacity}</td>

                            <!-- TEACHING MODE DISPLAY -->

                            <td>
                                <c:choose>
                                    <c:when test="${b.teachingMode == 'ONLINE'}">
                                        <span class="badge bg-primary">
                                            Online
                                        </span>
                                    </c:when>

                                    <c:when test="${b.teachingMode == 'OFFLINE'}">
                                        <span class="badge bg-success">
                                            Offline
                                        </span>
                                    </c:when>

                                    <c:when test="${b.teachingMode == 'HYBRID'}">
                                        <span class="badge bg-warning text-dark">
                                            Hybrid
                                        </span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="badge bg-secondary">
                                            Not Set
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>${b.status}</td>

                            <td>
                                <a href="${pageContext.request.contextPath}/batches/edit/${b.id}"
                                   class="btn btn-sm btn-warning">
                                    Edit
                                </a>

                                <form method="post"
                                      action="${pageContext.request.contextPath}/batches/delete/${b.id}"
                                      style="display:inline;">

                                    <input type="hidden"
                                           name="${_csrf.parameterName}"
                                           value="${_csrf.token}">

                                    <button type="submit"
                                            class="btn btn-sm btn-danger"
                                            onclick="return confirm('Are you sure you want to delete this batch?')">
                                        Delete
                                    </button>
                                </form>
                            </td>

                        </tr>

                    </c:forEach>

                    <c:if test="${empty batches}">
                        <tr>
                            <td colspan="11" class="text-center">
                                No batches found.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>

        </div>
    </div>

</div>

</body>
</html>
