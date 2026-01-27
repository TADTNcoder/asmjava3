<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Trang chủ • ABC News" scope="request"/>
<c:set var="pageKey" value="home" scope="request"/>
<%@ include file="/WEB-INF/views/shared/header.jsp" %>

<div class="main-grid">
  <main>
    <div class="card">
      <h2 class="home-title">Trang nhất</h2>
      <div class="home-grid">
        <c:forEach var="i" begin="1" end="6">
          <article class="card home-item">
            <div class="home-thumb"></div>
            <h3 class="home-item-title">
              <c:url var="d" value="/app/detail"><c:param name="id" value="${i}"/></c:url>
              <a href="${d}">Tiêu đề bài Home ${i}</a>
            </h3>
            <p class="muted">Ngày đăng • Tác giả</p>
          </article>
        </c:forEach>
      </div>
    </div>
  </main>
  <aside><%@ include file="/WEB-INF/views/shared/sidebar.jsp" %></aside>
</div>

<%@ include file="/WEB-INF/views/shared/footer.jsp" %>
