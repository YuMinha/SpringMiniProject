<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.mycom.myapp.customers.dto.CustomerDto" %>
<%
	CustomerDto customerDto = (CustomerDto) session.getAttribute("customerDto");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>마당 도서 관리 시스템 - 메인</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
</head>
<body>
	<%@ include file="navbar.jsp" %>
	
	<div class="container mt-5" style="max-width: 700px;">

		<h2 class="text-center mb-4 fw-bold">마당 도서 관리 시스템</h2>
		
		<div class="list-group shadow-sm">
			<a href="/pages/books" class="list-group-item list-group-item-action fs-5 py-3">
				1. 도서 관리
			</a>
			<a href="/pages/customers" class="list-group-item list-group-item-action fs-5 py-3">
				2. 회원 관리
			</a>
			<a href="/pages/orders" class="list-group-item list-group-item-action fs-5 py-3">
				3. 도서 주문
			</a>
		</div>
		
	</div>	

</body>
</html>