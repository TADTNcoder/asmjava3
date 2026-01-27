<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="bean.Staff" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<html>
<head>
<style>
/* Reset mặc định */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Segoe UI", Tahoma, sans-serif;
}

/* Nền trang */
body {
  background: linear-gradient(135deg, #74b9ff, #a29bfe);
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
}

/* Hộp thông tin */
.info-box {
  background-color: #fff;
  padding: 30px 40px;
  border-radius: 15px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
  width: 400px;
  color: #2d3436;
}

/* Tiêu đề */
.info-box h3 {
  text-align: center;
  margin-bottom: 20px;
  color: #0984e3;
}

/* Dòng thông tin */
.info-item {
  margin-bottom: 10px;
  font-size: 15px;
}

.info-item span {
  font-weight: bold;
  color: #2d3436;
}

/* Nếu có lỗi */
.error {
  background: #ff7675;
  color: white;
  padding: 10px;
  border-radius: 8px;
  text-align: center;
}

/* Khi không có dữ liệu */
.empty {
  text-align: center;
  color: #636e72;
  background: #dfe6e9;
  padding: 15px;
  border-radius: 10px;
}

</style>
</head>
<body>
<c:choose>
  <c:when test="${not empty error}">
    <div class="error">
      <h3>Error: ${error}</h3>
    </div>
  </c:when>

  <c:otherwise>
    <c:if test="${not empty staff}">
      <div class="info-box">
        <h3>Staff Info</h3>
        <div class="info-item"><span>Fullname:</span> ${staff.fullname}</div>
        <div class="info-item">
          <span>Birthday:</span>
          <c:choose>
            <c:when test="${not empty staff.birthday}">
              <fmt:formatDate value="${staff.birthday}" pattern="MM/dd/yyyy" />
            </c:when>
            <c:otherwise>(not provided)</c:otherwise>
          </c:choose>
        </div>
        <div class="info-item">
          <span>Gender:</span>
          <c:choose>
            <c:when test="${staff.gender}">Nam</c:when>
            <c:otherwise>Nữ</c:otherwise>
          </c:choose>
        </div>
        <div class="info-item">
          <span>Hobbies:</span>
          <c:if test="${not empty staff.hobbies}">
            <c:forEach var="h" items="${staff.hobbies}">
              ${h}&nbsp;
            </c:forEach>
          </c:if>
          <c:if test="${empty staff.hobbies}">(none)</c:if>
        </div>
        <div class="info-item"><span>Country:</span> ${staff.country}</div>
        <div class="info-item"><span>Salary:</span> ${staff.salary}</div>
      </div>
    </c:if>

    <c:if test="${empty staff}">
      <div class="empty">
        <h3>No staff data to display.</h3>
      </div>
    </c:if>
  </c:otherwise>
</c:choose>
</body>

</html>
