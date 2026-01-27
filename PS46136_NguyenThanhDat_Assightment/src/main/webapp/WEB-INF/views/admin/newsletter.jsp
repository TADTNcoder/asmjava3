<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Quản lý Newsletter" scope="request"/>
<c:set var="pageKey" value="admin" scope="request"/>
<%@ include file="/WEB-INF/views/shared/header.jsp" %>

<div class="admin-grid">
  <aside class="card sidemenu">
    <a href="<c:url value='/app/admin/news'/>">Tin tức</a>
    <a href="<c:url value='/app/admin/categories'/>">Loại tin</a>
    <a href="<c:url value='/app/admin/users'/>">Người dùng</a>
    <a href="<c:url value='/app/admin/newsletter'/>" class="active">Newsletter</a>
  </aside>

  <main class="card">
    <div class="toolbar">
      <input class="input" placeholder="Nhập email..." style="max-width:320px"/>
      <button class="btn primary" onclick="openSubForm()">+ Thêm</button>
    </div>

    <div style="height:10px"></div>
    <table class="table">
      <thead>
        <tr><th>Email</th><th>Trạng thái</th><th>Ngày đăng ký</th><th></th></tr>
      </thead>
      <tbody>
        <tr>
          <td>reader1@gmail.com</td>
          <td><span class="badge">Enabled</span></td>
          <td>2025-01-01</td>
          <td style="text-align:right">
 
            <button class="btn danger" onclick="removeSub('reader1@gmail.com')">Huỷ</button>
          </td>
        </tr>
        <tr>
          <td>fan.thethao@gmail.com</td>
          <td><span class="badge">Enabled</span></td>
          <td>2025-01-02</td>
          <td style="text-align:right">
            <button class="btn danger" onclick="removeSub('fan.thethao@gmail.com')">Huỷ</button>
          </td>
        </tr>
      </tbody>
    </table>
  </main>
</div>

<!-- Modal -->
<div id="subForm" class="modal" style="display:none"> <!-- đổi từ adminSubForm thành subForm -->
  <div class="modal-content card" style="max-width:500px">
    <h3>Thêm email nhận tin</h3>
    <form onsubmit="event.preventDefault();saveSub()">
      <label>Email</label>
      <!-- đổi từ adminSubEmail thành subEmail -->
      <input class="input" type="email" id="subEmail" required placeholder="example@gmail.com"/>
      <div class="modal-actions">
        <button type="button" class="btn" onclick="closeSubForm()">Huỷ</button>
        <button type="submit" class="btn primary">Lưu</button>
      </div>
    </form>
  </div>
</div>

<%@ include file="/WEB-INF/views/shared/footer.jsp" %>
