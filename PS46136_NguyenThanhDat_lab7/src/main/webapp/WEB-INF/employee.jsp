<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Management</title>

    <!-- Bootstrap & Font -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f7f9fc;
        }
        .card {
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 10px;
        }
        .table img {
            border-radius: 6px;
            height: 50px;
        }
        .form-label {
            font-weight: 500;
        }
    </style>
</head>
<body class="container py-4">

    <!-- Định nghĩa biến path -->
    <c:url var="path" value="/employee" />

    <!-- Thông báo -->
    <c:if test="${not empty message}">
        <div class="alert ${message.startsWith('✅') ? 'alert-success' : 'alert-danger'}">
            ${message}
        </div>
    </c:if>

    <!-- Form CRUD -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">Employee Form</div>
        <div class="card-body">
            <form method="post" enctype="multipart/form-data">
                <div class="row g-3">
                    <!-- ID -->
                    <div class="col-md-6">
                        <label class="form-label">ID</label>
                        <input name="id" class="form-control" value="${item.id}" required>
                    </div>

                    <!-- Name -->
                    <div class="col-md-6">
                        <label class="form-label">Name</label>
                        <input name="name" class="form-control" value="${item.name}" required>
                    </div>

                    <!-- Gender -->
                    <div class="col-md-6">
                        <label class="form-label">Gender</label><br>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="gender" value="true" ${item.gender ? 'checked' : ''}>
                            <label class="form-check-label">Male</label>
                        </div>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="gender" value="false" ${!item.gender ? 'checked' : ''}>
                            <label class="form-check-label">Female</label>
                        </div>
                    </div>

                    <!-- Email -->
                    <div class="col-md-6">
                        <label class="form-label">Email</label>
                        <input name="email" type="email" class="form-control" value="${item.email}">
                    </div>

                    <!-- Salary -->
                    <div class="col-md-6">
                        <label class="form-label">Salary</label>
                        <input name="salary" type="number" step="0.01" class="form-control" value="${item.salary}">
                    </div>

                    <!-- Department -->
                    <div class="col-md-6">
                        <label class="form-label">Department</label>
                        <select name="deptId" class="form-select">
                            <c:forEach var="d" items="${departments}">
                                <option value="${d.id}" <c:if test="${d.id == item.deptId}">selected</c:if>>${d.name}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Photo -->
                    <div class="col-md-6">
                        <label class="form-label">Photo</label>
                        <input type="file" name="photo" class="form-control">
                        <c:if test="${not empty item.photo}">
                            <img src="${pageContext.request.contextPath}/uploads/${item.photo}" alt="Photo" class="mt-2" style="height: 100px;">
                        </c:if>
                    </div>
                </div>

                <hr>

                <!-- CRUD Buttons -->
                <div class="d-flex gap-2">
                    <button formaction="${path}/create" class="btn btn-success">Create</button>
                    <button formaction="${path}/update" class="btn btn-warning">Update</button>
                    <button formaction="${path}/delete" class="btn btn-danger">Delete</button>
                    <button formaction="${path}/reset" class="btn btn-secondary">Reset</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Danh sách nhân viên -->
    <div class="card">
        <div class="card-header bg-dark text-white">Employee List</div>
        <div class="card-body table-responsive">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>No.</th>
                        <th>Photo</th>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Gender</th>
                        <th>Email</th>
                        <th>Salary</th>
                        <th>Department</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="e" items="${list}" varStatus="vs">
                        <tr>
                            <td>${vs.count}</td>
                            <td>
                                <c:if test="${not empty e.photo}">
                                    <img src="${pageContext.request.contextPath}/uploads/${e.photo}" alt="Photo">
                                </c:if>
                            </td>
                            <td>${e.id}</td>
                            <td>${e.name}</td>
                            <td>${e.gender ? 'Male' : 'Female'}</td>
                            <td>${e.email}</td>
                            <td>${e.salary}</td>
                            <td>${e.departmentName}</td>
                            <td>
                                <a href="${path}/edit/${e.id}" class="btn btn-sm btn-info">Edit</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
