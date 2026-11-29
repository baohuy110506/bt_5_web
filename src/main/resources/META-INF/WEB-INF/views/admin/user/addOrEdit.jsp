<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <title>${user.id != null ? 'Sửa người dùng' : 'Thêm người dùng'}</title>
</head>
<body>
<div class="card shadow-sm border-0 col-md-6 mx-auto">
    <div class="card-body">
        <h4 class="fw-bold mb-3">${user.id != null ? 'Sửa người dùng' : 'Thêm người dùng'}</h4>

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2">${error}</div>
        </c:if>

        <form action="<c:url value='/admin/users/saveOrUpdate'/>" method="post">
            <input type="hidden" name="id" value="${user.id}"/>

            <div class="mb-3">
                <label for="username" class="form-label">Tên đăng nhập</label>
                <input type="text" class="form-control" id="username" name="username"
                       value="${user.username}" required minlength="3"/>
            </div>

            <div class="mb-3">
                <label for="fullName" class="form-label">Họ và tên</label>
                <input type="text" class="form-control" id="fullName" name="fullName"
                       value="${user.fullName}" required/>
            </div>

            <div class="mb-3">
                <label for="email" class="form-label">Email</label>
                <input type="email" class="form-control" id="email" name="email"
                       value="${user.email}" required/>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">
                    Mật khẩu
                    <c:if test="${user.id != null}">
                        <small class="text-muted">(Để trống nếu không muốn đổi)</small>
                    </c:if>
                </label>
                <input type="password" class="form-control" id="password" name="password"
                       ${user.id == null ? 'required minlength="6"' : ''}
                       placeholder="${user.id != null ? 'Nhập mật khẩu mới nếu muốn đổi' : 'Ít nhất 6 ký tự'}"/>
            </div>

            <div class="mb-3">
                <label for="roleId" class="form-label">Vai trò (Role)</label>
                <select class="form-select" id="roleId" name="roleId" required>
                    <c:forEach items="${roles}" var="r">
                        <option value="${r.id}" ${user.role != null && user.role.id == r.id ? 'selected' : ''}>
                            ${r.name} - ${r.description}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="mb-3">
                <label for="active" class="form-label">Trạng thái</label>
                <select class="form-select" id="active" name="active">
                    <option value="true" ${user.id == null || user.active ? 'selected' : ''}>Hoạt động</option>
                    <option value="false" ${user.id != null && !user.active ? 'selected' : ''}>Khóa</option>
                </select>
            </div>

            <button type="submit" class="btn btn-primary">Lưu</button>
            <a href="<c:url value='/admin/users/searchpaginated'/>" class="btn btn-secondary">Hủy</a>
        </form>
    </div>
</div>
</body>
</html>
