<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<form action="${pageContext.request.contextPath}/form/update" method="post">
<div>Fullname:</div>
    <input type="text" name="fullname" value="${user.fullname}" ${editable ? "readonly" : ""} />
    
    
<div>Gender:</div>
<input type="radio" name="gender" value="true" 
       ${user.gender ? "checked" : ""}> Male<br>
<input type="radio" name="gender" value="false" 
       ${!user.gender ? "checked" : ""}> Female<br>
       
       
<div>Country:</div>
<select name="country">
    <option value="VN" ${user.country == 'VN' ? "selected" : ""}>Việt Nam</option>
    <option value="US" ${user.country == 'US' ? "selected" : ""}>United States</option>
    <option value="CN" ${user.country == 'CN' ? "selected" : ""}>China</option>
</select>

<hr>
<button type="submit" ${editable ? "disabled" : ""}>Create</button>
<button>Update</button>
</form>
</body>
</html>