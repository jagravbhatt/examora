
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Exam</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #667eea, #764ba2);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: Arial;
}

.form-box {
    background: white;
    padding: 35px;
    border-radius: 15px;
    width: 450px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    color: #5145cd;
    margin-bottom: 25px;
}

.form-control {
    margin-bottom: 15px;
    height: 43px;
}

.btn-update {
    width: 100%;
    background: #667eea;
    color: white;
    padding: 10px;
    border: none;
    border-radius: 8px;
}
</style>

</head>

<body>

<div class="form-box">

    <h2>Update Exam</h2>

    <form action="${pageContext.request.contextPath}/exam/update"
          method="post">

        <input type="hidden" name="id" value="${exam.id}">

        <label>Exam Name</label>
        <input type="text" name="examName"
               value="${exam.examName}"
               class="form-control" required>

        <label>Subject</label>
        <input type="text" name="subject"
               value="${exam.subject}"
               class="form-control" required>

        <label>Exam Date</label>
        <input type="date" name="examDate"
               value="${exam.examDate}"
               class="form-control" required>

        <label>Duration (Minutes)</label>
        <input type="number" name="duration"
               value="${exam.duration}"
               class="form-control" required>

        <label>Total Marks</label>
        <input type="number" name="totalMarks"
               value="${exam.totalMarks}"
               class="form-control" required>

        <button type="submit" class="btn-update">
            Update Exam
        </button>

    </form>

    <div class="text-center mt-3">
        <a href="${pageContext.request.contextPath}/exams">
            Back to All Exams
        </a>
    </div>

</div>

</body>
</html>
