# JSP와 JDBC 연동

## 메모장 만들기

## 새 프로젝트 만들기

Dynamic Web Project

1. Project name: "Memo"
2. Context root: "memo"
3. web.xml 체크

---

## 메모장

- JSP Model 1
- Oracle + JDBC

### 구현업무

- 메모 CRUD
- 권한 처리
  - 작성자 확인 -> 수정 or 삭제
  - 모든 사용자 -> 읽기 or 쓰기

### 설계

#### DB

- script.sql

#### 사이트 구조, 화면설계

- 간단해서 생략

#### 라이브러리 추가

- WEB-INF - lib
- jstl-1.2.jar
- ojdbc8.jar

#### 파일 생성

- 조회: webapp -> "list.jsp" (시작 페이지)
- 쓰기: webapp -> "add.jsp"(폼), "addok.jsp"(처리)
- 수정: webapp -> "edit.jsp"(폼), "editok.jsp"(처리)
- 삭제: webapp -> "del.jsp"(폼), "delok.jsp"(처리)
- 템플릿: webapp -> "template.jsp"
- 조각 페이지: webapp -> inc ->"header.jsp", "asset.jsp"
- 리소스
  - webapp -> asset -> css -> main.css
  - webapp -> asset -> js
  - webapp -> asset -> images
- JDBC: src/main/java -> com.test.memo -> DBUtil.java

---

### 경로 작성 시

- 상대 경로(.)
- 절대 경로(/)

### 클라이언트 코드(HTML, CSS, JavaScript)

- /context root = webapp 폴더

### 서버 코드(Java, JSP)

- / = webapp 폴더

### 페이지 호출 시 주의사항

1. 그냥 호출(test.jsp)
   1. list.jsp
   2. add.jsp
2. 정보 전달 + 호출 (test.jsp?seq=10)
   1. edit.jsp?seq=10

---

## 작업 순서

** 반환값이 없는 작업(insert, update, delete)들은 업무 흐름이 거의 비슷함.

1. template.jsp, asset.jsp
2. list.jsp에서 HTML 작성
3. main.css에서 CSS 작성
4. add.jsp
   1. input 태그의 name과 DB의 컬럼명을 동일하게 작성하는 습관 들이기
5. addok.jsp
   1. 데이터 가져오기(name, pw, memo)
   2. DB작업 -> 메모 쓰기
   3. 실행 결과 마무리
6. list.jsp와 DB 연동
   1. DB작업 - 목록 가져오기
   2. 결과셋 - 화면 출력
7. 수정과 삭제
   1. 수정과 삭제를 위해 쿼리 스트링으로 pk를 넘긴다.(글번호)
8. edit.jsp
   1. 데이터 가져오기
   2. DB 작성 -> select
   3. 결과 데이터를 컨트롤에 출력
   4. 암호와 DB상의 데이터를 비교 및 검증
   5. 히든 태그로 글번호를 넘김
9. editok.jsp
   1. 데이터 가져오기(pw, memo, seq)
   2. 사용자가 입력한 암호와 작성자가 입력한 암호가 같은지 검증
   3. DB작업 -> 메모 수정하기(update)
   4. 실행 결과 마무리
      1. history.back을 이용해서 비밀번호 잘못 입력했을 경우 기존 수정하고 있던 내용이 날아가지 않도록 함
10. del.jsp
    1. 데이터 가져오기(seq)
    2. 암호 입력 -> 전송
11. delok.jsp
    1. 데이터 가져오기(pw, seq)
    2. 사용자가 입력한 암호와 작성자가 입력한 암호가 같은지 검증
    3. DB작업 -> 메모 삭제하기(delete)
    4. 실행 결과 마무리
