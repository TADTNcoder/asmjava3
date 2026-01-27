<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Upload Ảnh</title></head>
<style>
  body {
    font-family: Arial, sans-serif;
    background: #f5f7fa;
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 40px;
    margin: 0;
  }

  h2 {
    color: #333;
    margin-bottom: 20px;
  }

  form {
    background: #fff;
    padding: 25px 35px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    text-align: center;
  }

  input[type="file"] {
    margin: 15px 0;
    padding: 8px;
    border: 1px dashed #aaa;
    border-radius: 6px;
    background: #fafafa;
    cursor: pointer;
    width: 100%;
  }

  input[type="file"]:hover {
    border-color: #4a90e2;
  }

  button {
    padding: 10px 18px;
    background: #4a90e2;
    border: none;
    border-radius: 8px;
    font-size: 15px;
    font-weight: bold;
    color: white;
    cursor: pointer;
    transition: 0.2s;
  }

  button:hover {
    background: #357ab7;
  }

  hr {
    margin: 30px 0;
    border: none;
    border-top: 1px solid #ddd;
    width: 100%;
    max-width: 500px;
  }

  p {
    font-size: 15px;
    color: #444;
  }

  img {
    margin-top: 15px;
    max-width: 400px;
    border-radius: 10px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.2);
  }
</style>
<body>
<h2>Upload</h2>

<c:url value="/upload" var="url"/>
<form action="${url}" method="post" enctype="multipart/form-data">
  <input name="photo" type="file"><br>
  <button>Upload</button>
</form>

<hr>
<p>${message}</p>
<c:if test="${not empty fileUrl}">
  <p>Ảnh đã upload:</p>
  <img src="${fileUrl}" alt="uploaded">
</c:if>
</body>
</html>
