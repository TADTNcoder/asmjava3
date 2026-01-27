<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: #f5f6fa;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }
    form {
        background: white;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        width: 320px;
        text-align: center;
    }
    form h2 {
        margin-bottom: 20px;
        color: #333;
    }
    input {
        width: 100%;
        padding: 10px 12px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 15px;
    }
    input:focus {
        border-color: #4a90e2;
        outline: none;
        box-shadow: 0 0 4px rgba(74,144,226,0.4);
    }
    button {
        width: 100%;
        padding: 10px;
        margin-top: 15px;
        background: #4a90e2;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: bold;
        color: white;
        cursor: pointer;
        transition: 0.2s;
    }
    button:hover {
        background: #357ab7;
    }
    .message {
        margin-top: 15px;
        font-size: 14px;
        font-weight: bold;
        color: #d63031;
    }
</style>
</head>

<body>
    <c:url value="/account/login" var="url"/>
    <form action="${url}" method="post">
        <h2>Đăng nhập</h2>
        <input name="username" type="text" placeholder="Username"><br>
        <input name="password" type="password" placeholder="Password"><br>
        <button>Login</button>
         <div class="message">${message}</div>
    </form>
   
</body>
</html>