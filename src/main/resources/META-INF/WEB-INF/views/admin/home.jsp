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
        <p class="text-muted">Xin chào <strong>${sessionScope.currentUser.fullName}</strong>.</p>
        <div class="d-flex flex-wrap gap-2 mt-3">
            <a href="<c:url value='/admin/categories/searchpaginated'/>" class="btn btn-primary">
                Quản lý Danh mục (Category)
            </a>
            <a href="<c:url value='/admin/users/searchpaginated'/>" class="btn btn-outline-primary">
                Quản lý Người dùng (User)
            </a>
        </div>
    </div>
</div>
</body>
</html>
