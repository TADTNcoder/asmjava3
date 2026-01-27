<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Đăng nhập • ABC News" scope="request"/>
<c:set var="pageKey" value="login" scope="request"/>
<%@ include file="/WEB-INF/views/shared/header.jsp" %>

<div class="auth-wrapper">
  <div class="card auth-card">
    <h2 class="auth-title">Đăng nhập</h2>
    <p class="muted">Dành cho phóng viên & quản trị</p>

    <c:if test="${not empty error}">
      <div class="alert-error">${error}</div>
    </c:if>

    <form id="loginForm" action="<c:url value='/app/login'/>" method="post">
      <label for="username">Tên đăng nhập</label>
      <input class="input" id="username" name="username" placeholder="Username" autocomplete="username"/>
      <div style="height:10px"></div>
      <label for="password">Mật khẩu</label>
      <div class="password-row">
        <input class="input" id="password" type="password" name="password" placeholder="Password" autocomplete="current-password"/>
        <button class="btn" type="button" id="togglePwd" aria-label="Hiện/ẩn mật khẩu">👁</button>
      </div>
      <div class="form-actions">
        <label class="remember"><input type="checkbox" name="remember"/> Nhớ đăng nhập</label>
        <button class="btn primary" type="submit" id="btnSubmit">Đăng nhập</button>
      </div>
    </form>
  </div>
</div>

<%@ include file="/WEB-INF/views/shared/footer.jsp" %>
