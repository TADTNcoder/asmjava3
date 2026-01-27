<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title><c:out value="${pageTitle != null ? pageTitle : 'ABC News'}"/></title>
  <link rel="stylesheet" href="<c:url value='/assets/css/site.css'/>">
</head>
<body data-page="${pageKey}">
<header class="site-header">
  <div class="container nav">
    <div class="brand">
      <a href="<c:url value='/app/home'/>" style="display:flex;align-items:center;gap:10px;text-decoration:none;color:inherit">
        <div class="logo"></div>
        <strong>ABC News</strong>
        <span class="pill">TADtn</span>
      </a>
    </div>
    <nav class="menu" data-role="menu">
      <a href="<c:url value='/app/home'/>"     data-page="home">Trang chủ</a>
      <a href="<c:url value='/app/category'/>" data-page="category">Danh mục</a>
      <a href="<c:url value='/app/detail'/>"   data-page="detail">Chi tiết</a>
      <a href="<c:url value='/app/admin'/>"    data-page="admin">Quản trị</a>
      <a href="<c:url value='/app/login'/>"    data-page="login">Đăng nhập</a>
    </nav>
  </div>
</header>
<div class="container">
