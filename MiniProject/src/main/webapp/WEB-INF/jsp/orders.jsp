<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.mycom.myapp.customers.dto.CustomerDto" %>
<%
	CustomerDto customerDto = (CustomerDto) session.getAttribute("customerDto");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>주문 관리</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
	<%@ include file="navbar.jsp" %>
	<div class="container mt-4">
		<div class="d-flex justify-content-between align-items-center mb-3">
			<h2>주문 관리</h2>
			<a class="btn btn-outline-secondary btn-sm" href="/pages/main">메인으로</a>
		</div>
	
	
		<form class="row g-2">
			<div class="col-md-2">
				<label for="orderid" class="form-label">주문번호</label>
				<input type="number" class="form-control" id="orderid">
			</div>
			<div class="col-md-2">
				<label for="custid" class="form-label">고객번호</label>
				<input type="number" class="form-control" id="custid">
			</div>
			<div class="col-md-2">
				<label for="bookid" class="form-label">도서번호</label>
				<input type="number" class="form-control" id="bookid">
			</div>
			<div class="col-md-2">
				<label for="saleprice" class="form-label">판매가</label>
				<input type="number" class="form-control" id="saleprice">
			</div>
			<div class="col-md-3">
				<label for="orderdate" class="form-label">주문일</label>
				<input type="date" class="form-control" id="orderdate">
			</div>
		</form>
	
		<div class="mt-3 d-flex gap-2">
			<button id="btnNew" class="btn btn-outline-secondary">신규번호</button>
			<button id="btnInsert" class="btn btn-primary">등록</button>
			<button id="btnUpdate" class="btn btn-success">수정</button>
			<button id="btnDelete" class="btn btn-danger">삭제</button>
			<button id="btnClear" class="btn btn-outline-dark">초기화</button>
		</div>
		
		<hr>
		<table class="table table-hover table-bordered">
			<thead class="table-light">
				<tr>
					<th>주문번호</th>
					<th>고객번호</th>
					<th>고객명</th>
					<th>도서번호</th>
					<th>도서명</th>
					<th>판매가</th>
					<th>주문일</th>
				</tr>
			</thead>
			<tbody id="ordersTbody"></tbody>
		</table>
	</div>
	<script>
		window.onload = function(){
			listOrders();
			document.querySelector("#btnNew").onclick = nextOrderid;
			document.querySelector("#btnInsert").onclick = insertOrders;
			document.querySelector("#btnUpdate").onclick = updateOrders;
			document.querySelector("#btnDelete").onclick = deleteOrders;
			document.querySelector("#btnClear").onclick = clearForm;
		}

		async function listOrders(){
			let response = await fetch("/orders/list");
			let data = await response.json();
			makeListHtml(data);
		}

		function makeListHtml(list){
			let listHtml = ``;
			list.forEach(order => {
				listHtml +=
					`<tr style="cursor:pointer" data-orderid="\${order.orderid}">
						<td>\${order.orderid}</td>
						<td>\${order.custid}</td>
						<td>\${order.custName ?? ""}</td>
						<td>\${order.bookid}</td>
						<td>\${order.bookName ?? ""}</td>
						<td>\${order.saleprice}</td>
						<td>\${order.orderdate ?? ""}</td>
					</tr>`;
			});

			document.querySelector("#ordersTbody").innerHTML = listHtml;
			document.querySelectorAll("#ordersTbody tr").forEach(tr => {
				tr.onclick = function(){
					detailOrders(this.getAttribute("data-orderid"));
				}
			});
		}

		async function detailOrders(orderid){
			let response = await fetch("/orders/detail/" + orderid);
			let data = await response.json();
			document.querySelector("#orderid").value = data.orderid;
			document.querySelector("#custid").value = data.custid;
			document.querySelector("#bookid").value = data.bookid;
			document.querySelector("#saleprice").value = data.saleprice;
			document.querySelector("#orderdate").value = data.orderdate;
		}

		async function nextOrderid(){
			let response = await fetch("/orders/next-id");
			let data = await response.json();
			document.querySelector("#orderid").value = data.orderid;
		}

		function clearForm(){
			document.querySelector("#orderid").value = "";
			document.querySelector("#custid").value = "";
			document.querySelector("#bookid").value = "";
			document.querySelector("#saleprice").value = "";
			document.querySelector("#orderdate").value = "";
		}

		function formParams(){
			return new URLSearchParams({
				orderid: document.querySelector("#orderid").value,
				custid: document.querySelector("#custid").value,
				bookid: document.querySelector("#bookid").value,
				saleprice: document.querySelector("#saleprice").value,
				orderdate: document.querySelector("#orderdate").value
			});
		}

		async function insertOrders(){
			let response = await fetch("/orders/insert", { method: "post", body: formParams() });
			let data = await response.json();
			if(data.result == "success"){
				alert("주문 등록 성공");
				listOrders();
				clearForm();
			}else{
				alert("주문 등록 실패");
			}
		}

		async function updateOrders(){
			let response = await fetch("/orders/update", { method: "post", body: formParams() });
			let data = await response.json();
			if(data.result == "success"){
				alert("주문 수정 성공");
				listOrders();
				clearForm();
			}else{
				alert("주문 수정 실패");
			}
		}

		async function deleteOrders(){
			let orderid = document.querySelector("#orderid").value;
			let response = await fetch("/orders/delete/" + orderid);
			let data = await response.json();
			if(data.result == "success"){
				alert("주문 삭제 성공");
				listOrders();
				clearForm();
			}else{
				alert("주문 삭제 실패");
			}
		}
	</script>
</body>
</html>
