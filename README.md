# JSP와 JDBC 연동

## 새 프로젝트 만들기

Dynamic Web Project

1. Project name: "Memo"
2. Context root: "memo"
3. web.xml 체크

----------

## 메모장 만들기

- JSP Model 1

## 구현업무

- 메모 CRUD
- 권한 처리
- -> 작성자 확인 -> 수정 or 삭제
- -> 모든 사용자 -> 읽기 or 쓰기

## DB

- script.sql

## 사이트 구조, 화면설계

- 간단해서 생략

## 라이브러리 추가

- WEB-INF - lib
- jstl-1.2.jar
- ojdbc8.jar

## 파일 생성

- 조회: webapp -> "list.jsp" (시작 페이지)
- 쓰기: webapp -> "add.jsp"(폼), "addok.jsp"(처리)
- 수정: webapp -> "edit.jsp"(폼), "editok.jsp"(처리)
- 삭제: webapp -> "del.jsp"(폼), "delok.jsp"(처리)

- 템플릿: webapp -> "template.jsp"

- 조각: webapp -> inc ->"header.jsp", "asset.jsp"

- 리소스: webapp -> asset -> css -> main.css
- webapp -> asset -> js
- webapp -> asset -> images

- JDBC: src/main/java -> com.test.memo -> DBUtil.java

## 경로 작성 시

- 상대 경로(.)
- 절대 경로(/)

## 클라이언트 코드(HTML, CSS, JavaScript)

- /context root = webapp 폴더

## 서버 코드(Java, JSP)

- / = webapp 폴더

## 작업 순서

1. template.jsp, asset.jsp
2. list.jsp에서 HTML 작성
3. main.css에서 CSS 작성
