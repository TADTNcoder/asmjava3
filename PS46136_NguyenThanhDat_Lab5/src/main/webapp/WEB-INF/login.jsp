
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login Page</title>
    <style>
    /* Reset mặc định của trình duyệt */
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

/* Hộp login */
.login-box {
  background: #fff;
  padding: 40px 50px;
  border-radius: 15px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
  width: 350px;
}

/* Tiêu đề */
.login-box h2 {
  text-align: center;
  margin-bottom: 25px;
  color: #0984e3;
}

/* Các input */
.login-box input[type="text"],
.login-box input[name="username"],
.login-box input[name="password"] {
  width: 100%;
  padding: 10px;
  margin: 10px 0 15px;
  border: 1px solid #ccc;
  border-radius: 8px;
  transition: 0.3s;
}

.login-box input:focus {
  border-color: #0984e3;
  box-shadow: 0 0 4px #0984e3;
  outline: none;
}

/* Checkbox + label */
.login-box input[type="checkbox"] {
  margin-right: 6px;
}

.login-box label {
  font-size: 14px;
  color: #2d3436;
}

/* Nút submit */
.login-box button {
  width: 100%;
  padding: 10px;
  background: #0984e3;
  color: white;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  font-size: 16px;
  transition: 0.3s;
}

.login-box button:hover {
  background: #74b9ff;
}

/* Thông báo lỗi */
.message {
  text-align: center;
  color: #d63031;
  margin-bottom: 15px;
  font-weight: bold;
}
    
    </style>
</head>
<body>
    <div class="login-box">
        <h2>Login</h2>

        <c:if test="${not empty message}">
            <p class="message">${message}</p>
        </c:if>

        <form action="login" method="post">
            Username:
            <input type="text" name="username" value="${username}" placeholder="Enter username"><br>

            Password:
            <input type="password" name="password" value="${password}" placeholder="Enter password"><br>

            <label><input type="checkbox" name="remember-me"> Remember me?</label><br><br>

            <button type="submit">Login</button>
        </form>
    </div>
</body>
</html>