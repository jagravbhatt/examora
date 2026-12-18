<!DOCTYPE html>
<html>
<head>
    <title>Analytics Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2>Analytics Dashboard</h2>
    <p>Exam performance overview</p>

    <div class="row mt-4">

        <div class="col-md-4">
            <div class="card p-4 shadow">
                <h5>Total Exams</h5>
                <h2>${totalExams}</h2>
            </div>
        </div>

    </div>

    <a href="${pageContext.request.contextPath}/dashboard"
       class="btn btn-primary mt-4">
        Back to Dashboard
    </a>

</div>

</body>
</html>