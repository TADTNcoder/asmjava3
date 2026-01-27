<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Form phòng ban</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-app">
    <div class="app-header"><h1><c:choose>
        <c:when test="${dept == null}">Thêm mới</c:when>
        <c:otherwise>Cập nhật</c:otherwise>
    </c:choose> Phòng Ban</h1></div>
    <div class="card-custom">
        <form method="post" action="department">
            <input type="hidden" name="action" value="${dept == null ? 'insert' : 'update'}"/>
            <input type="hidden" name="mode" value="${mode}"/>
            <div class="mb-3">
                <label>ID</label>
                <input type="text" name="id" class="form-control" required value="${dept.id}" 
                       <c:if test="${dept != null}">readonly</c:if> />
            </div>
            <div class="mb-3">
                <label>Tên phòng</label>
                <input type="text" name="name" class="form-control" required value="${dept.name}"/>
            </div>
            <div class="mb-3">
                <label>Mô tả</label>
                <textarea name="description" class="form-control">${dept.description}</textarea>
            </div>
            <button type="submit" class="btn btn-success">Lưu</button>
            <a href="department?action=list&mode=${mode}" class="btn btn-secondary">Hủy</a>
        </form>
    </div>
</div>
</body>
</html>