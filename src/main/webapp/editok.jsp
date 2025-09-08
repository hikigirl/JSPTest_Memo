<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.test.memo.DBUtil"%>
<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	/* 
	1. 데이터 가져오기(pw, memo, seq)
	2. 사용자가 입력한 암호와 작성자가 입력한 암호가 같은지 검증
	3. DB작업 -> 메모 수정하기(update)
	4. 실행 결과 마무리 */
	
	//POST방식으로 넘어왔으므로 인코딩 처리
	request.setCharacterEncoding("UTF-8");

	String pw = request.getParameter("pw");
	String memo = request.getParameter("memo");
	String seq = request.getParameter("seq");
	
	//2. DB
	DBUtil util = new DBUtil();
	Connection conn = null;
	PreparedStatement stat = null;
	ResultSet rs = null;
	
	//예외 처리가 서블릿에서 되어있으므로 일단은 생략
	conn = util.open(); //DB 접속
	
	//암호 확인 
	String sql = "SELECT count(*) AS cnt FROM tblMemo WHERE seq = ? AND pw = ?";
	stat = conn.prepareStatement(sql);
	stat.setString(1, seq);
	stat.setString(2, pw);
	
	int count = 0;
	
	rs = stat.executeQuery();
	if (rs.next()) {
		count = rs.getInt("cnt");
	}
	rs.close(); //resultset의 용도가 끝나서 닫음(select문과 count를 가져오는 역할)
	stat.close();
	
	if(count > 0) {
		//? 3개 -> name, pw, memo
		sql = "UPDATE tblMemo SET memo = ? WHERE seq = ?";
		stat = conn.prepareStatement(sql);
		
		stat.setString(1, memo);
		stat.setString(2, seq);
		
		int result = stat.executeUpdate();
		
		stat.close();
		conn.close();
		
		/* 방법 3(JSP 스타일) */
		if (result >= 1) {
			response.sendRedirect("/memo/list.jsp"); //예외적으로 context root를 적어야 함 -> javascript 코드로 변하기 때문
		} else {
			out.println("<script>alert('failed'); location.href = '/memo/edit.jsp';</script>");
			out.close();
		}
	} else {
		/* out.println("<script>alert('wrong password'); location.href = '/memo/edit.jsp?seq=" + seq + "';</script>"); */
		
		/* 캐시 사용(이전 상태가 그대로 보존) */
		out.println("<script>alert('wrong password'); history.back();</script>");
		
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
	<h2>메모 <small>수정하기</small></h2>
	
	
	<script>
		
		
	</script>
</body>
</html>