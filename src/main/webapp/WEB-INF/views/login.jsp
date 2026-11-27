<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card mx-auto shadow" style="max-width:400px">
        <div class="card-body">

            <h3 class="text-center mb-4">Employee Login</h3>

            <form action="${pageContext.request.contextPath}/login"
                  method="post">

                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}"/>

                <div class="mb-3">
                    <label>Username</label>
                    <input type="text" name="username"
                           class="form-control" required>
                </div>

                <div class="mb-3">
                    <label>Password</label>
                    <input type="password" name="password"
                           class="form-control" required>
                </div>

                <button type="submit"
                        class="btn btn-primary w-100">
                    Login
                </button>
            </form>

            <p class="text-danger mt-3">
                ${param.error != null ? 'Invalid username or password' : ''}
            </p>

        </div>
    </div>
</div>

</body>
</html>