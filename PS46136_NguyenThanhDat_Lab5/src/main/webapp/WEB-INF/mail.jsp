<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Send Email</title>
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

/* Hộp form */
.email-box {
  background: #fff;
  padding: 40px 50px;
  border-radius: 15px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
  width: 420px;
}

/* Tiêu đề */
.email-box h2 {
  text-align: center;
  margin-bottom: 25px;
  color: #0984e3;
}

/* Nhãn và input */
.email-box label {
  display: block;
  margin-bottom: 6px;
  font-weight: bold;
  color: #2d3436;
}

.email-box input[type="text"],
.email-box input[type="email"],
.email-box textarea {
  width: 100%;
  padding: 10px;
  margin-bottom: 15px;
  border: 1px solid #ccc;
  border-radius: 8px;
  transition: 0.3s;
  font-size: 15px;
}

.email-box input:focus,
.email-box textarea:focus {
  border-color: #0984e3;
  box-shadow: 0 0 4px #0984e3;
  outline: none;
}

/* Nút gửi */
.email-box button {
  width: 100%;
  padding: 12px;
  background: #0984e3;
  color: white;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  font-size: 16px;
  transition: 0.3s;
}

.email-box button:hover {
  background: #74b9ff;
}

/* Thông báo */
.message {
  text-align: center;
  color: green;
  margin-bottom: 15px;
  font-weight: bold;
}
    
    </style>
</head>
<body>
    <div class="email-box">
        <h2>Send Email Form</h2>

        <!-- Hiển thị thông báo nếu có -->
        <c:if test="${not empty message}">
            <p class="message">${message}</p>
        </c:if>

        <form action="send-mail" method="post">
            <label>From:</label>
            <input type="email" name="from" required>

            <label>To:</label>
            <input type="email" name="to" required>

            <label>Subject:</label>
            <input type="text" name="subject" required>

            <label>Body:</label>
            <textarea name="body" rows="5" required></textarea>

            <button type="submit">Send Email</button>
        </form>
    </div>
</body>
</html>
