<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Quản lý loại tin" scope="request"/>
<c:set var="pageKey" value="admin" scope="request"/>
<%@ include file="/WEB-INF/views/shared/header.jsp" %>

<div class="admin-grid">
  <aside class="card sidemenu">
    <a href="<c:url value='/app/admin/news'/>">Tin tức</a>
    <a href="<c:url value='/app/admin/categories'/>" class="active">Loại tin</a>
    <a href="<c:url value='/app/admin/users'/>">Người dùng</a>
    <a href="<c:url value='/app/admin/newsletter'/>">Newsletter</a>
  </aside>

  <main class="card">
    <div class="toolbar">
      <input class="input" placeholder="Tên loại tin..." style="max-width:320px"/>

      <button class="btn primary" onclick="openCategoryForm()">+ Thêm</button>
    </div>
    <div style="height:10px"></div>
    <table class="table">
      <thead><tr><th>ID</th><th>Tên</th><th>Slug</th><th></th></tr></thead>
      <tbody>
        <c:forEach var="i" begin="1" end="5">
          <tr>
            <td>${i}</td><td>Loại ${i}</td><td>loai-${i}</td>
            <td style="text-align:right">

              <button class="btn" onclick="editCategory(${i})">Sửa</button>
              <button class="btn danger" onclick="deleteCategory(${i})">Xoá</button>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>
  </main>
</div>

<!-- Modal -->
<div id="catForm" class="modal" style="display:none">
  <div class="modal-content card" style="max-width:520px">
    <h3 id="catFormTitle">Thêm loại tin</h3>
    <form onsubmit="event.preventDefault();addCategory()">
      <label>Tên loại</label>
      <input class="input" id="catName" required/>
      <div style="height:10px"></div>
      <label>Slug</label>
      <input class="input" id="catSlug"/>
      <div class="modal-actions">

        <button type="button" class="btn" onclick="closeCategoryForm()">Huỷ</button>
        <button type="submit" class="btn primary">Lưu</button>
      </div>
    </form>
  </div>
</div>

<%@ include file="/WEB-INF/views/shared/footer.jsp" %>
