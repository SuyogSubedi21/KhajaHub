<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register &ndash; KhajaHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css">
</head>
<body>
<main class="main auth-main">
    <section class="card">
        <h1>👤 Create Account</h1>
        <p class="subtitle">Join KhajaHub and start ordering campus food today.</p>

        <% String _err = (String) request.getAttribute("errorMessage"); %>
        <% if (_err != null && !_err.isEmpty()) { %><div class="alert alert-error"><%= _err %></div><% } %>

        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-group">
                <label for="fullName">Full Name</label>
                <input type="text" id="fullName" name="fullName" placeholder="Your full name" required>
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" placeholder="name@example.com" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Choose a password" required>
            </div>
            <button class="btn btn-primary" type="submit">Create Account</button>
        </form>
        <p class="center">Already have an account? <a href="${pageContext.request.contextPath}/login">Sign in</a></p>
    </section>
</main>
<footer class="site-footer">
    <div class="container">&copy; 2026 KhajaHub &ndash; Campus Canteen Management System</div>
</footer>
</body>
</html>
