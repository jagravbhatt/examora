
<!DOCTYPE html>
<html>
<head>
    <title>Marks Saved Successfully</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow p-4">

        <h2 class="text-success">Marks Submitted Successfully!</h2>

        <p><b>Student Name:</b> ${studentName}</p>
        <p><b>Enrollment Number:</b> ${enrollmentNumber}</p>
        <p><b>Exam Name:</b> ${examName}</p>
        <p><b>Total Marks:</b> ${totalMarks}</p>
        <p><b>Obtained Marks:</b> ${obtainedMarks}</p>
        <p><b>Percentage:</b> ${percentage}%</p>

        <a href="${pageContext.request.contextPath}/offline-marks"
           class="btn btn-primary">Enter More Marks</a>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn btn-secondary mt-2">Dashboard</a>

    </div>
</div>

</body>
</html>
