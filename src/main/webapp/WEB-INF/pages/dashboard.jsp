<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
</head>
<body>
<%
    com.khajahub.model.UserModel _currentUser =
        (com.khajahub.model.UserModel) session.getAttribute("loggedInUser");
    @SuppressWarnings("unchecked")
    java.util.Map<Integer, com.khajahub.model.CartItem> _navCart =
        (java.util.Map<Integer, com.khajahub.model.CartItem>) session.getAttribute("cart");
    int _cartCount = 0;
    if (_navCart != null) {
        for (com.khajahub.model.CartItem _ci : _navCart.values()) _cartCount += _ci.getQuantity();
    }
    String _reqURI = request.getRequestURI();
%>
<header class="site-header">
    <div class="container hdr-inner">
        <a class="brand" href="<%=request.getContextPath()%>/home">&#127843; KhajaHub</a>
        <% if (_currentUser != null && !"admin".equals(_currentUser.getRole())) { %>
        <nav class="nav">
            <a href="<%=request.getContextPath()%>/home"   class="nav-link<%= _reqURI.endsWith("/home")   ? " active" : "" %>">Home</a>
            <a href="<%=request.getContextPath()%>/menu"   class="nav-link<%= _reqURI.endsWith("/menu")   ? " active" : "" %>">Menu</a>
            <a href="<%=request.getContextPath()%>/orders" class="nav-link<%= _reqURI.endsWith("/orders") ? " active" : "" %>">Orders</a>
            <a href="<%=request.getContextPath()%>/menu" class="nav-cart-icon">
                &#128722;
                <% if (_cartCount > 0) { %><span class="cart-badge"><%= _cartCount %></span><% } %>
            </a>
        </nav>
        <div class="nav-user-area">
            <span class="nav-user">&#128100; <%=_currentUser.getFullName()%></span>
            <a class="btn-logout" href="<%=request.getContextPath()%>/logout">Logout</a>
        </div>
        <% } else if (_currentUser != null) { %>
        <nav class="nav">
            <a href="<%=request.getContextPath()%>/dashboard" class="nav-link active">Admin Panel</a>
        </nav>
        <div class="nav-user-area">
            <span class="nav-user">&#128100; <%=_currentUser.getFullName()%></span>
            <a class="btn-logout" href="<%=request.getContextPath()%>/logout">Logout</a>
        </div>
        <% } %>
    </div>
</header>
<main class="main">
    <section class="card center">
        <h1>Dashboard</h1>
        <p class="subtitle">Welcome, ${displayName}.</p>
        <p>You are logged in successfully.</p>
        <p><a href="${pageContext.request.contextPath}/logout">Logout</a></p>
    </section>
</main>
<footer class="site-footer">
    <div class="container">&copy; 2026 KhajaHub &ndash; Campus Canteen Management System</div>
</footer>
</body>
</html>
