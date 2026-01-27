<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Quản lý người dùng" scope="request"/>
<c:set var="pageKey" value="admin" scope="request"/>
<%@ include file="/WEB-INF/views/shared/header.jsp" %>

<div class="admin-grid">
  <!-- Sửa class: card sidemenu -->
  <aside class="card sidemenu">
    <a href="<c:url value='/app/admin/news'/>">Tin tức</a>
    <a href="<c:url value='/app/admin/categories'/>">Loại tin</a>
    <a href="<c:url value='/app/admin/users'/>" class="active">Người dùng</a>
    <a href="<c:url value='/app/admin/newsletter'/>">Newsletter</a>
  </aside>

  <main class="card">
    <div class="toolbar">
      <button class="btn primary" onclick="openUserForm()">+ Thêm người dùng</button>
      <select class="input" style="max-width:200px">
        <option value="">Lọc vai trò</option>
        <option>Quản trị</option>
        <option>Phóng viên</option>
      </select>
    </div>
    <div style="height:10px"></div>
    <table class="table">
      <thead>
        <tr><th>ID</th><th>Username</th><th>Họ tên</th><th>Email</th><th>Vai trò</th><th></th></tr>
      </thead>
      <tbody>
        <c:forEach var="i" begin="1" end="10">
          <tr>
            <td>${i}</td>
            <td>user${i}</td>
            <td>Họ tên ${i}</td>
            <td>user${i}@mail.com</td>
            <td><span class="badge"><c:out value="${i<=3 ? 'Admin':'Phóng viên'}"/></span></td>
            <td style="text-align:right">
          
              <button class="btn" onclick="editUser(${i})">Sửa</button>
              <button class="btn danger" onclick="lockUser(${i})">Khoá</button>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>
  </main>
</div>

<!-- Modal (ẩn mặc định, style đã có trong site.css: .modal{display:none}) -->
<div id="userForm" class="modal">
  <div class="modal-content card" style="max-width:600px">
    <h3 id="userFormTitle">Thêm người dùng</h3>

    <form onsubmit="event.preventDefault();saveUser()">
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px">
        <div><label>Username</label><input class="input" id="username" required/></div>
        <div><label>Họ tên</label><input class="input" id="fullname" required/></div>
      </div>
      <div style="height:10px"></div>
      <label>Email</label><input class="input" type="email" id="email" required/>
      <div style="height:10px"></div>
      <label>Vai trò</label>
      <select class="input" id="role">
        <option>Admin</option>
        <option>Phóng viên</option>
      </select>
      <div class="modal-actions">
        <button type="button" class="btn" onclick="closeUserForm()">Huỷ</button>
        <button type="submit" class="btn primary">Lưu</button>
      </div>
    </form>
  </div>
</div>

<%@ include file="/WEB-INF/views/shared/footer.jsp" %>
