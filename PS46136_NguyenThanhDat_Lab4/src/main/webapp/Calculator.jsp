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
        background: #f9f9f9;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }
    form {
        background: white;
        padding: 20px 30px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        text-align: center;
    }
    input {
        width: 200px;
        padding: 8px 12px;
        margin: 8px 0;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 16px;
    }
    button {
        margin: 10px 5px;
        padding: 8px 16px;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.2s;
    }
    button:hover {
        transform: scale(1.05);
    }
    button:first-of-type {
        background-color: #4CAF50;
        color: white;
    }
    button:last-of-type {
        background-color: #f44336;
        color: white;
    }
    .message {
        margin-top: 15px;
        font-size: 18px;
        font-weight: bold;
        color: #333
        ;
    }
</style>
</head>
<body>

    <c:url value="/calculate" var="cal"/>
    <form method="post">
        <input name="a" placeholder="Nhập số A"><br>
        <input name="b" placeholder="Nhập số B"><br>
        <button formaction="${cal}/add">+</button>
        <button formaction="${cal}/sub">-</button>
        <div class="message">${message}</div>
    </form>
    
</body>
</html>