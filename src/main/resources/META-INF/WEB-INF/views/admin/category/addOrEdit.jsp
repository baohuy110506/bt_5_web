<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <title>${category.id != null ? 'Sửa danh mục' : 'Thêm danh mục'}</title>
</head>
<body>
<div class="card shadow-sm border-0 col-md-6 mx-auto">
    <div class="card-body">
        <h4 class="fw-bold mb-3">${category.id != null ? 'Sửa danh mục' : 'Thêm danh mục'}</h4>

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2">${error}</div>
        </c:if>

        <form action="<c:url value='/admin/categories/saveOrUpdate'/>" method="post">
            <input type="hidden" name="id" value="${category.id}"/>
            <div class="mb-3">
                <label for="name" class="form-label">Tên danh mục</label>
                <input type="text" class="form-control" id="name" name="name" value="${category.name}" required/>
            </div>
            <div class="mb-3">
                <label for="images" class="form-label">Images</label>
                <input type="text" class="form-control" id="images" name="images" value="${category.images}"/>
            </div>
            <div class="mb-3">
                <label for="status" class="form-label">Trạng thái</label>
                <select class="form-select" id="status" name="status">
                    <option value="1" ${category.status == 1 ? 'selected' : ''}>Active (1)</option>
                    <option value="0" ${category.status == 0 ? 'selected' : ''}>Inactive (0)</option>
                </select>
            </div>
            <button type="submit" class="btn btn-primary">Lưu</button>
            <a href="<c:url value='/admin/categories/searchpaginated'/>" class="btn btn-secondary">Hủy</a>
        </form>
    </div>
</div>
</body>
</html>
