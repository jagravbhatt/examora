```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Page</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #667eea, #764ba2);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: Arial, sans-serif;
    padding: 20px;
}

.register-box {
    background: white;
    padding: 35px;
    border-radius: 15px;
    width: 420px;
    box-shadow: 0px 10px 30px rgba(0,0,0,0.3);
}

.register-box h2 {
    text-align: center;
    color: #5a4fcf;
    font-weight: bold;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: gray;
    margin-bottom: 25px;
}

.form-control {
    height: 43px;
    border-radius: 8px;
    margin-bottom: 15px;
}

.btn-register {
    width: 100%;
    height: 45px;
    background: #667eea;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 17px;
    font-weight: bold;
}

.btn-register:hover {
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
    margin-top: 20px;
}
</style>

</head>

<body>

<div class="register-box">

    <h2>Create Account</h2>

    <p class="subtitle">Register your new account</p>

    <form action="${pageContext.request.contextPath}/register"
          method="post">

        <label class="form-label">Full Name</label>
        <input type="text"
               name="name"
               class="form-control"
               placeholder="Enter Full Name"
               required>

        <label class="form-label">Username</label>
        <input type="text"
               name="username"
               class="form-control"
               placeholder="Enter Username"
               required>

        <label class="form-label">Email Address</label>
        <input type="email"
               name="email"
               class="form-control"
               placeholder="Enter Email"
               required>

        <label class="form-label">Password</label>
        <input type="password"
               name="password"
               id="password"
               class="form-control"
               placeholder="Enter Password"
               minlength="6"
               required>

        <label class="form-label">Confirm Password</label>
        <input type="password"
               name="confirmPassword"
               id="confirmPassword"
               class="form-control"
               placeholder="Confirm Password"
               minlength="6"
               required>

        <button type="submit" class="btn-register">
            Register
        </button>

    </form>

    <div class="bottom-link">
        <p>Already have an account?
            <a href="${pageContext.request.contextPath}/">
                Login Here
            </a>
        </p>
    </div>

</div>

<script>
document.querySelector("form").addEventListener("submit", function(e) {

    var password = document.getElementById("password").value;
    var confirmPassword = document.getElementById("confirmPassword").value;

    if (password !== confirmPassword) {
        e.preventDefault();
        alert("Password and Confirm Password do not match!");
    }

});
</script>

</body>
</html>
```