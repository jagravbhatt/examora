
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>

    <h2>Exam Management System Login</h2>

    <form action="${pageContext.request.contextPath}/login"
          method="post">

        Username:
        <input type="text" name="username" required>
        <br><br>

        Password:
        <input type="password" name="password" required>
        <br><br>

        <button type="submit">Login</button>

    </form>

    <% if ("true".equals(request.getParameter("error"))) { %>
        <p style="color:red;">Invalid Username or Password!</p>
    <% } %>

</body>
</html>
