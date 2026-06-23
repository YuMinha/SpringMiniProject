<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>

<title>도서관리</title>
</head>
<body>
	<%@ include file="navbar.jsp" %>
	
	<div class="container mt-4">

		<h4 class="text-center">도서 관리</h4>
		
		<div class="d-flex justify-content-end mb-3">
			<%-- 관리자용 --%>
			<button type="button" class="btn btn-primary" id="btnInsertPage">도서 등록</button>
		</div>
			
		<div class="input-group">
		  <input type="text" class="form-control" placeholder="번호, 도서명, 출판사" id="inputSearchWord">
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

	        <div class="mb-3">
			  <label for="bookIdDetail" class="form-label">도서번호</label>
			  <input type="text" class="form-control" id="bookIdDetail" readonly>
			</div>
			<div class="mb-3">
			  <label for="bookNameDetail" class="form-label">도서명</label>
			  <input type="text" class="form-control" id="bookNameDetail">
			</div>
			<div class="mb-3">
			  <label for="publisherDetail" class="form-label">출판사</label>
			  <input type="text" class="form-control" id="publisherDetail">
			</div>
			<div class="mb-3">
			  <label for="priceDetail" class="form-label">가격</label>
			  <input type="text" class="form-control" id="priceDetail">
			</div>

	      </div>
	      <div class="modal-footer">
	        <button id="btnBookUpdate" type="button" class="btn btn-success">수정</button>
	        <button id="btnBookDelete" type="button" class="btn btn-danger">삭제</button>
	      </div>
	    </div>
	  </div>
	</div>

	<script src="/assets/js/util.js"></script>
	<script>
		const insertModal = new bootstrap.Modal(document.querySelector("#insertBookModal"));
		const detailModal = new bootstrap.Modal(document.querySelector("#detailBookModal"));
	
		let LIST_ROW_COUNT = 10; 
		let OFFSET = 0;				
		let SEARCH_WORD = '';		

		let PAGE_LINK_COUNT = 10;	
		let CURRENT_PAGE_INDEX = 1;	
		let TOTAL_LIST_COUNT = 0;	

		window.onload = function() {
			bookList();
			
			document.querySelector("#btnSearchWord").onclick = function(){
				SEARCH_WORD = document.querySelector("#inputSearchWord").value;
				OFFSET = 0;
				CURRENT_PAGE_INDEX = 1;
				bookList();
			}
			
			document.querySelector("#btnInsertPage").onclick = function() {
				document.querySelector("#bookIdInsert").value = "";
				document.querySelector("#bookNameInsert").value = "";
				document.querySelector("#publisherInsert").value = "";
				document.querySelector("#priceInsert").value = "";
				
				insertModal.show();
			};
			
			document.querySelector("#btnBookInsert").onclick = function(){
				if( document.querySelector("#bookIdInsert").value == '' || document.querySelector("#bookNameInsert").value == '' || document.querySelector("#publisherInsert").value == '' || document.querySelector("#priceInsert").value == '' ){
					alert("모든 항목을 입력하세요.");
					return;
				}
				bookInsert();
			};
			
			document.querySelector("#btnBookUpdate").onclick = function(){
				if( document.querySelector("#bookNameDetail").value == '' || document.querySelector("#publisherDetail").value == '' || document.querySelector("#priceDetail").value == '' ){
					alert("모든 항목을 입력하세요.");
					return;
				}
				bookUpdate();
			};

			document.querySelector("#btnBookDelete").onclick = function(){
				if( confirm("이 도서 정보를 삭제할까요?") ){
					bookDelete();
				}
			};
		};
		
		async function bookList() {
			let url = "/books/list"; 
			let urlParams = "?limit=" + LIST_ROW_COUNT + "&offset=" + OFFSET + "&searchWord=" + SEARCH_WORD;
			let response = await fetch(url + urlParams);
			let data = await response.json(); 
			
			if( data.result == "success" ){
				makeListHtml(data.list);
				TOTAL_LIST_COUNT = data.count;
				addPagination();
			} else if( data.result == "fail" ){
				alert("도서 목록 조회 중 오류가 발생했습니다.");
			}
		}

		function makeListHtml(list) {
			let html = "";
			list.forEach(book => {
				html += `
					<tr style="cursor:pointer;" data-bookId="\${book.bookId}">
						<td>\${book.bookId}</td>
						<td>\${book.bookName}</td>
						<td>\${book.publisher}</td>
						<td>\${book.price}</td>
					 </tr>
				`;
			});
			document.querySelector("#bookTbody").innerHTML = html;
			
			document.querySelectorAll("#bookTbody tr").forEach( el => {
				el.onclick = function(){
					let bookId = this.getAttribute("data-bookId");
					bookDetail(bookId);
				}
			});
		}

		function addPagination(){
			makePaginationHtml(LIST_ROW_COUNT, PAGE_LINK_COUNT, CURRENT_PAGE_INDEX, TOTAL_LIST_COUNT, "paginationWrapper" );
		}

		function movePage(pageIndex){
			CURRENT_PAGE_INDEX = pageIndex;
			OFFSET = (pageIndex - 1) * LIST_ROW_COUNT;
			bookList();
		}
		
		async function bookInsert() {
			let urlParams = new URLSearchParams({
				bookId: document.querySelector("#bookIdInsert").value,
				bookName: document.querySelector("#bookNameInsert").value,
				publisher: document.querySelector("#publisherInsert").value,
				price: document.querySelector("#priceInsert").value
			});
			
			let fetchOptions = {
				method: "post",
				body: urlParams
			};
			
			let response = await fetch("/books/insert", fetchOptions);
			let data = await response.json();
			
			if(data.result == "success") { 
				alert("도서가 등록되었습니다.");
				bookList(); 
			} else {
				alert("등록에 실패했습니다.");
			}
			insertModal.hide(); 
		}
		
		async function bookDetail(bookId) {
			let response = await fetch("/books/detail/" + bookId);
			let data = await response.json();
			
			if(data.result == "success") {
				let book = data.dto;
				document.querySelector("#bookIdDetail").value = book.bookId;
				document.querySelector("#bookNameDetail").value = book.bookName;
				document.querySelector("#publisherDetail").value = book.publisher;
				document.querySelector("#priceDetail").value = book.price;
				detailModal.show(); 
			} else {
				alert("도서 상세 조회 중 오류가 발생했습니다.");
			}
		}

		async function bookUpdate() {
			let urlParams = new URLSearchParams({
				bookId: document.querySelector("#bookIdDetail").value,
				bookName: document.querySelector("#bookNameDetail").value,
				publisher: document.querySelector("#publisherDetail").value,
				price: document.querySelector("#priceDetail").value
			});
			
			let fetchOptions = {
				method: "post",
				body: urlParams
			};
			
			let response = await fetch("/books/update", fetchOptions);
			let data = await response.json();
			
			if(data.result == "success") {
				alert("도서 정보가 수정되었습니다.");
				bookList();
			} else {
				alert("수정에 실패했습니다.");
			}
			detailModal.hide();
		}

		async function bookDelete() {
			let bookId = document.querySelector("#bookIdDetail").value;
			let response = await fetch("/books/delete/" + bookId);
			let data = await response.json();
			
			if(data.result == "success") {
				alert("도서 정보가 삭제되었습니다.");
				bookList();
			} else {
				alert("삭제에 실패했습니다.");
			}
			detailModal.hide();
		}
	</script>
</body>
</html>