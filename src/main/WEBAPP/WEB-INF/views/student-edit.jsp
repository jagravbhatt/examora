
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Update Student</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f3f4fc;
            font-family: Arial, sans-serif;
        }

        .edit-card {
            background: white;
            max-width: 750px;
            margin: 55px auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,.06);
        }

        .edit-card h3 {
            font-weight: 700;
            margin-bottom: 25px;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="edit-card">

        <h3>Update Student</h3>

        <form action="${pageContext.request.contextPath}/students/update/${student.id}"
              method="post">

            <div class="row g-3">

                <div class="col-md-6">
                    <label class="form-label">Student ID</label>
                    <input type="text" class="form-control"
                           value="${student.id}" readonly>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Student Name</label>
                    <input type="text" name="studentName"
                           class="form-control"
                           value="${student.studentName}" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Email</label>
                    <input type="email" name="email"
                           class="form-control"
                           value="${student.email}" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Phone</label>
                    <input type="text" name="phone"
                           class="form-control"
                           value="${student.phone}">
                </div>

                <div class="col-md-6">
                    <label class="form-label">Gender</label>
                    <select name="gender" class="form-select">
                        <option value="Male" ${student.gender == 'Male' ? 'selected' : ''}>Male</option>
                        <option value="Female" ${student.gender == 'Female' ? 'selected' : ''}>Female</option>
                        <option value="Other" ${student.gender == 'Other' ? 'selected' : ''}>Other</option>
                    </select>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Course</label>
                    <input type="text" name="course"
                           class="form-control"
                           value="${student.course}" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Status</label>
                    <select name="status" class="form-select">
                        <option value="ACTIVE" ${student.status == 'ACTIVE' ? 'selected' : ''}>Active</option>
                        <option value="INACTIVE" ${student.status == 'INACTIVE' ? 'selected' : ''}>Inactive</option>
                    </select>
                </div>

            </div>

            <div class="mt-4 d-flex gap-2">
                <button type="submit" class="btn btn-primary">
                    Save Changes
                </button>

                <a href="${pageContext.request.contextPath}/students"
                   class="btn btn-secondary">
                    Cancel
                </a>
            </div>

        </form>

    </div>

</div>

</body>
</html>
