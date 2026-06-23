<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.mycom.myapp.books.dto.BookDto"%>
<%@ page import="com.mycom.myapp.books.service.BookService"%>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils"%>
<%@ page import="org.springframework.web.context.WebApplicationContext"%>

<%
	request.setCharacterEncoding("UTF-8");
	
	WebApplicationContext context =
	    WebApplicationContextUtils.getRequiredWebApplicationContext(application);
	BookService service = context.getBean(BookService.class);
	
	String action = request.getParameter("action");
	String message = null;
	
	// 등록
	if ("add".equals(action)) {
	    BookDto dto = new BookDto(
	        Integer.parseInt(request.getParameter("bookid")),
	        request.getParameter("bookname"),
	        request.getParameter("publisher"),
	        Integer.parseInt(request.getParameter("price"))
	    );
	
	    service.insertBook(dto);
	    message = "등록되었습니다.";
	}
	
	// 수정
	if ("update".equals(action)) {
	    BookDto dto = new BookDto(
	        Integer.parseInt(request.getParameter("bookid")),
	        request.getParameter("bookname"),
	        request.getParameter("publisher"),
	        Integer.parseInt(request.getParameter("price"))
	    );
	
	    service.updateBook(dto);
	    message = "수정되었습니다.";
	}
	
	
	
	// 전체목록
	List<BookDto> bookList = service.listBook();
	
	// 제목 검색
	if ("search".equals(action)) {
	    String searchWord = request.getParameter("searchWord");
	    bookList = service.listBookLike(searchWord);
	} else {
	    // 전체 목록
	    bookList = service.listBook();
	}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>도서관리</title>

<script>

<% if(message != null){ %>
	alert("<%=message%>");
<% } %>

function selectBook(id,name,publisher,price){

    document.getElementById("bookid").value=id;
    document.getElementById("bookname").value=name;
    document.getElementById("publisher").value=publisher;
    document.getElementById("price").value=price;
}

</script>

</head>
<body>
	
	<h2>도서 관리</h2>
	<form action="books.jsp" method="post">
		<input type="hidden" id="action" name="action" value="add"> 도서번호
		<input type="text" id="bookid" name="bookid"><br> 도서명
		<input type="text" id="bookname" name="bookname"><br> 출판사
		<input type="text" id="publisher" name="publisher"><br> 가격
		<input type="text" id="price" name="price"><br><br>
		<button type="submit" onclick="document.getElementById('action').value='add'"> 등록 </button>
		<button type="submit" onclick="document.getElementById('action').value='update'"> 수정 </button>
	</form>
	
	<br>
	<hr>
	
	<form action="books.jsp" method="get">
	    <input type="hidden" name="action" value="search"> 도서명 :
	    <input type="text" name="searchWord">
	    <button type="submit">제목 검색</button>
	    <button type="button" onclick="location.href='books.jsp'"> 전체목록</button>
	</form>
	<br>
	
	<table>
	
	<tr>
	<th>번호</th>
	<th>도서명</th>
	<th>출판사</th>
	<th>가격</th>
	</tr>
	
	<%
	for(BookDto dto : bookList){
	%>
	
	<tr onclick="selectBook(
		'<%=dto.getBookId()%>',
		'<%=dto.getBookName()%>',
		'<%=dto.getPublisher()%>',
		'<%=dto.getPrice()%>')">
	<td><%=dto.getBookId()%></td>
	<td><%=dto.getBookName()%></td>
	<td><%=dto.getPublisher()%></td>
	<td><%=dto.getPrice()%></td>
	
	</tr>
	
	<%
	}
	%>
	
	</table>

</body>
</html>