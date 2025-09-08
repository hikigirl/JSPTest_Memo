--DDL
DROP SEQUENCE seqMemo;
DROP TABLE tblMemo;

CREATE TABLE tblMemo(
	seq NUMBER PRIMARY KEY,
	name varchar2(30) NOT NULL,
	pw varchar2(30) NOT NULL,
	memo varchar2(2000) NOT NULL,
	regdate DATE DEFAULT sysdate NOT NULL
);

CREATE SEQUENCE seqMemo;

--DML
--쓰기
INSERT INTO tblMemo(seq, name, pw, memo, regdate) VALUES (seqMemo.nextVal, '홍길동', '1111', '메모입니다.', DEFAULT);

--조회
SELECT * FROM tblMemo ORDER BY seq DESC;

--작성자 확인하기 -> 암호 입력 + 확인
SELECT count(*) AS cnt FROM tblMemo WHERE seq = 1 AND pw = '사용자입력암호';

--수정
UPDATE tblMemo SET memo = '수정된 메모입니다.' WHERE seq = 1;

--삭제
DELETE FROM tblMemo WHERE seq = 1;