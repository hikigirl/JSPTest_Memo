<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
	
	<!-- input 태그의 name과 DB의 컬럼명을 동일하게 작성하는 습관 들이기 -->
	<form action="/memo/addok.jsp" method="post">
	<table class="vertical">
		<tr>
			<th>이름</th>
			<td><input type="text" name="name" required /></td>
			<!-- input 태그에 대해 유효성 검사 꼭 해야하지만 지금은 일단 패스 -->
		</tr>
		<tr>
			<th>암호</th>
			<td><input type="password" name="pw" required /></td>
		</tr>
		<tr>
			<th>메모</th>
			<td><textarea name="memo" class="full" required></textarea></td>
		</tr>
	</table>
	
	<div>
		<button class="add" type="submit">쓰기</button>
		<button class="back" type="button" onclick="location.href='/memo/list.jsp';">돌아가기</button>
	</div>
	
	</form>
	
	
	<script>
		
	</script>
</body>
</html>