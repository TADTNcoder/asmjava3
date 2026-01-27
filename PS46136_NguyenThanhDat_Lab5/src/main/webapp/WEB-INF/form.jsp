<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
	<%@ taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt"%>   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
/* Reset mặc định của trình duyệt */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Segoe UI", Tahoma, sans-serif;
}

body {
  background: linear-gradient(135deg, #74b9ff, #a29bfe);
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
}

form {
  background: #fff;
  padding: 30px 40px;
  border-radius: 15px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.1);
  width: 320px;
}

h2 {
  text-align: center;
  margin-bottom: 20px;
  color: #2d3436;
}

input[type="text"],
input[name="fullname"],
input[name="birthday"],
input[name="salary"],
select {
  width: 100%;
  padding: 10px;
  margin: 8px 0 15px;
  border: 1px solid #ccc;
  border-radius: 8px;
  transition: 0.3s;
}

input[type="text"]:focus,
select:focus {
  border-color: #0984e3;
  box-shadow: 0 0 4px #0984e3;
  outline: none;
}

label {
  display: block;
  margin: 5px 0;
  color: #2d3436;
}

input[type="radio"],
input[type="checkbox"] {
  margin-right: 6px;
}

hr {
  margin: 20px 0;
}

button {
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

button:hover {
  background: #74b9ff;
}

</style>
</head>
<body>
<c:url value="/save" var="url"/>
<form action="${url}" method="post">
<input name="fullname" placeholder="fullname"/> <br/>
<input name="birthday" placeholder="MM/dd/yyyy"/> <br/>


<input type="radio" name="gender" value="true"/> Male
<input type="radio" name="gender" value="false"/> Female <br/>


<input type="checkbox" name="hobbies" value="Reading"/> Reading
<input type="checkbox" name="hobbies" value="Traveling"/> Traveling
<input type="checkbox" name="hobbies" value="Music"/> Music <br/>


<select name="country">
<option value="VN">Việt Nam</option>
<option value="US" selected>United States</option>
</select> <br/>


<input name="salary" placeholder="salary"/> <br/>


<hr>
<button>Submit</button>
</form>
</body>
</html>