<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Live Now</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f7fb;
            font-family: Arial, sans-serif;
        }

        .live-container {
            margin: 80px auto;
            max-width: 700px;
            background: white;
            padding: 35px;
            border-radius: 20px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        .live-heading {
            color: #059669;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="live-container text-center">

        <h2 class="live-heading">LIVE EXAM PORTAL</h2>

        <hr>

        <h4>Currently Active Exams</h4>

        <p class="text-muted">
            Welcome to ExamOra Live Examination System.
        </p>

        <h1 class="text-success">0</h1>

        <p>Currently Active Students</p>

        <a href="/dashboard" class="btn btn-success">
            Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>