<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <title>Trang chủ</title>
</head>
<body>
<c:if test="${not empty error}">
    <div class="alert alert-danger">${error}</div>
</c:if>

<div class="p-5 mb-4 bg-white rounded-3 shadow-sm">
    <div class="container-fluid py-3">
        <h1 class="display-6 fw-bold">Chào mừng đến với BT5 Web</h1>
        <c:choose>
            <c:when test="${sessionScope.currentUser != null}">
                <p class="lead mt-3">
                    Bạn đang đăng nhập với tài khoản: <strong>${sessionScope.currentUser.fullName}</strong>
                    (<code>${sessionScope.currentUser.username}</code> - ${sessionScope.currentUser.email}).
                </p>
                <div class="d-flex gap-2 mt-3">
                    <c:if test="${sessionScope.currentUser.role.name == 'ADMIN'}">
                        <a href="<c:url value='/admin/categories/searchpaginated'/>" class="btn btn-primary">
                            Quản lý danh mục
                        </a>
                    </c:if>
                    <form action="<c:url value='/logout'/>" method="post" class="d-inline">
                        <button type="submit" class="btn btn-outline-danger">Đăng xuất</button>
                    </form>
                </div>
            </c:when>
            <c:otherwise>
                <p class="lead mt-3">
                    Vui lòng đăng nhập hoặc đăng ký tài khoản mới để sử dụng đầy đủ các chức năng.
                </p>
                <div class="d-flex gap-2 mt-3">
                    <a href="<c:url value='/login'/>" class="btn btn-primary">Đăng nhập</a>
                    <a href="<c:url value='/register'/>" class="btn btn-outline-primary">Đăng ký tài khoản</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>
