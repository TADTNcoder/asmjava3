<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>${mess}</h1>
	<h2>${hovaten}</h2>
	<h2>${mssv}</h2>
	<h2>${now.date}</h2>
	<h2>${message}</h2>
	<jsp:include page="/user-info.jsp"/>
</body>
</html>