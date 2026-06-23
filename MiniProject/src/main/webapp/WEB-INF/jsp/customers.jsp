<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.mycom.myapp.customers.dto.CustomerDto"%>
<%@ page import="com.mycom.myapp.customers.service.CustomerService"%>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils"%>
<%@ page import="org.springframework.web.context.WebApplicationContext"%>

<%
	request.setCharacterEncoding("UTF-8");
	
	WebApplicationContext context =
	    WebApplicationContextUtils.getRequiredWebApplicationContext(application);
	CustomerService service = context.getBean(CustomerService.class);
	
	String action = request.getParameter("action");
	String message = null;
	
	// 등록(가입)
	if ("add".equals(action)) {
	    // 매개변수 없는 기본 생성자 사용
	    CustomerDto dto = new CustomerDto(); 
	    dto.setCustId(Integer.parseInt(request.getParameter("custid")));
	    dto.setName(request.getParameter("name"));
	    dto.setAddress(request.getParameter("address"));
	    dto.setPhone(request.getParameter("phone"));
	    
	    // DTO 정의에 맞게 이메일과 비밀번호 필수 처리 (UI에 없으므로 기본값 설정)
	    dto.setEmail(""); 
	    dto.setPassword("");

	    service.registerCustomer(dto);
	    message = "등록되었습니다.";
	}
	
	// 수정
	if ("update".equals(action)) {
	    // 매개변수 없는 기본 생성자 사용
	    CustomerDto dto = new CustomerDto();
	    dto.setCustId(Integer.parseInt(request.getParameter("custid")));
	    dto.setName(request.getParameter("name"));
	    dto.setAddress(request.getParameter("address"));
	    dto.setPhone(request.getParameter("phone"));
	    
	    // 수정 시에도 기존 필드값 유지 또는 빈 값 채우기
	    dto.setEmail(""); 
	    dto.setPassword("");

	    service.updateCustomer(dto);
	    message = "수정되었습니다.";
	}
	
	// 고객 목록 선언
	List<CustomerDto> customerList;
	
	// 이름 검색 및 전체 목록 조회
	if ("search".equals(action)) {
	    String searchWord = request.getParameter("searchWord");
	    customerList = service.listCustomerLike(searchWord);
	} else {
	    // 전체 목록
	    customerList = service.listCustomer();
	}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>마당서점 - 고객 관리</title>

<style>
	body { font-family: sans-serif; }
	.container { display: flex; gap: 20px; }
	.left-panel { width: 45%; border: 1px solid #ccc; padding: 15px; }
	.right-panel { width: 50%; }
	table { width: 100%; border-collapse: collapse; margin-top: 10px; }
	table, th, td { border: 1px solid #aaa; }
	th, td { padding: 8px; text-align: left; }
	tr:hover { background-color: #f5f5f5; cursor: pointer; }
	.input-group { margin-bottom: 10px; }
	.input-group label { display: inline-block; width: 80px; }
</style>

<script>
<% if(message != null){ %>
	alert("<%=message%>");
<% } %>

function selectCustomer(id, name, address, phone){
    document.getElementById("custid").value = id;
    document.getElementById("name").value = name;
    document.getElementById("address").value = address;
    document.getElementById("phone").value = phone;
}
</script>

</head>
<body>

	<h2>마당서점 - 고객 관리</h2>
	
	<div class="container">
		
		<div class="left-panel">
			<fieldset>
				<legend>고객 정보 입력</legend>
				<form action="customers.jsp" method="post">
					<input type="hidden" id="action" name="action" value="add">
					
					<div class="input-group">
						<label for="custid">고객번호:</label>
						<input type="text" id="custid" name="custid">
					</div>
					<div class="input-group">
						<label for="name">이 름:</label>
						<input type="text" id="name" name="name">
					</div>
					<div class="input-group">
						<label for="address">주 소:</label>
						<input type="text" id="address" name="address">
					</div>
					<div class="input-group">
						<label for="phone">연락처:</label>
						<input type="text" id="phone" name="phone">
					</div>
					
					<br>
					<button type="submit" onclick="document.getElementById('action').value='add'"> 가입(등록) </button>
					<button type="submit" onclick="document.getElementById('action').value='update'"> 수정 </button>
				</form>
			</fieldset>
		</div>
		
		<div class="right-panel">
			<form action="customers.jsp" method="get">
				<input type="hidden" name="action" value="search"> 
				고객명: <input type="text" name="searchWord">
				<button type="submit">이름 검색</button>
				<button type="button" onclick="location.href='customers.jsp'">전체 목록</button>
			</form>
			
			<table>
				<thead>
					<tr>
						<th>고객번호</th>
						<th>이름</th>
						<th>주소</th>
						<th>연락처</th>
					</tr>
				</thead>
				<tbody>
				<%
				if (customerList != null) {
					for(CustomerDto dto : customerList){
				%>
					<tr onclick="selectCustomer(
						'<%=dto.getCustId()%>',
						'<%=dto.getName()%>',
						'<%=dto.getAddress()%>',
						'<%=dto.getPhone() != null ? dto.getPhone() : ""%>')">
						<td><%=dto.getCustId()%></td>
						<td><%=dto.getName()%></td>
						<td><%=dto.getAddress()%></td>
						<td><%=dto.getPhone() != null ? dto.getPhone() : ""%></td>
					</tr>
				<%
					}
				}
				%>
				</tbody>
			</table>
		</div>
		
	</div>

</body>
</html>