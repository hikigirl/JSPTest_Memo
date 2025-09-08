<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.test.memo.DBUtil"%>
<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	/* 1. 데이터 가져오기(name, pw, memo)
	2. DB작업 -> 메모 쓰기
	3. 실행 결과 마무리 */
	
	//POST방식으로 넘어왔으므로 인코딩 처리
	request.setCharacterEncoding("UTF-8");
	
	String name = request.getParameter("name");
	String pw = request.getParameter("pw");
	String memo = request.getParameter("memo");
	
	//2. DB
	DBUtil util = new DBUtil();
	Connection conn = null;
	PreparedStatement stat = null;
	
	//예외 처리가 서블릿에서 되어있으므로 일단은 생략
	conn = util.open(); //DB 접속
	
	//? 3개 -> name, pw, memo
	String sql = "INSERT INTO tblMemo(seq, name, pw, memo, regdate) VALUES (seqMemo.nextVal, ?, ?, ?, DEFAULT)";
	
	stat = conn.prepareStatement(sql);
	stat.setString(1, name);
	stat.setString(2, pw);
	stat.setString(3, memo);
	
	int result = stat.executeUpdate();
	
	stat.close();
	conn.close();
	
	/* 방법 3(JSP 스타일) */
	if (result >= 1) {
		response.sendRedirect("/memo/list.jsp"); //예외적으로 context root를 적어야 함 -> javascript 코드로 변하기 때문
	} else {
		out.println("<script>alert('failed'); location.href = '/memo/add.jsp';</script>");
		out.close();
	}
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
	<h2>메모 <small>작성하기</small></h2>
	
	<!-- 방법 1(HTML)-->
	<%-- <% if (result >= 1) { %>
	<div class="message">
		메모 작성을 완료했습니다.
	</div>
	<div>
		<button class="back" type="button" onclick="location.href='/memo/list.jsp';">돌아가기</button>
	</div>
	<% } %>
	
	<% if (result == 0) { %>
	<div class="message">
		메모 작성을 실패했습니다.
	</div>
	<div>
		<button class="back" type="button" onclick="location.href='/memo/add.jsp';">돌아가기</button>
	</div>
	<% } %> --%>
	
	<script>
		/* 방법 2(JavaScript) */
		<%-- <% if (result >= 1) { %>
		alert('메모 작성을 완료했습니다.');
		location.href = '/memo/list.jsp';
		<% } %>
		
		<% if (result == 0) { %>
		alert('메모 작성을 실패했습니다.');
		location.href = '/memo/add.jsp';
		<% } %> --%>
		
	</script>
</body>
</html>