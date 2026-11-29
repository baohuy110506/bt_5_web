<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <title>Quản lý người dùng</title>
</head>
<body>
<div class="card shadow-sm border-0">
    <div class="card-body">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4 class="mb-0 fw-bold">Danh sách người dùng</h4>
            <a href="<c:url value='/admin/users/add'/>" class="btn btn-primary btn-sm">+ Thêm người dùng</a>
        </div>

        <c:if test="${not empty message}">
            <div class="alert alert-success py-2">${message}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2">${error}</div>
        </c:if>

        <div class="row mb-3 g-2 align-items-center">
            <div class="col-md-6">
                <form action="<c:url value='/admin/users/searchpaginated'/>" method="get" class="d-flex gap-2">
                    <input type="hidden" name="size" value="${userPage.size}"/>
                    <input type="text" class="form-control form-control-sm" name="keyword" id="keyword"
                           value="${keyword}" placeholder="Tìm theo username, họ tên hoặc email..."/>
                    <button type="submit" class="btn btn-outline-primary btn-sm">Tìm kiếm</button>
                    <c:if test="${not empty keyword}">
                        <a href="<c:url value='/admin/users/searchpaginated?size=${userPage.size}'/>"
                           class="btn btn-outline-secondary btn-sm">Xóa lọc</a>
                    </c:if>
                </form>
            </div>
            <div class="col-md-6 text-md-end">
                <form action="<c:url value='/admin/users/searchpaginated'/>" method="get" class="d-inline-flex align-items-center gap-2">
                    <input type="hidden" name="keyword" value="${keyword}"/>
                    <label for="size" class="form-label mb-0 small">Số dòng/trang:</label>
                    <select name="size" id="size" class="form-select form-select-sm w-auto" onchange="this.form.submit()">
                        <option ${userPage.size == 3 ? 'selected' : ''} value="3">3</option>
                        <option ${userPage.size == 5 ? 'selected' : ''} value="5">5</option>
                        <option ${userPage.size == 10 ? 'selected' : ''} value="10">10</option>
                        <option ${userPage.size == 15 ? 'selected' : ''} value="15">15</option>
                        <option ${userPage.size == 20 ? 'selected' : ''} value="20">20</option>
                    </select>
                </form>
            </div>
        </div>

        <c:if test="${!userPage.hasContent()}">
            <div class="alert alert-warning mb-0">Không tìm thấy người dùng nào.</div>
        </c:if>

        <c:if test="${userPage.hasContent()}">
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>STT</th>
                        <th>ID</th>
                        <th>Username</th>
                        <th>Họ và tên</th>
                        <th>Email</th>
                        <th>Vai trò</th>
                        <th>Trạng thái</th>
                        <th style="width: 150px;">Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${userPage.content}" var="u" varStatus="STT">
                        <tr>
                            <td>${userPage.number * userPage.size + STT.index + 1}</td>
                            <td>${u.id}</td>
                            <td><code>${u.username}</code></td>
                            <td>${u.fullName}</td>
                            <td>${u.email}</td>
                            <td>
                                <span class="badge ${u.role.name == 'ADMIN' ? 'bg-danger' : 'bg-info text-dark'}">
                                    ${u.role.name}
                                </span>
                            </td>
                            <td>
                                <span class="badge ${u.active ? 'bg-success' : 'bg-secondary'}">
                                    ${u.active ? 'Hoạt động' : 'Đã khóa'}
                                </span>
                            </td>
                            <td>
                                <a href="<c:url value='/admin/users/edit/${u.id}'/>" class="btn btn-sm btn-outline-warning">Sửa</a>
                                <a href="<c:url value='/admin/users/delete/${u.id}'/>"
                                   onclick="return confirm('Bạn có chắc chắn muốn xóa người dùng này?');"
                                   class="btn btn-sm btn-outline-danger">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="d-flex justify-content-between align-items-center mt-2">
                <small class="text-muted">
                    Trang ${userPage.number + 1} / ${userPage.totalPages} (Tổng: ${userPage.totalElements} người dùng)
                </small>
                <c:if test="${userPage.totalPages > 1}">
                    <nav aria-label="Page navigation">
                        <ul class="pagination pagination-sm mb-0">
                            <li class="page-item ${userPage.first ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/users/searchpaginated?keyword=${keyword}&size=${userPage.size}&page=1'/>">&laquo;</a>
                            </li>
                            <li class="page-item ${userPage.first ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/users/searchpaginated?keyword=${keyword}&size=${userPage.size}&page=${userPage.number}'/>">&lsaquo;</a>
                            </li>
                            <c:forEach items="${pageNumbers}" var="pageNumber">
                                <li class="${pageNumber == userPage.number + 1 ? 'page-item active' : 'page-item'}">
                                    <a class="page-link"
                                       href="<c:url value='/admin/users/searchpaginated?keyword=${keyword}&size=${userPage.size}&page=${pageNumber}'/>">${pageNumber}</a>
                                </li>
                            </c:forEach>
                            <li class="page-item ${userPage.last ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/users/searchpaginated?keyword=${keyword}&size=${userPage.size}&page=${userPage.number + 2}'/>">&rsaquo;</a>
                            </li>
                            <li class="page-item ${userPage.last ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/users/searchpaginated?keyword=${keyword}&size=${userPage.size}&page=${userPage.totalPages}'/>">&raquo;</a>
                            </li>
                        </ul>
                    </nav>
                </c:if>
            </div>
        </c:if>
    </div>
</div>
</body>
</html>
