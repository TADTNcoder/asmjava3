<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
ul {
  list-style: none;             
  padding: 15px 20px;
  margin: 20px 0;
  border: 1px solid #ddd;
  border-radius: 8px;
  background: #fff;
  max-width: 320px;
  box-shadow: 0 2px 6px rgba(0,0,0,0.1);
  font-family: Arial, sans-serif;
}

ul li {
  padding: 8px 0;
  font-size: 14px;
  color: #333;
  border-bottom: 1px solid #eee;
}

ul li:last-child {
  border-bottom: none;
}

ul li strong {
  color: #007bff;   /* làm nổi bật label */
  font-weight: 600;
}

</style>
</head>
<body>
<ul>
<li>Name: ${item.name}</li>
<li>Price:
<fmt:formatNumber value="${item.price}" pattern="#,###.00"/>
</li>
<li>Date:
<fmt:formatDate value="${item.date}" pattern="MMM dd, yyyy"/>
</li>
</ul>

</body>
</html>