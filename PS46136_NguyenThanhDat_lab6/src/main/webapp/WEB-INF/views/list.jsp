<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Danh sách phòng ban</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-app">
    <div class="app-header">
        <h1>Quản lý Phòng Ban</h1>
    </div>
    <div class="card-custom">
        <form method="get" action="department">
            <input type="hidden" name="action" value="list"/>
            <select name="mode" onchange="this.form.submit()" class="form-select mb-3">
                <option value="statement" ${mode == 'statement' ? 'selected' : ''}>Statement</option>
                <option value="prepared" ${mode == 'prepared' ? 'selected' : ''}>PreparedStatement</option>
                <option value="callable" ${mode == 'callable' ? 'selected' : ''}>CallableStatement</option>
            </select>
        </form>
        <a href="department?action=new&mode=${mode}" class="btn btn-success mb-3">Thêm mới</a>
        <table class="table table-custom">
            <thead>
                <tr><th>ID</th><th>Tên</th><th>Mô tả</th><th>Hành động</th></tr>
            </thead>
            <tbody>
                <c:forEach var="d" items="${departments}">
                    <tr>
                        <td>${d.id}</td>
                        <td>${d.name}</td>
                        <td>${d.description}</td>
                        <td>
                            <a href="department?action=edit&id=${d.id}&mode=${mode}" class="btn btn-primary">Sửa</a>
                            <a href="department?action=delete&id=${d.id}&mode=${mode}" class="btn btn-danger"
                               onclick="return confirm('Xác nhận xóa?')">Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>