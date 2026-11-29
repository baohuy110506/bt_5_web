<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <title>Quản lý danh mục</title>
</head>
<body>
<div class="card shadow-sm border-0">
    <div class="card-body">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4 class="mb-0 fw-bold">Danh sách danh mục</h4>
            <a href="<c:url value='/admin/categories/add'/>" class="btn btn-primary btn-sm">+ Thêm danh mục</a>
        </div>

        <c:if test="${not empty message}">
            <div class="alert alert-success py-2">${message}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2">${error}</div>
        </c:if>

        <div class="row mb-3 g-2 align-items-center">
            <div class="col-md-6">
                <form action="<c:url value='/admin/categories/searchpaginated'/>" method="get" class="d-flex gap-2">
                    <input type="hidden" name="size" value="${categoryPage.size}"/>
                    <input type="text" class="form-control form-control-sm" name="name" id="name"
                           value="${name}" placeholder="Nhập tên danh mục để tìm..."/>
                    <button type="submit" class="btn btn-outline-primary btn-sm">Tìm kiếm</button>
                    <c:if test="${not empty name}">
                        <a href="<c:url value='/admin/categories/searchpaginated?size=${categoryPage.size}'/>"
                           class="btn btn-outline-secondary btn-sm">Xóa lọc</a>
                    </c:if>
                </form>
            </div>
            <div class="col-md-6 text-md-end">
                <form action="<c:url value='/admin/categories/searchpaginated'/>" method="get" class="d-inline-flex align-items-center gap-2">
                    <input type="hidden" name="name" value="${name}"/>
                    <label for="size" class="form-label mb-0 small">Số dòng/trang:</label>
                    <select name="size" id="size" class="form-select form-select-sm w-auto" onchange="this.form.submit()">
                        <option ${categoryPage.size == 3 ? 'selected' : ''} value="3">3</option>
                        <option ${categoryPage.size == 5 ? 'selected' : ''} value="5">5</option>
                        <option ${categoryPage.size == 10 ? 'selected' : ''} value="10">10</option>
                        <option ${categoryPage.size == 15 ? 'selected' : ''} value="15">15</option>
                        <option ${categoryPage.size == 20 ? 'selected' : ''} value="20">20</option>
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
                        <th>ID</th>
                        <th>Images</th>
                        <th>Tên danh mục</th>
                        <th>Trạng thái</th>
                        <th style="width: 150px;">Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${categoryPage.content}" var="cate" varStatus="STT">
                        <tr>
                            <td>${categoryPage.number * categoryPage.size + STT.index + 1}</td>
                            <td>${cate.id}</td>
                            <td>${cate.images}</td>
                            <td>${cate.name}</td>
                            <td>
                                <span class="badge ${cate.status == 1 ? 'bg-success' : 'bg-secondary'}">
                                    ${cate.status == 1 ? 'Active' : 'Inactive'}
                                </span>
                            </td>
                            <td>
                                <a href="<c:url value='/admin/categories/edit/${cate.id}'/>" class="btn btn-sm btn-outline-warning">Sửa</a>
                                <a href="<c:url value='/admin/categories/delete/${cate.id}'/>"
                                   onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục này?');"
                                   class="btn btn-sm btn-outline-danger">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="d-flex justify-content-between align-items-center mt-2">
                <small class="text-muted">
                    Trang ${categoryPage.number + 1} / ${categoryPage.totalPages} (Tổng: ${categoryPage.totalElements} danh mục)
                </small>
                <c:if test="${categoryPage.totalPages > 1}">
                    <nav aria-label="Page navigation">
                        <ul class="pagination pagination-sm mb-0">
                            <li class="page-item ${categoryPage.first ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/categories/searchpaginated?name=${name}&size=${categoryPage.size}&page=1'/>">&laquo;</a>
                            </li>
                            <li class="page-item ${categoryPage.first ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/categories/searchpaginated?name=${name}&size=${categoryPage.size}&page=${categoryPage.number}'/>">&lsaquo;</a>
                            </li>
                            <c:forEach items="${pageNumbers}" var="pageNumber">
                                <li class="${pageNumber == categoryPage.number + 1 ? 'page-item active' : 'page-item'}">
                                    <a class="page-link"
                                       href="<c:url value='/admin/categories/searchpaginated?name=${name}&size=${categoryPage.size}&page=${pageNumber}'/>">${pageNumber}</a>
                                </li>
                            </c:forEach>
                            <li class="page-item ${categoryPage.last ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/categories/searchpaginated?name=${name}&size=${categoryPage.size}&page=${categoryPage.number + 2}'/>">&rsaquo;</a>
                            </li>
                            <li class="page-item ${categoryPage.last ? 'disabled' : ''}">
                                <a class="page-link" href="<c:url value='/admin/categories/searchpaginated?name=${name}&size=${categoryPage.size}&page=${categoryPage.totalPages}'/>">&raquo;</a>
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
