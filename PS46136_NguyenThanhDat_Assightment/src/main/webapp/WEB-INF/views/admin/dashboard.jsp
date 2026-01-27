<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Quản trị • Bảng điều khiển" scope="request"/>
<c:set var="pageKey" value="admin" scope="request"/>
<%@ include file="/WEB-INF/views/shared/header.jsp" %>

<div class="admin-grid">
  <aside class="card sidemenu">
    <a href="<c:url value='/app/admin/news'/>" class="active">Tin tức</a>
    <a href="<c:url value='/app/admin/categories'/>">Loại tin</a>
    <a href="<c:url value='/app/admin/users'/>">Người dùng</a>
    <a href="<c:url value='/app/admin/newsletter'/>">Newsletter</a>
  </aside>

  <main class="card">
    <h2 style="margin:0 0 8px">Bảng điều khiển</h2>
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

    <div class="card" style="margin-top:14px">
      <h3 style="margin:0 0 8px">Hoạt động gần đây</h3>
      <ul class="activity">
        <li>• pv0001 đã đăng bài “Kinh tế quý I”</li>
        <li>• Admin thêm danh mục “Công nghệ”</li>
        <li>• pv0005 cập nhật bài “Chung kết Cup A”</li>
      </ul>
    </div>
  </main>
</div>

<%@ include file="/WEB-INF/views/shared/footer.jsp" %>
