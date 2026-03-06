<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="Model.Receptionist"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Receptionists</title>

<style>

body{
font-family: Arial;
background:#f4f6f9;
}

h2{
text-align:center;
margin-top:30px;
}

table{
width:90%;
margin:30px auto;
border-collapse:collapse;
background:white;
}

th,td{
border:1px solid #ddd;
padding:10px;
text-align:center;
}

th{
background:#2c3e50;
color:white;
}

tr:hover{
background:#f2f2f2;
}

</style>

</head>
<body>

<h2>Receptionist List</h2>

<table>

<tr>
<th>ID</th>
<th>Full Name</th>
<th>Email</th>
<th>Phone</th>
<th>Address</th>
<th>Username</th>
</tr>

<%
List<Receptionist> receptionistList =
(List<Receptionist>)request.getAttribute("receptionistList");

if(receptionistList != null){
for(Receptionist r : receptionistList){
%>

<tr>

<td><%= r.getId() %></td>
<td><%= r.getFullName() %></td>
<td><%= r.getEmail() %></td>
<td><%= r.getPhone() %></td>
<td><%= r.getAddress() %></td>
<td><%= r.getUsername() %></td>

</tr>

<%
}
}
%>

</table>

</body>
</html>