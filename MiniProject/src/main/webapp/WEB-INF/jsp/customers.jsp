<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>

<title>고객관리</title>
</head>
<body>
	<%@ include file="navbar.jsp" %>
	
	<div class="container mt-4">

		<h4 class="text-center">고객 관리</h4>
		
		<div class="d-flex justify-content-end mb-3">
			<%-- 관리자용 --%>
		    <button type="button" class="btn btn-primary" id="btnInsertPage">고객 등록</button>
		</div>
		
		<div class="input-group">
		  <input type="text" class="form-control" placeholder="고객명, 주소 또는 고객번호를 입력하세요." id="inputSearchWord">
		  <button class="btn btn-success" type="button" id="btnSearchWord">검색</button>
		</div>
		
		<table class="table table-hover text-center">
		  <thead>
		    <tr>
		      <th>고객번호</th>
		      <th>이름</th>
		      <th>주소</th>
		      <th>연락처</th>
		    </tr>
		  </thead>
		  <tbody id="customerTbody">

		  </tbody>
		</table>
		
		<div id="paginationWrapper"></div>
		
	</div>	
	
	<div class="modal fade" id="insertCustomerModal" tabindex="-1" aria-labelledby="insertCustomerModal" aria-hidden="true">
	  <div class="modal-dialog">
	    <div class="modal-content">
	      <div class="modal-header">
	        <h1 class="modal-title fs-5">고객 가입</h1>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <div class="modal-body">

			<div class="mb-3">
			  <label for="custIdInsert" class="form-label">고객번호</label>
			  <input type="text" class="form-control" id="custIdInsert">
			</div>
			<div class="mb-3">
			  <label for="nameInsert" class="form-label">이름</label>
			  <input type="text" class="form-control" id="nameInsert">
			</div>
			<div class="mb-3">
			  <label for="addressInsert" class="form-label">주소</label>
			  <input type="text" class="form-control" id="addressInsert">
			</div>
			<div class="mb-3">
			  <label for="phoneInsert" class="form-label">연락처</label>
			  <input type="text" class="form-control" id="phoneInsert">
			</div>

	      </div>
	      <div class="modal-footer">
	        <button id="btnCustomerInsert" type="button" class="btn btn-primary">등록</button>
	      </div>
	    </div>
	  </div>
	</div>

	<div class="modal fade" id="detailCustomerModal" tabindex="-1" aria-labelledby="detailCustomerModal" aria-hidden="true">
	  <div class="modal-dialog">
	    <div class="modal-content">
	      <div class="modal-header">
	        <h1 class="modal-title fs-5">고객 상세</h1>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <div class="modal-body">

	        <div class="mb-3">
			  <label for="custIdDetail" class="form-label">고객번호</label>
			  <input type="text" class="form-control" id="custIdDetail" readonly>
			</div>
			<div class="mb-3">
			  <label for="nameDetail" class="form-label">이름</label>
			  <input type="text" class="form-control" id="nameDetail">
			</div>
			<div class="mb-3">
			  <label for="addressDetail" class="form-label">주소</label>
			  <input type="text" class="form-control" id="addressDetail">
			</div>
			<div class="mb-3">
			  <label for="phoneDetail" class="form-label">연락처</label>
			  <input type="text" class="form-control" id="phoneDetail">
			</div>

	      </div>
	      <div class="modal-footer">
	        <button id="btnCustomerUpdate" type="button" class="btn btn-success">수정</button>
	        <button id="btnCustomerDelete" type="button" class="btn btn-danger">삭제</button>
	      </div>
	    </div>
	  </div>
	</div>

	<script src="/assets/js/util.js"></script>
	<script>
		const insertModal = new bootstrap.Modal(document.querySelector("#insertCustomerModal"));
		const detailModal = new bootstrap.Modal(document.querySelector("#detailCustomerModal"));
	
		let LIST_ROW_COUNT = 10; 
		let OFFSET = 0;				
		let SEARCH_WORD = '';		

		let PAGE_LINK_COUNT = 10;	
		let CURRENT_PAGE_INDEX = 1;	
		let TOTAL_LIST_COUNT = 0;	

		window.onload = function() {
			customerList();
			
			document.querySelector("#btnSearchWord").onclick = function(){
				SEARCH_WORD = document.querySelector("#inputSearchWord").value;
				OFFSET = 0;
				CURRENT_PAGE_INDEX = 1;
				customerList();
			}
			
			document.querySelector("#btnInsertPage").onclick = function() {
				document.querySelector("#custIdInsert").value = "";
				document.querySelector("#nameInsert").value = "";
				document.querySelector("#addressInsert").value = "";
				document.querySelector("#phoneInsert").value = "";
				
				insertModal.show();
			};
			
			document.querySelector("#btnCustomerInsert").onclick = function(){
				if( document.querySelector("#custIdInsert").value == '' || document.querySelector("#nameInsert").value == '' || document.querySelector("#addressInsert").value == '' || document.querySelector("#phoneInsert").value == '' ){
					alert("모든 항목을 입력하세요.");
					return;
				}
				customerInsert();
			};
			
			document.querySelector("#btnCustomerUpdate").onclick = function(){
				if( document.querySelector("#nameDetail").value == '' || document.querySelector("#addressDetail").value == '' || document.querySelector("#phoneDetail").value == '' ){
					alert("모든 항목을 입력하세요.");
					return;
				}
				customerUpdate();
			};

			document.querySelector("#btnCustomerDelete").onclick = function(){
				if( confirm("이 고객 정보를 삭제할까요?") ){
					customerDelete();
				}
			};
		};
		
		async function customerList() {
			let url = "/customers/list"; 
			let urlParams = "?limit=" + LIST_ROW_COUNT + "&offset=" + OFFSET + "&searchWord=" + SEARCH_WORD;
			let response = await fetch(url + urlParams);
			let data = await response.json(); 
			
			if( data.result == "success" ) {
				makeListHtml(data.list);
				TOTAL_LIST_COUNT = data.count;
				addPagination();
			} else if( data.result == "fail" ) {
				alert("고객 목록 조회 중 오류가 발생했습니다.");
			}
		}

		function makeListHtml(list) {
			let html = "";
			list.forEach(customer => {
				html += `
					<tr style="cursor:pointer;" data-custId="\${customer.custId}">
						<td>\${customer.custId}</td>
						<td>\${customer.name}</td>
						<td>\${customer.address}</td>
						<td>\${customer.phone ? customer.phone : ''}</td>
					 </tr>
				`;
			});
			document.querySelector("#customerTbody").innerHTML = html;
			
			document.querySelectorAll("#customerTbody tr").forEach( el => {
				el.onclick = function(){
					let custId = this.getAttribute("data-custId");
					customerDetail(custId);
				}
			});
		}

		function addPagination(){
			makePaginationHtml(LIST_ROW_COUNT, PAGE_LINK_COUNT, CURRENT_PAGE_INDEX, TOTAL_LIST_COUNT, "paginationWrapper" );
		}

		function movePage(pageIndex){
			CURRENT_PAGE_INDEX = pageIndex;
			OFFSET = (pageIndex - 1) * LIST_ROW_COUNT;
			customerList();
		}
		
		async function customerInsert() {
			let urlParams = new URLSearchParams({
				custId: document.querySelector("#custIdInsert").value,
				name: document.querySelector("#nameInsert").value,
				address: document.querySelector("#addressInsert").value,
				phone: document.querySelector("#phoneInsert").value,
				email: "",
				password: ""
			});
			
			let fetchOptions = {
				method: "post",
				body: urlParams
			};
			
			let response = await fetch("/customers/insert", fetchOptions);
			let data = await response.json();
			
			if(data.result == "success") { 
				alert("고객 정보가 등록되었습니다.");
				customerList(); 
			} else {
				alert("등록에 실패했습니다.");
			}
			insertModal.hide(); 
		}
		
		async function customerDetail(custId) {
			let response = await fetch("/customers/detail/" + custId);
			let data = await response.json();
			
			if(data.result == "success") {
				let customer = data.dto;
				document.querySelector("#custIdDetail").value = customer.custId;
				document.querySelector("#nameDetail").value = customer.name;
				document.querySelector("#addressDetail").value = customer.address;
				document.querySelector("#phoneDetail").value = customer.phone ? customer.phone : '';
				detailModal.show(); 
			} else {
				alert("고객 상세 조회 중 오류가 발생했습니다.");
			}
		}

		async function customerUpdate() {
			let urlParams = new URLSearchParams({
				custId: document.querySelector("#custIdDetail").value,
				name: document.querySelector("#nameDetail").value,
				address: document.querySelector("#addressDetail").value,
				phone: document.querySelector("#phoneDetail").value,
				email: "",
				password: ""
			});
			
			let fetchOptions = {
				method: "post",
				body: urlParams
			};
			
			let response = await fetch("/customers/update", fetchOptions);
			let data = await response.json();
			
			if(data.result == "success") {
				alert("고객 정보가 수정되었습니다.");
				customerList();
			} else {
				alert("수정에 실패했습니다.");
			}
			detailModal.hide();
		}

		async function customerDelete() {
			let custId = document.querySelector("#custIdDetail").value;
			let response = await fetch("/customers/delete/" + custId);
			let data = await response.json();
			
			if(data.result == "success") {
				alert("고객 정보가 삭제되었습니다.");
				customerList();
			} else {
				alert("삭제에 실패했습니다.");
			}
			detailModal.hide();
		}
	</script>
</body>
</html>