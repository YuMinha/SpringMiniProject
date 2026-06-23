<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // 로그인 세션이 없으면 로그인 페이지로 이동
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("/pages/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>마당 도서 관리 시스템 - 메인</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">

	<div class="d-flex justify-content-between align-items-center mb-4">
		<h1>안녕하세요! 마당 도서 관리 시스템입니다.</h1>
		<div>
			<span class="badge bg-secondary me-2"><%= userEmail %> 님</span>
			<a href="/pages/logout" class="btn btn-sm btn-danger">로그아웃</a>
		</div>
	</div>
	
	<nav class="card p-3">
        <ul class="nav flex-column">
            <li class="nav-item"><a class="nav-link fs-5" href="/pages/books">1. 도서 관리</a></li>
            <li class="nav-item"><a class="nav-link fs-5" href="/pages/customers">2. 회원 관리</a></li>
            <li class="nav-item"><a class="nav-link fs-5" href="/pages/orders">3. 도서 주문</a></li>
        </ul>
    </nav>
    
</body>
</html>