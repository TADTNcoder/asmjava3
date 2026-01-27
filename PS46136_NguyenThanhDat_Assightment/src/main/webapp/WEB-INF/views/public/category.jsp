<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Danh mục • ABC News" scope="request"/>
<c:set var="pageKey" value="category" scope="request"/>
<%@ include file="/WEB-INF/views/shared/header.jsp" %>

<div class="main-grid">
  <main>
    <div class="card">
      <h2 style="margin:0 0 6px">Danh sách bản tin theo loại</h2>
      <div class="category-grid">
        <c:forEach var="i" begin="1" end="9">
          <article class="card cat-item">
            <div class="cat-thumb"></div>
            <h3 class="cat-title">
              <c:url var="dd" value="/app/detail"><c:param name="id" value="${i}"/></c:url>
              <a href="${dd}">Tiêu đề bản tin ${i}</a>
            </h3>
            <p class="muted">Tóm tắt nội dung ngắn...</p>
          </article>
        </c:forEach>
      </div>
    </div>
  </main>
  <aside><%@ include file="/WEB-INF/views/shared/sidebar.jsp" %></aside>
</div>

<%@ include file="/WEB-INF/views/shared/footer.jsp" %>
