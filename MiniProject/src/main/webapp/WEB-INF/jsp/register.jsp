<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
<title>회원 가입</title>
</head>
<body>
	<%@ include file="navbar.jsp" %>
	<div class="container mt-4">
		<div class="mt-5 mb-3 d-flex justify-content-center">
			<h1>마당 도서 관리 시스템</h1>
		</div>
		
		<div class="mb-3 d-flex justify-content-center">
			<h2>회원 가입</h2>
		</div>
		
		<form novalidate>
			<div class="mb-3">
			  <label for="userName" class="form-label">User Name</label>
			  <input type="text" class="form-control" id="userName" placeholder="이름을 입력하세요.">
			  <div class="valid-feedback">Valid</div>
			  <div class="invalid-feedback">User Name 은 2글자 이상입니다.</div>
			</div>

			<div class="mb-3">
			  <label for="userPassword" class="form-label">User Password</label>
			  <input type="password" class="form-control" id="userPassword" placeholder="비밀번호를 입력하세요.">
			  <div class="valid-feedback">Valid</div>
			  <div class="invalid-feedback">Password 는 적어도 1개의 특수문자, 알파벳, 숫자를 포함해야 합니다.</div>			  
			</div>
			<div class="mb-3">
			  <label for="userPassword2" class="form-label">Confirm User Password</label>
			  <input type="password" class="form-control" id="userPassword2" placeholder="비밀번호를 한번 더 입력하세요.">
			  <div class="valid-feedback">Valid</div>
			  <div class="invalid-feedback">Password 가 일치하지 않습니다.</div>			  
			</div>

			<div class="mb-3">
			  <label for="userEmail" class="form-label">User Email</label>
			  <input type="email" class="form-control" id="userEmail" placeholder="이메일을 입력하세요.">
			  <div class="valid-feedback">Valid</div>
			  <div class="invalid-feedback">Email 형식이 올바르지 않습니다.</div>			  
			</div>

			<div class="mb-3">
			  <label for="address" class="form-label">Address (주소)</label>
			  <input type="text" class="form-control" id="address" placeholder="주소를 입력하세요.">
			  <div class="valid-feedback">Valid</div>
			  <div class="invalid-feedback">주소는 필수 입력 항목입니다.</div>
			</div>

			<div class="mb-3">
			  <label for="phone" class="form-label">Phone (연락처)</label>
			  <input type="text" class="form-control" id="phone" placeholder="010-0000-0000 형태로 입력하세요.">
			  <div class="valid-feedback">Valid</div>
			  <div class="invalid-feedback">연락처를 입력해 주세요.</div>
			</div>
		</form>
		<button id="btnRegister" class="btn btn-primary mb-5">회원 가입</button>
	</div>
	
	<script>
		window.onload = function(){
			document.querySelector("#btnRegister").onclick = function(){
				// 필수 입력 체크
				if(document.querySelector("#userName").value == '' || 
				   document.querySelector("#userPassword").value == '' || 
				   document.querySelector("#userEmail").value == '' ||
				   document.querySelector("#address").value == '' ||
				   document.querySelector("#phone").value == '') {
					alert("모든 입력 항목을 채워주세요.");
					return;
				}
				
				if( document.querySelectorAll("form .is-invalid").length > 0 ){
					alert("입력이 올바르지 않습니다.");
					return;
				}
				register();
			}
			
			// 실시간 유효성 블러 이벤트
			document.querySelector("#userName").onblur = function(){
				if( validateUserName( this.value ) ){
					this.classList.remove("is-invalid");
					this.classList.add("is-valid");
				}else{
					this.classList.remove("is-valid");
					this.classList.add("is-invalid");
				}
			}
			
			document.querySelector("#userPassword").onblur = function(){
				if( validateUserPassword( this.value ) ){
					this.classList.remove("is-invalid");
					this.classList.add("is-valid");
				}else{
					this.classList.remove("is-valid");
					this.classList.add("is-invalid");
				}
			}
			
			document.querySelector("#userPassword2").onblur = function(){
				if( validateUserPassword2( this.value ) ){
					this.classList.remove("is-invalid");
					this.classList.add("is-valid");
				}else{
					this.classList.remove("is-valid");
					this.classList.add("is-invalid");
				}
			}
			
			document.querySelector("#userEmail").onblur = function(){
				if( validateUserEmail( this.value ) ){
					this.classList.remove("is-invalid");
					this.classList.add("is-valid");
				}else{
					this.classList.remove("is-valid");
					this.classList.add("is-invalid");
				}
			}

			document.querySelector("#address").onblur = function(){
				if( this.value.trim() != '' ){
					this.classList.remove("is-invalid");
					this.classList.add("is-valid");
				}else{
					this.classList.remove("is-valid");
					this.classList.add("is-invalid");
				}
			}

			document.querySelector("#phone").onblur = function(){
				if( this.value.trim() != '' ){
					this.classList.remove("is-invalid");
					this.classList.add("is-valid");
				}else{
					this.classList.remove("is-valid");
					this.classList.add("is-invalid");
				}
			}
		}

		async function register(){
			// 데이터 수집 (custId 제외)
			let name = document.querySelector("#userName").value;
			let password = document.querySelector("#userPassword").value;
			let email = document.querySelector("#userEmail").value;
			let address = document.querySelector("#address").value;
			let phone = document.querySelector("#phone").value;
			
			let urlParams = new URLSearchParams({
				name: name,
				password: password,
				email: email,
				address: address,
				phone: phone
			});
			
			let fetchOptions = {
				method: "post",
				body: urlParams
			}
			
			// 백엔드 컨트롤러 경로 연동
			let response = await fetch("/customers/register", fetchOptions);
			let data = await response.json();
			
			if( data.result == "success" ){
				alert("회원 가입 성공했습니다. 로그인 페이지로 이동합니다.");
				window.location.href="/pages/login";
			}else{
				alert("회원 가입 중 문제가 생겼습니다. 다시 시도해 주세요.");
			}
		}
		
		function validateUserName(userName){
			return userName.length >= 2;
		}
		
		function validateUserPassword(userPassword){
			let patternEngAtListOne = new RegExp(/[a-zA-Z]+/);
			let patternSpeAtListOne = new RegExp(/[~!@#$%^&*()_+|<>?:{}]+/);
			let patternNumAtListOne = new RegExp(/[0-9]+/);
		
			return patternEngAtListOne.test(userPassword) && 
			       patternSpeAtListOne.test(userPassword) && 
			       patternNumAtListOne.test(userPassword);
		}
		
		function validateUserPassword2(userPassword2){
			return userPassword2 == document.querySelector("#userPassword").value;
		}
		
		function validateUserEmail(userEmail){
			let regexp = /^[0-9a-zA-Z]([-_.]?[0-9a-zA-Z])*@[0-9a-zA-Z]([-_.]?[0-9a-zA-Z])*.[a-zA-Z]{2,3}$/i;
			return regexp.test(userEmail);
		}	
	</script>	
</body>
</html>