<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><sitemesh:write property="title">Quản trị</sitemesh:write></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <sitemesh:write property="head"/>
</head>
<body class="bg-light d-flex flex-column min-vh-100">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="<c:url value='/admin/home'/>">Admin Panel</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/admin/home'/>">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/admin/categories/searchpaginated'/>">Danh mục</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/admin/users/searchpaginated'/>">Người dùng</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/'/>">Trang Web</a>
                </li>
            </ul>
            <ul class="navbar-nav ms-auto align-items-center">
                <c:if test="${sessionScope.currentUser != null}">
                    <li class="nav-item me-3 text-white">
                        Bạn đang đăng nhập với tên <strong>${sessionScope.currentUser.fullName}</strong>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-outline-danger btn-sm" href="<c:url value='/logout'/>">Thoát</a>
                    </li>
                </c:if>
            </ul>
        </div>
    </div>
</nav>

<main class="container my-4 flex-grow-1">
    <sitemesh:write property="body"/>
</main>

<footer class="bg-white border-top py-3 text-center text-muted small">
    <div class="container">Admin Area &mdash; WEPR330479</div>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
