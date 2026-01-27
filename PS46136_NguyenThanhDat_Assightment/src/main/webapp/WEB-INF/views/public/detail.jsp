<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Chi tiết • ABC News" scope="request"/>
<c:set var="pageKey" value="detail" scope="request"/>
<%@ include file="/WEB-INF/views/shared/header.jsp" %>

<div class="main-grid">
  <main>
    <article class="card detail-article">
      <h1 class="detail-title">Tiêu đề bản tin</h1>
      <p class="muted">Ngày đăng • Tác giả • <span class="badge">1234 lượt xem</span></p>
      <div class="detail-thumb"></div>
      <div class="detail-content">
        <p>Nội dung bài viết mẫu…</p>
        <p>Đoạn văn mô phỏng để kiểm tra bố cục.</p>
      </div>
    </article>

    <div class="card related-news" style="margin-top:18px">
      <h3 class="related-title">Tin cùng loại</h3>
      <ul class="related-list">
        <c:forEach var="i" begin="1" end="5">
          <c:url var="rd" value="/app/detail"><c:param name="id" value="${i}"/></c:url>
          <li><a href="${rd}">Tiêu đề bản tin cùng loại ${i}</a></li>
        </c:forEach>
      </ul>
    </div>
  </main>
  <aside><%@ include file="/WEB-INF/views/shared/sidebar.jsp" %></aside>
</div>

<%@ include file="/WEB-INF/views/shared/footer.jsp" %>
