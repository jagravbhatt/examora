```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #667eea, #764ba2);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: Arial, sans-serif;
}

.login-box {
    background: white;
    padding: 40px;
    border-radius: 15px;
    width: 400px;
    box-shadow: 0px 10px 30px rgba(0,0,0,0.3);
}

.login-box h2 {
    text-align: center;
    color: #5a4fcf;
    font-weight: bold;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: gray;
    margin-bottom: 30px;
}

.form-control {
    height: 45px;
    border-radius: 8px;
    margin-bottom: 18px;
}

.btn-login {
    width: 100%;
    height: 45px;
    background: #667eea;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 17px;
    font-weight: bold;
}

.btn-login:hover {
    background: #5145cd;
    color: white;
}

a {
    color: #667eea;
    text-decoration: none;
}

a:hover {
    text-decoration: underline;
}

.bottom-link {
    text-align: center;
    margin-top: 22px;
}
</style>

</head>

<body>

<div class="login-box">

    <h2>Welcome Back!</h2>

    <p class="subtitle">Login to your account</p>

    <!-- Login Form -->
    <form action="${pageContext.request.contextPath}/login"
          method="post">

        <label class="form-label">Username</label>

        <input type="text"
               name="username"
               class="form-control"
               placeholder="Enter Username"
               required>

        <label class="form-label">Password</label>

        <input type="password"
               name="password"
               class="form-control"
               placeholder="Enter Password"
               required>

        <!-- Forgot Password -->
        <div class="text-end mb-3">

            <a href="${pageContext.request.contextPath}/forgot-password">
                Forgot Password?
            </a>

        </div>

        <!-- Login Button -->
        <button type="submit" class="btn-login">
            Login
        </button>

    </form>

    <!-- Error Message -->
    <%
        String error = request.getParameter("error");
        if ("true".equals(error)) {
    %>

        <div class="alert alert-danger mt-3 text-center">
            Invalid Username or Password!
        </div>

    <%
        }
    %>

    <!-- Register Link -->
    <div class="bottom-link">

        <p>Don't have an account?
            <a href="${pageContext.request.contextPath}/register">
                Register Now
            </a>
        </p>

    </div>

</div>

</body>
</html>
```