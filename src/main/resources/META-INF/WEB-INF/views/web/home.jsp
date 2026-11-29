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

<div class="p-4 mb-4 bg-white rounded-3 shadow-sm">
    <div class="container-fluid py-2">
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
                        <a href="<c:url value='/admin/users/searchpaginated'/>" class="btn btn-outline-primary">
                            Quản lý người dùng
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

<div class="card shadow-sm border-0">
    <div class="card-body">
        <h4 class="fw-bold mb-3">Tìm kiếm &amp; Danh sách danh mục</h4>
        <div class="row mb-3 g-2 align-items-center">
            <div class="col-md-6">
                <form action="<c:url value='/'/>" method="get" class="d-flex gap-2">
                    <input type="hidden" name="size" value="${categoryPage.size}"/>
                    <input type="text" class="form-control form-control-sm" name="name"
                           value="${name}" placeholder="Nhập tên danh mục để tìm..."/>
                    <button type="submit" class="btn btn-primary btn-sm">Tìm kiếm</button>
                    <c:if test="${not empty name}">
                        <a href="<c:url value='/?size=${categoryPage.size}'/>" class="btn btn-outline-secondary btn-sm">Xóa lọc</a>
                    </c:if>
                </form>
            </div>
            <div class="col-md-6 text-md-end">
                <form action="<c:url value='/'/>" method="get" class="d-inline-flex align-items-center gap-2">
                    <input type="hidden" name="name" value="${name}"/>
                    <label for="size" class="form-label mb-0 small">Số dòng/trang:</label>
                    <select name="size" id="size" class="form-select form-select-sm w-auto" onchange="this.form.submit()">
                        <option ${categoryPage.size == 3 ? 'selected' : ''} value="3">3</option>
                        <option ${categoryPage.size == 5 ? 'selected' : ''} value="5">5</option>
                        <option ${categoryPage.size == 10 ? 'selected' : ''} value="10">10</option>
                    </select>
                </form>
            </div>
        </div>

        <c:if test="${!categoryPage.hasContent()}">
            <div class="alert alert-warning mb-0">Không tìm thấy danh mục nào.</div>
        </c:if>

        <c:if test="${categoryPage.hasContent()}">
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>STT</th>
                        <th>Hình ảnh</th>
                        <th>Tên danh mục</th>
                        <th>Trạng thái</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${categoryPage.content}" var="cate" varStatus="STT">
                        <tr>
                            <td>${categoryPage.number * categoryPage.size + STT.index + 1}</td>
                            <td>${cate.images}</td>
                            <td>${cate.name}</td>
                            <td>
                                <span class="badge ${cate.status == 1 ? 'bg-success' : 'bg-secondary'}">
                                    ${cate.status == 1 ? 'Hoạt động' : 'Ẩn'}
                                </span>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <c:if test="${categoryPage.totalPages > 1}">
                <nav aria-label="Page navigation">
                    <ul class="pagination pagination-sm justify-content-center mb-0">
                        <c:forEach items="${pageNumbers}" var="pageNumber">
                            <li class="${pageNumber == categoryPage.number + 1 ? 'page-item active' : 'page-item'}">
                                <a class="page-link"
                                   href="<c:url value='/?name=${name}&size=${categoryPage.size}&page=${pageNumber}'/>">${pageNumber}</a>
                            </li>
                        </c:forEach>
                    </ul>
                </nav>
            </c:if>
        </c:if>
    </div>
</div>
</body>
</html>
