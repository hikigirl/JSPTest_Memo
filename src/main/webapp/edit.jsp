<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.test.memo.DBUtil"%>
<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	//1.
	String seq = request.getParameter("seq");
	//2.
	DBUtil util = new DBUtil();
	Connection conn = null;
	PreparedStatement stat = null;
	ResultSet rs = null;
	
	String sql = "SELECT * FROM tblMemo where seq = ?";
	
	conn = util.open();
	stat = conn.prepareStatement(sql);
	
	stat.setString(1, seq);
	
	
	rs = stat.executeQuery();
	
	String name = "";
	String memo = "";
	
	if (rs.next()) {
		name = rs.getString("name");
		memo = rs.getString("memo");
	}
	
	rs.close();
	stat.close();
	conn.close();

%>
<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="UTF-8">
	<title>Memo</title>
	<%@ include file="/inc/asset.jsp" %>
	<style>
		
	</style>
</head>
<body>
	<%@ include file="/inc/header.jsp" %>
	<h2>메모 <small>수정하기</small></h2>
	
	<!-- input 태그의 name과 DB의 컬럼명을 동일하게 작성하는 습관 들이기 -->
	<form action="/memo/editok.jsp" method="post">
	<table class="vertical">
		<tr>
			<th>이름</th>
			<td><input type="text" name="name" required value='<%= name %>' readonly/></td>
			<!-- input 태그에 대해 유효성 검사 꼭 해야하지만 지금은 일단 패스 -->
		</tr>
		<tr>
			<th>암호</th>
			<td><input type="password" name="pw" required /></td>
		</tr>
		<tr>
			<th>메모</th>
			<td><textarea name="memo" class="full" required><%= memo %></textarea></td>
		</tr>
	</table>
	
	<div>
		<button class="edit" type="submit">수정하기</button>
		<button class="back" type="button" onclick="location.href='/memo/list.jsp';">돌아가기</button>
	</div>
	
	<!-- hidden 태그로 작성한 값은 소스 보기에서 확인할 것  -->
	<input type="hidden" name="seq" value = "<%= seq %>" />
	</form>
	
	
	<script>
		
	</script>
</body>
</html>