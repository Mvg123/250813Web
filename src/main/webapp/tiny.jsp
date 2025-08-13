<%@page import="dto.TinyDTO"%>
<%@page import="java.util.List"%>
<%@page import="dao.TinyDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.sql.*" %>
<%
TinyDAO dao = new TinyDAO();
List<TinyDTO> list = dao.selectList();
%>
<!DOCTYPE html>
<html>
<head>
<style>
/*테이블*/
	table, th, td{
	border:1px solid #ccc;
	border-collapse: collapse;
	}
	th,td{padding:10px 20px;}
</style>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<table>
<%
for (TinyDTO dto : list){
%>
	<tr>
		<td><a href="view.jsp?num=<%=dto.getNum() %>"><%=dto.getNum() %></a></td>
		<td><%=dto.getContent() %></td>
	</tr>
<% 
}
%>
</table>
<td><button type="button" onclick="location.href=' insertForm.jsp'">글쓰기</button></td>
</body>
</html>