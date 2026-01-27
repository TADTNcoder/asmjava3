<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Country Select</title>
<style>
body {
  font-family: Arial, sans-serif;
  background-color: #f4f6f9;
  margin: 20px;
  color: #333;
}

/* Select box */
select[name="country"] {
  padding: 8px 12px;
  border: 1px solid #ccc;
  border-radius: 6px;
  background-color: #fff;
  font-size: 14px;
  cursor: pointer;
  margin-bottom: 20px;
  transition: border-color 0.3s, box-shadow 0.3s;
}

select[name="country"]:hover {
  border-color: #666;
}

select[name="country"]:focus {
  border-color: #007bff;
  box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
  outline: none;
}

/* Table */
table {
  width: 100%;
  border-collapse: collapse;
  margin-top: 15px;
  background-color: #fff;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
}

thead {
  background-color: #007bff;
  color: white;
  text-align: left;
}

thead th {
  padding: 12px;
  font-size: 14px;
  letter-spacing: 0.5px;
}

tbody td {
  padding: 10px 12px;
  border-bottom: 1px solid #e0e0e0;
  font-size: 14px;
}

tbody tr:nth-child(even) {
  background-color: #f9f9f9;
}

tbody tr:hover {
  background-color: #eaf3ff;
  transition: background-color 0.2s ease-in-out;
}

</style>
</head>
<body>
  <select name="country">
    <c:forEach var="ct" items="${countries}">
      <option value="${ct.id}">${ct.name}</option>
    </c:forEach>
  </select>
  <table>
<thead>
<tr>
<th>No.</th>
<th>Id</th>
<th>Name</th>
</tr>
</thead>
<tbody>
<c:forEach var="ct" items="${countries}" varStatus="vs">
<tr>
<td>${vs.count}</td>
<td>${ct.id}</td>
<td>${ct.name}</td>
</tr>
</c:forEach>
</tbody>
</table>
</body>
</html>
