<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Đăng Ký</title>
  <style>
  body {
    font-family: Arial, sans-serif;
    background: #f5f7fa;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
  }

  .wrap {
    background: #fff;
    padding: 30px 40px;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.1);
    width: 400px;
  }

  h1 {
    text-align: center;
    margin-bottom: 25px;
    color: #333;
  }

  .row {
    margin-bottom: 18px;
  }

  label {
    display: block;
    margin-bottom: 6px;
    font-weight: bold;
    color: #444;
  }

  .inline {
    display: inline-block;
    margin-right: 15px;
    font-weight: normal;
  }

  input[type="text"],
  input[type="password"],
  select {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #ccc;
    border-radius: 8px;
    font-size: 15px;
    box-sizing: border-box;
  }

  input:focus,
  select:focus {
    border-color: #4a90e2;
    outline: none;
    box-shadow: 0 0 4px rgba(74,144,226,0.4);
  }

  input[type="checkbox"],
  input[type="radio"] {
    margin-right: 6px;
  }

  .actions {
    text-align: center;
    margin-top: 25px;
  }

  button {
    padding: 12px 20px;
    background: #4a90e2;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    color: white;
    cursor: pointer;
    transition: 0.2s;
    width: 100%;
  }

  button:hover {
    background: #357ab7;
  }

  p {
    margin-top: 20px;
    text-align: center;
    font-size: 14px;
    font-weight: bold;
    color: #d63031;
  }
</style>
</head>
<body>
<div class="wrap">
  <h1>Đăng Ký</h1>

<c:url value="/register" var="url"/>
<form action="${url}" method="post">
    <!-- Tên đăng nhập -->
    <div class="row">
      <label for="username">Tên đăng nhập:</label>
      <input id="username" name="username" type="text">
    </div>

    <!-- Mật khẩu -->
    <div class="row">
      <label for="password">Mật khẩu:</label>
      <input id="password" name="password" type="password">
    </div>

    <!-- Giới tính -->
    <div class="row">
      <label>Giới tính:</label>
      <label class="inline"><input type="radio" name="gender" value="Nam"> Nam</label>
      <label class="inline"><input type="radio" name="gender" value="Nu"> Nữ</label>
    </div>

    <!-- Đã có gia đình -->
    <div class="row">
      <input id="married" name="married" type="checkbox" value="true">
      <label for="married">Đã có gia đình?</label>
    </div>

    <!-- Quốc tịch -->
    <div class="row">
      <label for="country">Quốc tịch:</label>
      <select id="country" name="country">
        <option value="US" selected>United States</option>
        <option value="VN">Vietnam</option>
        <option value="JP">Japan</option>
        <option value="KR">Korea</option>
        <option value="FR">France</option>
        <option value="DE">Germany</option>
      </select>
    </div>

    <!-- Sở thích -->
    <div class="row">
      <label>Sở thích:</label>
      <label class="inline"><input type="checkbox" name="hobbies" value="Đọc sách"> Đọc sách</label>
      <label class="inline"><input type="checkbox" name="hobbies" value="Du lịch" > Du lịch</label>
      <label class="inline"><input type="checkbox" name="hobbies" value="Âm nhạc" > Âm nhạc</label>
      <label class="inline"><input type="checkbox" name="hobbies" value="other"> Khác</label>
    </div>

    <!-- Ghi chú -->
    <div class="row">
      <label for="note">Ghi chú:</label>
      <input id="note" name="note" type="text">
    </div>

    <!-- Nút -->
    <div class="row actions">
      <button type="submit">Đăng ký</button>
    </div>
    <p style="white-space:pre-line">${message}</p>
  </form>
</div>
</body>
</html>
