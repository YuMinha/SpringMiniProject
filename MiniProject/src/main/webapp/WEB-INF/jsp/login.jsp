<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
<title>로그인</title>
</head>
<body>
	<%@ include file="navbar.jsp" %>
	<div class="container mt-4">
		<div class="mt-5 mb-3 d-flex justify-content-center">
			<h1>마당 도서 관리 시스템</h1>
		</div>
		
		<div class="mb-3 d-flex justify-content-center">
			<h2>로그인</h2>
		</div>
		
		<form novalidate>
			<div class="mb-3">
			  <label for="userEmail" class="form-label">User Email</label>
			  <input type="email" class="form-control" id="userEmail" placeholder="이메일을 입력하세요." value="q123@1234.com">	  
			</div>
			<div class="mb-3">
			  <label for="userPassword" class="form-label">User Password</label>
			  <input type="password" class="form-control" id="userPassword" placeholder="비밀번호를 입력하세요." value="q12~">		  
			</div>
		</form>
		
		<div class="d-flex gap-2">
			<button id="btnLogin" class="btn btn-primary">로그인</button>
			<button type="button" class="btn btn-outline-secondary" onclick="location.href='/pages/register'">회원 가입</button>
		</div>
	</div>
	
	<script>
		window.onload = function(){
			document.querySelector("#btnLogin").onclick = function(){
				if( document.querySelector("#userEmail").value == '' || document.querySelector("#userPassword").value == '' ){
					alert("입력이 올바르지 않습니다.");
					return;
				}
				
				login();
			}
		}

		async function login(){
			let userEmail = document.querySelector("#userEmail").value;
			let userPassword = document.querySelector("#userPassword").value;
			
			let urlParams = new URLSearchParams({
				email: userEmail,
				password: userPassword
			});
			
			let fetchOptions = {
				method: "post",
				body: urlParams
			}
			
			let response = await fetch("/auth/login", fetchOptions);
			let data = await response.json();
			
			if( data.result == "success" ){
				window.location.href="/pages/main";
			}else{
				alert("이메일 또는 비밀번호가 올바르지 않습니다. 다시 시도해 주세요.");
			}
		}
	</script>	
</body>
</html>