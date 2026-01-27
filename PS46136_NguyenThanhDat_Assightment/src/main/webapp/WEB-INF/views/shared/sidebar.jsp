<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="card sidebar">
  <h3>5 bản tin được xem nhiều</h3>
  <ol class="sidebar-list">
    <c:forEach var="i" begin="1" end="5">
      <c:url var="u1" value="/app/detail"><c:param name="id" value="${i}"/></c:url>
      <li><a href="${u1}">Tiêu đề xem nhiều ${i}</a></li>
    </c:forEach>
  </ol>

  <h3>5 bản tin mới nhất</h3>
  <ul class="sidebar-list">
    <c:forEach var="i" begin="1" end="5">
      <c:url var="u2" value="/app/detail"><c:param name="id" value="${i}"/></c:url>
      <li><a href="${u2}">Bài mới ${i}</a></li>
    </c:forEach>
  </ul>

  <h3>5 bản tin đã xem gần đây</h3>
  <ul class="sidebar-list">
    <c:forEach var="i" begin="1" end="5">
      <c:url var="u3" value="/app/detail"><c:param name="id" value="${i}"/></c:url>
      <li><a href="${u3}">Bài đã xem ${i}</a></li>
    </c:forEach>
  </ul>

  <hr class="sidebar-divider"/>

  <form id="subForm" onsubmit="event.preventDefault();subscribeNews()">
    <label class="muted">Newsletter</label>
    <input class="input" type="email" id="subEmail" placeholder="Nhập email nhận tin" required>
    <div style="margin-top:10px">
      <button class="btn primary" type="submit">Đăng ký</button>
    </div>
  </form>
</div>
