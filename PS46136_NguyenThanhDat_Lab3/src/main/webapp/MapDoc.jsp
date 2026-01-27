<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doc</title>
    <style>
    body {
        font-family: Arial, sans-serif;
        background: #f2f2f2;
        margin: 40px;
    }

    .card {
        background: #fff;
        padding: 20px 25px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        max-width: 600px;
        margin: auto;
    }

    .card ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }

    .card li {
        padding: 12px 0;
        border-bottom: 1px solid #eee;
    }

    .card li:last-child {
        border-bottom: none;
    }

    .card strong {
        display: inline-block;
        width: 80px;
        color: #333;
    }

    .card pre {
        white-space: pre-wrap;
        word-wrap: break-word;
        font-family: inherit;
        margin: 5px 0 0 0;
    }
</style>
    </style>
   </head>
<body>

<ul>
<li>Title: ${fn:toUpperCase(item.title)}</li>
<li>Content:
<c:choose>
<c:when test="${fn:length(item.content) > 100}">
${fn:substring(item.content, 0, 100)}...
</c:when>
<c:otherwise>${item.content}</c:otherwise>
</c:choose>
</li>
</ul>
</div>

</body>
</html>
