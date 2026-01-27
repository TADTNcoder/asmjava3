<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Quản lý tin tức" scope="request"/>
<c:set var="pageKey" value="admin" scope="request"/>
<%@ include file="/WEB-INF/views/shared/header.jsp" %>

<div class="admin-grid">
  <aside class="card sidemenu">
    <a href="<c:url value='/app/admin/news'/>" class="active">Tin tức</a>
    <a href="<c:url value='/app/admin/categories'/>">Loại tin</a>
    <a href="<c:url value='/app/admin/users'/>">Người dùng</a>
    <a href="<c:url value='/app/admin/newsletter'/>">Newsletter</a>
  </aside>

  <main>
    <!-- DASHBOARD MINI -->
    <div class="card" style="margin-bottom:14px">
      <h3 style="margin:0 0 8px">Tổng quan nhanh</h3>
      <div class="dash-grid">
        <div class="dash-card" data-action="<c:url value='/app/admin/news'/>">
          <div class="dash-number">20</div><div class="muted">Bài viết</div>
        </div>
        <div class="dash-card" data-action="<c:url value='/app/admin/categories'/>">
          <div class="dash-number">5</div><div class="muted">Danh mục</div>
        </div>
        <div class="dash-card" data-action="<c:url value='/app/admin/users'/>">
          <div class="dash-number">10</div><div class="muted">Người dùng</div>
        </div>
        <div class="dash-card" data-action="<c:url value='/app/admin/newsletter'/>">
          <div class="dash-number">5</div><div class="muted">Subscriber</div>
        </div>
      </div>
    </div>

    <!-- TOOLBAR + BẢNG TIN -->
    <div class="card">
      <div class="toolbar">
        <button class="btn primary" onclick="openNewsForm()">+ Thêm bài</button>
        <input class="input" placeholder="Tìm tiêu đề..." style="max-width:300px"/>
      </div>
      <div style="height:10px"></div>
      <table class="table">
        <thead>
          <tr><th>ID</th><th>Tiêu đề</th><th>Loại</th><th>Tác giả</th><th>Home</th><th>Lượt xem</th><th></th></tr>
        </thead>
        <tbody>
          <c:forEach var="i" begin="1" end="8">
            <tr>
              <td>${i}</td>
              <td>Tiêu đề bài ${i}</td>
              <td>Thể thao</td>
              <td>pv00${i}</td>
              <td><span class="badge"><c:out value="${i % 3 == 0 ? 'Yes' : 'No'}"/></span></td>
              <td>${i * 100}</td>
              <td style="text-align:right">
                <button class="btn" onclick="openNewsForm(${i})">Sửa</button>
                <button class="btn danger" onclick="deleteNews(${i})">Xoá</button>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>

    <!-- MODAL THÊM/SỬA BÀI -->
    <div id="newsForm" class="modal" style="display:none">
      <div class="modal-content card" style="max-width:720px">
        <h3 id="newsFormTitle">Thêm/Sửa bài</h3>
        <form onsubmit="event.preventDefault();saveNews()" action="<c:url value='/app/admin/news/save'/>" method="post">
          <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px">
            <div>
              <label>Tiêu đề</label>
              <input class="input" id="newsTitle" required/>
            </div>
            <div>
              <label>Loại tin</label>
              <select class="input" id="newsCategory">
                <option>Văn hoá</option>
                <option>Pháp luật</option>
                <option>Thể thao</option>
                <option>Kinh tế</option>
                <option>Công nghệ</option>
              </select>
            </div>
          </div>
          <div style="height:10px"></div>
          <label>Ảnh (URL)</label>
          <input class="input" id="newsImage" placeholder="/images/..."/>
          <div style="height:10px"></div>
          <label>Nội dung</label>
          <textarea class="input" id="newsContent" rows="6"></textarea>

          <div class="modal-actions">
            <label><input type="checkbox" id="newsHome"/> Home</label>
            <label><input type="checkbox" id="newsPublished" checked/> Published</label>
            <div style="flex:1"></div>
            <button class="btn" type="button" onclick="closeNewsForm()">Huỷ</button>
            <button class="btn primary" type="submit">Lưu</button>
          </div>
        </form>
      </div>
    </div>
  </main>
</div>

<%@ include file="/WEB-INF/views/shared/footer.jsp" %>
