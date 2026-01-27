<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Thông báo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<div class="container-app">
    <div class="app-header"><h1>Thông báo</h1></div>
    <div class="card-custom">
        <div class="status <c:choose>
            <c:when test="${message.contains('thành công')}">success</c:when>
            <c:otherwise>error</c:otherwise>
        </c:choose>">
            ${message}
        </div>
        <a href="department?action=list" class="btn btn-primary mt-3">Quay lại danh sách</a>
    </div>
</div>
</body>
</html>