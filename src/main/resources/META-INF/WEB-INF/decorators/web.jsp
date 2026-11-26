<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><sitemesh:write property="title">Trang chủ</sitemesh:write></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <sitemesh:write property="head"/>
</head>
<body class="bg-light d-flex flex-column min-vh-100">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="<c:url value='/'/>">BT5 Web</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#webNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="webNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/'/>">Trang chủ</a>
                </li>
                <c:if test="${sessionScope.currentUser != null && sessionScope.currentUser.role.name == 'ADMIN'}">
                    <li class="nav-item">
                        <a class="nav-link" href="<c:url value='/admin/categories/searchpaginated'/>">Quản lý danh mục</a>
                    </li>
                </c:if>
            </ul>
            <ul class="navbar-nav ms-auto align-items-center">
                <c:choose>
                    <c:when test="${sessionScope.currentUser != null}">
                        <li class="nav-item me-3 text-white">
                            Xin chào, <strong>${sessionScope.currentUser.fullName}</strong>
                            <span class="badge bg-light text-primary ms-1">${sessionScope.currentUser.role.name}</span>
                        </li>
                        <li class="nav-item">
                            <form action="<c:url value='/logout'/>" method="post" class="d-inline">
                                <button type="submit" class="btn btn-outline-light btn-sm">Đăng xuất</button>
                            </form>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item me-2">
                            <a class="btn btn-outline-light btn-sm" href="<c:url value='/login'/>">Đăng nhập</a>
                        </li>
                        <li class="nav-item">
                            <a class="btn btn-warning btn-sm" href="<c:url value='/register'/>">Đăng ký</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<main class="container my-4 flex-grow-1">
    <sitemesh:write property="body"/>
</main>

<footer class="bg-white border-top py-3 text-center text-muted small">
    <div class="container">WEPR330479 &mdash; Spring Boot JSP &amp; SiteMesh 3</div>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
