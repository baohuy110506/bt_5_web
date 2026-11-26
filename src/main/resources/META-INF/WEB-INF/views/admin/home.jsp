<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
</head>
<body>
<div class="card shadow-sm border-0">
    <div class="card-body p-4">
        <h2 class="fw-bold">Trang quản trị</h2>
        <p class="text-muted">Xin chào ${sessionScope.currentUser.fullName}.</p>
        <a href="<c:url value='/admin/categories/searchpaginated'/>" class="btn btn-primary">
            Danh sách &amp; Tìm kiếm Danh mục
        </a>
    </div>
</div>
</body>
</html>
