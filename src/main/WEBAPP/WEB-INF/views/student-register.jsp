<form action="${pageContext.request.contextPath}/student/register"
      method="post">

    <div class="mb-3">
        <label>Full Name</label>
        <input type="text" name="fullName"
               class="form-control" required>
    </div>

    <div class="mb-3">
        <label>Username</label>
        <input type="text" name="username"
               class="form-control" required>
    </div>

    <div class="mb-3">
        <label>Email</label>
        <input type="email" name="email"
               class="form-control" required>
    </div>

    <div class="mb-3">
        <label>Password</label>
        <input type="password" name="password"
               class="form-control" required>
    </div>

    <div class="mb-3">
        <label>Confirm Password</label>
        <input type="password" name="confirmPassword"
               class="form-control" required>
    </div>

    <input type="hidden" name="role" value="STUDENT">

    <button type="submit" class="btn btn-primary w-100">
        Register
    </button>

</form>