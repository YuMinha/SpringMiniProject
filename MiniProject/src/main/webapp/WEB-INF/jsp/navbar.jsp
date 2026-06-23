<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.mycom.myapp.customers.dto.CustomerDto" %>
<%
	CustomerDto customerDto = (CustomerDto) session.getAttribute("customerDto");
%>
	<nav class="navbar navbar-expand-lg bg-light">
	  <div class="container">
	    <a class="navbar-brand fw-bold" href="/pages/main">📚 마당 도서 관리</a>
	    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
	      <span class="navbar-toggler-icon"></span>
	    </button>
		<div class="collapse navbar-collapse" id="navbarSupportedContent">
		  <ul class="navbar-nav ms-lg-auto align-items-center">
			<% if(customerDto != null){ %>
				<li class="nav-item me-lg-3 my-1 my-lg-0">
			      <span class="text-secondary"><%=customerDto.getName()%> 님</span>
			    </li>
			    <li class="nav-item my-1 my-lg-0">
			      <a class="nav-link text-danger" href="/pages/logout">Logout</a>
			    </li>
			<% } else { %>
				<li class="nav-item me-lg-3 my-1 my-lg-0">
					<a class="nav-link text-primary" href="/pages/login">로그인</a>
				</li>
				<li class="nav-item my-1 my-lg-0">
					<a class="nav-link text-dark" href="/pages/register">회원가입</a>
				</li>
			<% } %>
		  </ul>		  
		</div>
	  </div>
	</nav>