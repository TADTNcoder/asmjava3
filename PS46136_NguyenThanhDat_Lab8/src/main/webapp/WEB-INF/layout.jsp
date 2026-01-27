<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt" %>

<fmt:setLocale value="${sessionScope.lang}" scope="request"/>
<fmt:setBundle basename="i18n.global" scope="request"/>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>FPT Polytechnic</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-4">
    <!-- Header -->
    <header class="text-center mb-4">
        <h1 class="text-primary">FPT POLYTECHNIC</h1>
    </header>

    <!-- Navigation -->
    <nav class="mb-4 text-center">
        <c:url var="homeIndex" value="/home/index" />
        <c:url var="homeAbout" value="/home/about" />
        <c:url var="homeContact" value="/home/contact" />
        <c:url var="langVi" value="/home/index?lang=vi" />
        <c:url var="langEn" value="/home/index?lang=en" />

        <a href="${homeIndex}" class="btn btn-outline-primary mx-1"><fmt:message key="menu.home"/></a>
        <a href="${homeAbout}" class="btn btn-outline-primary mx-1"><fmt:message key="menu.about"/></a>
        <a href="${homeContact}" class="btn btn-outline-primary mx-1"><fmt:message key="menu.contact"/></a>
        <a href="${langVi}" class="btn btn-sm btn-secondary mx-1">Tiếng Việt</a>
        <a href="${langEn}" class="btn btn-sm btn-secondary mx-1">English</a>
    </nav>

    <!-- Main content -->
    <main>
        <jsp:include page="${view}" />
    </main>

    <!-- Footer -->
    <footer class="text-center mt-5">
        <hr>
        <p class="text-muted">&copy; 2024 by FPT Polytechnic. All rights reserved.</p>
    </footer>
</div>

<!-- Bootstrap JS (optional) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>