
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            background: linear-gradient(135deg, #4938d9, #392f91);
            font-family: Arial, sans-serif;
        }

        .login-container {
            width: 100%;
            max-width: 700px;
            background: white;
            padding: 35px 50px 50px;
            border-radius: 0 0 30px 30px;
        }

        h2 {
            text-align: center;
            color: #4938d9;
            margin-bottom: 25px;
        }

        .roles {
            display: flex;
            gap: 12px;
            margin-bottom: 28px;
        }

        .role-btn {
            flex: 1;
            padding: 18px 10px;
            border: 1px solid #ddd;
            border-radius: 13px;
            background: white;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
        }

        .role-btn.active {
            background: #513ee0;
            color: white;
            border-color: #513ee0;
        }

        label {
            display: block;
            font-size: 20px;
            margin: 18px 0 10px;
        }

        input {
            width: 100%;
            padding: 18px;
            border: 1px solid #ddd;
            border-radius: 12px;
            background: #eaf0fc;
            font-size: 16px;
        }

        .login-btn {
            width: 100%;
            padding: 18px;
            margin-top: 25px;
            background: #513ee0;
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 20px;
            cursor: pointer;
        }

        .login-btn:hover {
            background: #392db5;
        }

        hr {
            margin: 30px 0;
            border: 0;
            border-top: 1px solid #ddd;
        }

        .register-text {
            text-align: center;
            font-size: 20px;
            margin-bottom: 30px;
        }

        .register-btn {
            display: block;
            width: 100%;
            text-align: center;
            text-decoration: none;
            padding: 15px;
            margin-top: 12px;
            border: 1px solid #2587d4;
            color: #2587d4;
            border-radius: 12px;
            font-size: 18px;
        }

        .register-btn:hover {
            background: #2587d4;
            color: white;
        }

        .message {
            text-align: center;
            margin: 12px 0;
            font-size: 15px;
        }

        .error {
            color: red;
        }

        .success {
            color: green;
        }

        @media(max-width: 550px) {
            .login-container {
                padding: 25px 20px 35px;
            }

            .role-btn {
                font-size: 15px;
                padding: 14px 5px;
            }
        }
    </style>
</head>

<body>

<div class="login-container">

    <h2>ExamOra Login</h2>

    <div class="roles">

        <button type="button"
                class="role-btn active"
                id="studentBtn"
                onclick="selectRole('STUDENT')">
            Student
        </button>

        <button type="button"
                class="role-btn"
                id="facultyBtn"
                onclick="selectRole('FACULTY')">
            Faculty
        </button>

        <button type="button"
                class="role-btn"
                id="adminBtn"
                onclick="selectRole('ADMIN')">
            Admin
        </button>

    </div>

    <% if ("true".equals(request.getParameter("error"))) { %>
        <p class="message error">
            Invalid username, password or role.
        </p>
    <% } %>

    <% if ("true".equals(request.getParameter("registered"))) { %>
        <p class="message success">
            Registration successful! Please login.
        </p>
    <% } %>

    <% if ("true".equals(request.getParameter("logout"))) { %>
        <p class="message success">
            You have logged out successfully.
        </p>
    <% } %>

    <form id="loginForm"
          action="${pageContext.request.contextPath}/student/login"
          method="post">

        <input type="hidden"
               name="${_csrf.parameterName}"
               value="${_csrf.token}">

        <input type="hidden"
               id="selectedRole"
               name="role"
               value="STUDENT">

        <label>Username</label>

        <input type="text"
               name="username"
               placeholder="Enter Username"
               required>

        <label>Password</label>

        <input type="password"
               name="password"
               placeholder="Enter Password"
               required>

        <button type="submit" class="login-btn">
            Login
        </button>

    </form>

    <hr>

    <div class="register-text">
        Don't have an account?
    </div>

    <a href="${pageContext.request.contextPath}/student/register?role=STUDENT"
       class="register-btn">
        Register New Student Account
    </a>

    <a href="${pageContext.request.contextPath}/register?role=FACULTY"
       class="register-btn">
        Register New Faculty Account
    </a>

</div>

<script>

function selectRole(role) {

    document.getElementById("selectedRole").value = role;

    document.getElementById("studentBtn").classList.remove("active");
    document.getElementById("facultyBtn").classList.remove("active");
    document.getElementById("adminBtn").classList.remove("active");

    if (role === "STUDENT") {

        document.getElementById("studentBtn").classList.add("active");

        document.getElementById("loginForm").action =
            "${pageContext.request.contextPath}/student/login";
    }

    else if (role === "FACULTY") {

        document.getElementById("facultyBtn").classList.add("active");

        document.getElementById("loginForm").action =
            "${pageContext.request.contextPath}/login";
    }

    else if (role === "ADMIN") {

        document.getElementById("adminBtn").classList.add("active");

        document.getElementById("loginForm").action =
            "${pageContext.request.contextPath}/login";
    }
}

window.addEventListener("DOMContentLoaded", function() {

    const params = new URLSearchParams(window.location.search);
    const role = params.get("role");

    if (role === "FACULTY" || role === "ADMIN") {
        selectRole(role);
    } else {
        selectRole("STUDENT");
    }

});

</script>

</body>
</html>
