<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login &ndash; KhajaHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>
<main class="main auth-main">
    <section class="card">
        <h1>🍛 Welcome Back</h1>
        <p class="subtitle">Sign in to KhajaHub and order your favourite Nepali food.</p>

        <% String _err = (String) request.getAttribute("errorMessage"); String _suc = (String) request.getAttribute("successMessage"); %>
        <% if (_err != null && !_err.isEmpty()) { %><div class="alert alert-error"><%= _err %></div><% } %>
        <% if (_suc != null && !_suc.isEmpty()) { %><div class="alert alert-success"><%= _suc %></div><% } %>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" placeholder="name@example.com" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="********" required>
            </div>
            <button class="btn btn-primary" type="submit">Sign In</button>
        </form>
        <p class="center">No account? <a href="${pageContext.request.contextPath}/register">Create one</a></p>
        <p class="center hint">Admin: admin@khajahub.com / admin123</p>
    </section>
</main>
<footer class="site-footer">
    <div class="container">&copy; 2026 KhajaHub &ndash; Campus Canteen Management System</div>
</footer>
</body>
</html>
