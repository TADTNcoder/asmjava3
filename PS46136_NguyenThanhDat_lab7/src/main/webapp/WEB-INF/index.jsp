<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Department Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container py-4">
    <c:url var="path" value="/department" />

    <!-- Thông báo -->
    <c:if test="${not empty message}">
        <div class="alert ${message.startsWith('✅') ? 'alert-success' : 'alert-danger'}">
            ${message}
        </div>
    </c:if>

    <!-- Form CRUD -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">Department Form</div>
        <div class="card-body">
            <form method="post">
                <div class="mb-3">
                    <label class="form-label">Id</label>
                    <input name="id" class="form-control" value="${item.id}" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Name</label>
                    <input name="name" class="form-control" value="${item.name}" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="3">${item.description}</textarea>
                </div>
                <div class="d-flex gap-2">
                    <button formaction="${path}/create" class="btn btn-success">Create</button>
                    <button formaction="${path}/update" class="btn btn-warning">Update</button>
                    <button formaction="${path}/delete" class="btn btn-danger">Delete</button>
                    <button formaction="${path}/reset" class="btn btn-secondary">Reset</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Bảng danh sách -->
    <div class="card">
        <div class="card-header bg-dark text-white">Department List</div>
        <div class="card-body">
            <table class="table table-bordered table-hover">
                <thead class="table-light">
                    <tr>
                        <th>No.</th>
                        <th>Id</th>
                        <th>Name</th>
                        <th>Description</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="d" items="${list}" varStatus="vs">
                        <tr>
                            <td>${vs.count}</td>
                            <td>${d.id}</td>
                            <td>${d.name}</td>
                            <td>${d.description}</td>
                            <td>
                                <a href="${path}/edit/${d.id}" class="btn btn-sm btn-info">Edit</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Bootstrap JS (optional) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>