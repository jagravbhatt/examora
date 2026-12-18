<!DOCTYPE html>
<html>
<head>
    <title>Offline Marks Entry</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2><i class="bi bi-pencil-square"></i> Offline Marks Entry</h2>
    <p>Enter marks obtained by students in offline examinations.</p>

    <div class="card shadow mt-4">
        <div class="card-body">

            <form action="${pageContext.request.contextPath}/offline-marks/save"
                  method="post">

                <div class="mb-3">
                    <label class="form-label">Student Name</label>
                    <input type="text" name="studentName"
                           class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Enrollment Number</label>
                    <input type="text" name="enrollmentNumber"
                           class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Exam Name</label>
                    <input type="text" name="examName"
                           class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Total Marks</label>
                    <input type="number" name="totalMarks"
                           class="form-control" min="1" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Obtained Marks</label>
                    <input type="number" name="obtainedMarks"
                           class="form-control" min="0" required>
                </div>

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i> Save Marks
                </button>

                <a href="${pageContext.request.contextPath}/dashboard"
                   class="btn btn-secondary">
                    Back to Dashboard
                </a>

            </form>

        </div>
    </div>

</div>

</body>
</html>