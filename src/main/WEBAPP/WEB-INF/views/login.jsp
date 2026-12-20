
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #111e39, #5145df);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: Arial, sans-serif;
            padding: 15px;
        }

        .login-box {
            width: 430px;
            max-width: 100%;
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 10px 35px #0003;
        }

        .logo {
            color: #5145df;
            font-size: 30px;
            font-weight: bold;
        }

        .role-btn {
            width: 50%;
            padding: 13px;
            border: 1px solid #ddd;
            background: white;
            border-radius: 9px;
            font-weight: bold;
        }

        .role-btn.active {
            background: #5145df;
            color: white;
        }

        .login-btn {
            background: #5145df;
            color: white;
            width: 100%;
            padding: 12px;
        }

        .login-btn:hover {
            background: #4034c5;
            color: white;
        }
    </style>
</head>

<body>

<div class="login-box">

    <!-- HEADER -->
    <div class="text-center mb-4">
        <div class="logo">ExamOra</div>
        <h4 class="mt-2">Welcome Back!</h4>
        <p class="text-muted">Select your login type</p>
    </div>

    <!-- ROLE SELECTION -->
    <div class="d-flex gap-2 mb-4">

        <button type="button"
                id="studentBtn"
                class="role-btn active"
                onclick="selectRole('STUDENT')">
            🎓 Student
        </button>

        <button type="button"
                id="facultyBtn"
                class="role-btn"
                onclick="selectRole('FACULTY')">
            👨‍🏫 Faculty
        </button>

    </div>

    <!-- LOGIN FORM -->
    <form action="${pageContext.request.contextPath}/login"
          method="post">

        <!-- SPRING SECURITY CSRF TOKEN -->
        <input type="hidden"
               name="${_csrf.parameterName}"
               value="${_csrf.token}">

        <!-- SELECTED ROLE -->
        <input type="hidden"
               name="role"
               id="role"
               value="STUDENT">

        <!-- USERNAME -->
        <div class="mb-3">
            <label class="form-label">Username</label>

            <input type="text"
                   name="username"
                   class="form-control"
                   placeholder="Enter username"
                   autocomplete="username"
                   required>
        </div>

        <!-- PASSWORD -->
        <div class="mb-3">
            <label class="form-label">Password</label>

            <input type="password"
                   name="password"
                   class="form-control"
                   placeholder="Enter password"
                   autocomplete="current-password"
                   required>
        </div>

        <!-- LOGIN BUTTON -->
        <button type="submit" class="btn login-btn">
            Login
        </button>

        <!-- LOGIN ERROR -->
        <c:if test="${param.error != null}">
            <p class="text-danger text-center mt-3">
                Invalid username or password.
            </p>
        </c:if>

        <c:if test="${param.logout != null}">
            <p class="text-success text-center mt-3">
                You have been logged out successfully.
            </p>
        </c:if>

    </form>

    <hr>

    <!-- REGISTER LINK -->
    <div class="text-center">
        <p>Don't have an account?</p>

        <a href="${pageContext.request.contextPath}/register"
           class="btn btn-outline-primary w-100">
            Register New Account
        </a>
    </div>

</div>

<script>

    function selectRole(role) {

        document.getElementById("role").value = role;

        document.getElementById("studentBtn")
            .classList.toggle("active", role === "STUDENT");

        document.getElementById("facultyBtn")
            .classList.toggle("active", role === "FACULTY");
    }

</script>

</body>
</html>
