<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>

<title>주문 관리</title>
</head>
<body>
	<%@ include file="navbar.jsp" %>
	
	<div class="container mt-4">

		<div class="d-flex justify-content-between align-items-center mb-3">
			<h2>주문 관리</h2>
			<button type="button" class="btn btn-primary" id="btnInsertPage">주문 등록</button>
		</div>
		
		<div class="card my-3 bg-light">
			<div class="card-body">
				<form class="row g-2" id="searchForm" onsubmit="return false;">
					<div class="col-md-2">
						<label for="searchOrderid" class="form-label">주문번호</label>
						<input type="number" class="form-control form-control-sm" id="searchOrderid">
					</div>
					<div class="col-md-2">
						<label for="searchCustid" class="form-label">고객번호</label>
						<input type="number" class="form-control form-control-sm" id="searchCustid">
					</div>
					<div class="col-md-2">
						<label for="searchBookid" class="form-label">도서번호</label>
						<input type="number" class="form-control form-control-sm" id="searchBookid">
					</div>
					<div class="col-md-2">
						<label for="searchSaleprice" class="form-label">판매가</label>
						<input type="number" class="form-control form-control-sm" id="searchSaleprice">
					</div>
					<div class="col-md-2">
						<label for="searchOrderdate" class="form-label">주문일</label>
						<input type="date" class="form-control form-control-sm" id="searchOrderdate">
					</div>
					<div class="col-md-2 d-flex align-items-end gap-1">
						<button class="btn btn-success btn-sm w-50" type="button" id="btnSearch">검색</button>
						<button class="btn btn-outline-dark btn-sm w-50" type="button" id="btnSearchReset">초기화</button>
					</div>
				</form>
			</div>
		</div>
		
		<table class="table table-hover text-center">
		  <thead>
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
		  <tbody id="ordersTbody">

		  </tbody>
		</table>
		
		<div id="paginationWrapper"></div>
	</div>	
	
	<div class="modal fade" id="insertOrdersModal" tabindex="-1" aria-labelledby="insertOrdersModal" aria-hidden="true">
	  <div class="modal-dialog">
	    <div class="modal-content">
	      <div class="modal-header">
	        <h1 class="modal-title fs-5">주문 등록</h1>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <div class="modal-body">

			<div class="mb-3">
			  <label for="orderidInsert" class="form-label">주문번호</label>
			  <div class="input-group">
			  	<input type="number" class="form-control" id="orderidInsert">
			  	<button id="btnNew" class="btn btn-outline-secondary" type="button">신규번호</button>
			  </div>
			</div>
			<div class="mb-3">
			  <label for="custidInsert" class="form-label">고객번호</label>
			  <input type="number" class="form-control" id="custidInsert">
			</div>
			<div class="mb-3">
			  <label for="bookidInsert" class="form-label">도서번호</label>
			  <input type="number" class="form-control" id="bookidInsert">
			</div>
			<div class="mb-3">
			  <label for="salepriceInsert" class="form-label">판매가</label>
			  <input type="number" class="form-control" id="salepriceInsert">
			</div>
			<div class="mb-3">
			  <label for="orderdateInsert" class="form-label">주문일</label>
			  <input type="date" class="form-control" id="orderdateInsert">
			</div>

	      </div>
	      <div class="modal-footer">
	        <button id="btnOrdersInsert" type="button" class="btn btn-primary">등록</button>
	      </div>
	    </div>
	  </div>
	</div>

	<div class="modal fade" id="detailOrdersModal" tabindex="-1" aria-labelledby="detailOrdersModal" aria-hidden="true">
	  <div class="modal-dialog">
	    <div class="modal-content">
	      <div class="modal-header">
	        <h1 class="modal-title fs-5">주문 상세</h1>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <div class="modal-body">

	        <div class="mb-3">
			  <label for="orderidDetail" class="form-label">주문번호</label>
			  <input type="number" class="form-control" id="orderidDetail" readonly>
			</div>
			<div class="mb-3">
			  <label for="custidDetail" class="form-label">고객번호</label>
			  <input type="number" class="form-control" id="custidDetail">
			</div>
			<div class="mb-3">
			  <label for="bookidDetail" class="form-label">도서번호</label>
			  <input type="number" class="form-control" id="bookidDetail">
			</div>
			<div class="mb-3">
			  <label for="salepriceDetail" class="form-label">판매가</label>
			  <input type="number" class="form-control" id="salepriceDetail">
			</div>
			<div class="mb-3">
			  <label for="orderdateDetail" class="form-label">주문일</label>
			  <input type="date" class="form-control" id="orderdateDetail">
			</div>

	      </div>
	      <div class="modal-footer">
	        <button id="btnOrdersUpdate" type="button" class="btn btn-success">수정</button>
	        <button id="btnOrdersDelete" type="button" class="btn btn-danger">삭제</button>
	      </div>
	    </div>
	  </div>
	</div>

	<script src="/assets/js/util.js"></script>
	<script>
		const insertModal = new bootstrap.Modal(document.querySelector("#insertOrdersModal"));
		const detailModal = new bootstrap.Modal(document.querySelector("#detailOrdersModal"));
	
		let LIST_ROW_COUNT = 10; 
		let OFFSET = 0;				
		let PAGE_LINK_COUNT = 10;	
		let CURRENT_PAGE_INDEX = 1;	
		let TOTAL_LIST_COUNT = 0;	

		window.onload = function() {
			listOrders();
			
			document.querySelector("#btnNew").onclick = nextOrderid;
			
			document.querySelector("#btnSearch").onclick = function() {
				OFFSET = 0;
				CURRENT_PAGE_INDEX = 1;
				listOrders();
			};
			
			document.querySelector("#btnSearchReset").onclick = function() {
				document.querySelector("#searchOrderid").value = "";
				document.querySelector("#searchCustid").value = "";
				document.querySelector("#searchBookid").value = "";
				document.querySelector("#searchSaleprice").value = "";
				document.querySelector("#searchOrderdate").value = "";
				OFFSET = 0;
				CURRENT_PAGE_INDEX = 1;
				listOrders();
			};
			
			document.querySelector("#btnInsertPage").onclick = function() {
				document.querySelector("#orderidInsert").value = "";
				document.querySelector("#custidInsert").value = "";
				document.querySelector("#bookidInsert").value = "";
				document.querySelector("#salepriceInsert").value = "";
				document.querySelector("#orderdateInsert").value = "";
				
				insertModal.show();
			};
			
			document.querySelector("#btnOrdersInsert").onclick = function(){
				if( document.querySelector("#orderidInsert").value == '' || document.querySelector("#custidInsert").value == '' || document.querySelector("#bookidInsert").value == '' || document.querySelector("#salepriceInsert").value == '' || document.querySelector("#orderdateInsert").value == '' ){
					alert("모든 항목을 입력하세요.");
					return;
				}
				insertOrders();
			};
			
			document.querySelector("#btnOrdersUpdate").onclick = function(){
				if( document.querySelector("#custidDetail").value == '' || document.querySelector("#bookidDetail").value == '' || document.querySelector("#salepriceDetail").value == '' || document.querySelector("#orderdateDetail").value == '' ){
					alert("모든 항목을 입력하세요.");
					return;
				}
				updateOrders();
			};

			document.querySelector("#btnOrdersDelete").onclick = function(){
				if( confirm("이 주문 정보를 삭제할까요?") ){
					deleteOrders();
				}
			};
		};
		
		async function listOrders() {
			let orderId = document.querySelector("#searchOrderid").value;
			let custId = document.querySelector("#searchCustid").value;
			let bookId = document.querySelector("#searchBookid").value;
			let salePrice = document.querySelector("#searchSaleprice").value;
			let orderDate = document.querySelector("#searchOrderdate").value;

			let urlParams = "?limit=" + LIST_ROW_COUNT + "&offset=" + OFFSET +
			                "&orderId=" + orderId + "&custId=" + custId + 
			                "&bookId=" + bookId + "&salePrice=" + salePrice + "&searchOrderDate=" + orderDate;

			let response = await fetch("/orders/list" + urlParams);
			let data = await response.json(); 
			
			if( data.result == "success" ) {
				makeListHtml(data.list);
				TOTAL_LIST_COUNT = data.count;
				addPagination();
			} else {
				alert("주문 목록 조회 중 오류가 발생했습니다.");
			}
		}

		function makeListHtml(list) {
			let html = "";
			list.forEach(order => {
				html += `
					<tr style="cursor:pointer;" data-orderid="\${order.orderId}">
						<td>\${order.orderId}</td>
						<td>\${order.custId}</td>
						<td>\${order.custName ? order.custName : ''}</td>
						<td>\${order.bookId}</td>
						<td>\${order.bookName ? order.bookName : ''}</td>
						<td>\${order.salePrice}</td>
						<td>\${order.orderDate ? order.orderDate : ''}</td>
					 </tr>
				`;
			});
			document.querySelector("#ordersTbody").innerHTML = html;
			
			document.querySelectorAll("#ordersTbody tr").forEach( el => {
				el.onclick = function(){
					let orderid = this.getAttribute("data-orderid");
					detailOrders(orderid);
				}
			});
		}

		function addPagination(){
			makePaginationHtml(LIST_ROW_COUNT, PAGE_LINK_COUNT, CURRENT_PAGE_INDEX, TOTAL_LIST_COUNT, "paginationWrapper" );
		}

		function movePage(pageIndex){
			CURRENT_PAGE_INDEX = pageIndex;
			OFFSET = (pageIndex - 1) * LIST_ROW_COUNT;
			listOrders();
		}
		
		async function detailOrders(orderid) {
			let response = await fetch("/orders/detail/" + orderid);
			let data = await response.json();
			
			if(data.result == "success") {
				let order = data.dto;
				document.querySelector("#orderidDetail").value = order.orderId;
				document.querySelector("#custidDetail").value = order.custId;
				document.querySelector("#bookidDetail").value = order.bookId;
				document.querySelector("#salepriceDetail").value = order.salePrice;
				document.querySelector("#orderdateDetail").value = order.orderDate ? order.orderDate : '';
				detailModal.show(); 
			} else {
				alert("주문 상세 조회 중 오류가 발생했습니다.");
			}
		}

		async function nextOrderid() {
			let response = await fetch("/orders/next-id");
			let data = await response.json();
			if(data.result == "success") {
				document.querySelector("#orderidInsert").value = data.orderid;
			} else {
				alert("신규 번호를 가져오지 못했습니다.");
			}
		}
		
		async function insertOrders() {
			let urlParams = new URLSearchParams({
				orderId: document.querySelector("#orderidInsert").value,
				custId: document.querySelector("#custidInsert").value,
				bookId: document.querySelector("#bookidInsert").value,
				salePrice: document.querySelector("#salepriceInsert").value,
				orderDate: document.querySelector("#orderdateInsert").value
			});
			
			let fetchOptions = {
				method: "post",
				body: urlParams
			};
			
			let response = await fetch("/orders/insert", fetchOptions);
			let data = await response.json();
			
			if(data.result == "success") { 
				alert("주문 정보가 등록되었습니다.");
				listOrders(); 
			} else {
				alert("등록에 실패했습니다.");
			}
			insertModal.hide(); 
		}

		async function updateOrders() {
			let urlParams = new URLSearchParams({
				orderId: document.querySelector("#orderidDetail").value,
				custId: document.querySelector("#custidDetail").value,
				bookId: document.querySelector("#bookidDetail").value,
				salePrice: document.querySelector("#salepriceDetail").value,
				orderDate: document.querySelector("#orderdateDetail").value
			});
			
			let fetchOptions = {
				method: "post",
				body: urlParams
			};
			
			let response = await fetch("/orders/update", fetchOptions);
			let data = await response.json();
			
			if(data.result == "success") {
				alert("주문 정보가 수정되었습니다.");
				listOrders();
			} else {
				alert("수정에 실패했습니다.");
			}
			detailModal.hide();
		}

		async function deleteOrders() {
			let orderid = document.querySelector("#orderidDetail").value;
			let response = await fetch("/orders/delete/" + orderid);
			let data = await response.json();
			
			if(data.result == "success") {
				alert("주문 정보가 삭제되었습니다.");
				listOrders();
			} else {
				alert("삭제에 실패했습니다.");
			}
			detailModal.hide();
		}
	</script>
</body>
</html>