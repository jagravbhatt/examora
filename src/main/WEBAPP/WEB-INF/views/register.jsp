
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <title>ExamOra - Create Account</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea, #764ba2);
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: Arial, sans-serif;
            padding: 25px 12px;
        }

        .register-container {
            background: white;
            width: 100%;
            max-width: 525px;
            padding: 35px 45px;
            border-radius: 15px;
            box-shadow: 0 10px 35px rgba(0,0,0,0.15);
        }

        .register-title {
            text-align: center;
            color: #5949c7;
            font-size: 38px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .register-subtitle {
            text-align: center;
            color: #888;
            font-size: 18px;
            margin-bottom: 32px;
        }

        .form-label {
            font-size: 18px;
            color: #333;
            margin-bottom: 10px;
        }

        .form-control,
        .form-select {
            height: 54px;
            border-radius: 10px;
            font-size: 17px;
            padding: 10px 15px;
            margin-bottom: 18px;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.15rem rgba(102,126,234,.20);
        }

        .register-btn {
            width: 100%;
            height: 55px;
            background: #667eea;
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 19px;
            font-weight: bold;
            margin-top: 3px;
        }

        .register-btn:hover {
            background: #5145bd;
        }

        .login-link {
            text-align: center;
            margin-top: 27px;
            font-size: 17px;
        }

        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        @media(max-width: 576px) {

            .register-container {
                padding: 30px 22px;
            }

            .register-title {
                font-size: 31px;
            }

        }

    </style>

</head>

<body>

<div class="register-container">

    <!-- HEADING -->

    <h1 class="register-title">Create Account</h1>

    <p class="register-subtitle">
        Register your new account
    </p>

    <!-- SUCCESS MESSAGE -->

    <c:if test="${not empty success}">
        <div class="alert alert-success">
            <c:out value="${success}"/>
        </div>
    </c:if>

    <!-- ERROR MESSAGE -->

    <c:if test="${not empty error}">
        <div class="alert alert-danger">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <!-- REGISTRATION FORM -->

    <form action="${pageContext.request.contextPath}/register"
          method="post">

        <!-- FULL NAME -->

        <label class="form-label">Full Name</label>

        <input type="text"
               name="fullName"
               class="form-control"
               placeholder="Enter Full Name"
               required>

        <!-- USERNAME -->

        <label class="form-label">Username</label>

        <input type="text"
               name="username"
               class="form-control"
               placeholder="Enter Username"
               required>

        <!-- ROLE -->

        <label class="form-label">Register As</label>

        <select name="role"
                class="form-select"
                required>

            <option value="STUDENT">Student</option>

            <option value="FACULTY">Faculty</option>

        </select>

        <!-- EMAIL -->

        <label class="form-label">Email Address</label>

        <input type="email"
               name="email"
               class="form-control"
               placeholder="Enter Email Address"
               required>

        <!-- PASSWORD -->

        <label class="form-label">Password</label>

        <input type="password"
               name="password"
               class="form-control"
               placeholder="Enter Password"
               minlength="8"
               required>

        <!-- CONFIRM PASSWORD -->

        <label class="form-label">Confirm Password</label>

        <input type="password"
               name="confirmPassword"
               class="form-control"
               placeholder="Confirm Password"
               minlength="8"
               required>

        <!-- CSRF TOKEN -->

        <input type="hidden"
               name="${_csrf.parameterName}"
               value="${_csrf.token}">

        <!-- REGISTER BUTTON -->

        <button type="submit" class="register-btn">
            Register
        </button>

    </form>

    <!-- LOGIN LINK -->

    <div class="login-link">

        Already have an account?

        <a href="${pageContext.request.contextPath}/login">
            Login Here
        </a>

    </div>

</div>

</body>
</html>
