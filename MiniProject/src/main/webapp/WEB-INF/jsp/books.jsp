<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.mycom.myapp.customers.dto.CustomerDto" %>
<%
	CustomerDto customerDto = (CustomerDto) session.getAttribute("customerDto");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

<title>도서관리</title>
</head>
<body>
	<%@ include file="navbar.jsp" %>
	
	<div class="container mt-4">

		<h4 class="text-center">도서 관리</h4>
		
		<div class="input-group">
		  <input type="text" class="form-control" placeholder="도서명을 입력하세요." id="inputSearchWord">
		  <button class="btn btn-success" type="button" id="btnSearchWord">검색</button>
		</div>
		
		<table class="table table-hover text-center">
		  <thead>
		    <tr>
		      <th>번호</th>
		      <th>도서명</th>
		      <th>출판사</th>
		      <th>가격</th>
		    </tr>
		  </thead>
		  <tbody id="bookTbody">

		  </tbody>
		</table>
		
		<div id="paginationWrapper"></div>
		
		<button type="button" class="btn btn-primary" id="btnInsertPage">글 쓰기</button>
	</div>	
	
	<div class="modal fade" id="insertBookModal" tabindex="-1" aria-labelledby="insertBookModal" aria-hidden="true">
	  <div class="modal-dialog">
	    <div class="modal-content">
	      <div class="modal-header">
	        <h1 class="modal-title fs-5">글 쓰기</h1>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <div class="modal-body">

			<div class="mb-3">
			  <label for="bookIdInsert" class="form-label">도서번호</label>
			  <input type="text" class="form-control" id="bookIdInsert">
			</div>
			<div class="mb-3">
			  <label for="bookNameInsert" class="form-label">도서명</label>
			  <input type="text" class="form-control" id="bookNameInsert">
			</div>
			<div class="mb-3">
			  <label for="publisherInsert" class="form-label">출판사</label>
			  <input type="text" class="form-control" id="publisherInsert">
			</div>
			<div class="mb-3">
			  <label for="priceInsert" class="form-label">가격</label>
			  <input type="text" class="form-control" id="priceInsert">
			</div>

	      </div>
	      <div class="modal-footer">
	        <button id="btnBookInsert" type="button" class="btn btn-primary">등록</button>
	      </div>
	    </div>
	  </div>
	</div>

	<div class="modal fade" id="detailBookModal" tabindex="-1" aria-labelledby="detailBookModal" aria-hidden="true">
	  <div class="modal-dialog">
	    <div class="modal-content">
	      <div class="modal-header">
	        <h1 class="modal-title fs-5">글 상세</h1>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <div class="modal-body">

	        <div class="table-