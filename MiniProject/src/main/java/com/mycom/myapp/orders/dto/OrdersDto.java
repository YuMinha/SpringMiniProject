package com.mycom.myapp.orders.dto;

// DTO : Data Transfer Object  <= Model 의 기본 객체 ( 특정 엔티티와 매핑 )
// customer 테이블 매핑
public class OrdersDto {
	private int orderid;
	private int custid;
	private int bookid;
	private int saleprice;
	private String orderdate;
	private String custName;
	private String bookName;

	public OrdersDto() {
	}

	public OrdersDto(int orderid, int custid, int bookid, int saleprice, String orderdate, String custName,
			String bookName) {
		super();
		this.orderid = orderid;
		this.custid = custid;
		this.bookid = bookid;
		this.saleprice = saleprice;
		this.orderdate = orderdate;
		this.custName = custName;
		this.bookName = bookName;
	}

	public int getOrderid() {
		return orderid;
	}

	public void setOrderid(int orderid) {
		this.orderid = orderid;
	}

	public int getCustid() {
		return custid;
	}

	public void setCustid(int custid) {
		this.custid = custid;
	}

	public int getBookid() {
		return bookid;
	}

	public void setBookid(int bookid) {
		this.bookid = bookid;
	}

	public int getSaleprice() {
		return saleprice;
	}

	public void setSaleprice(int saleprice) {
		this.saleprice = saleprice;
	}

	public String getOrderdate() {
		return orderdate;
	}

	public void setOrderdate(String orderdate) {
		this.orderdate = orderdate;
	}

	public String getCustName() {
		return custName;
	}

	public void setCustName(String custName) {
		this.custName = custName;
	}

	public String getBookName() {
		return bookName;
	}

	public void setBookName(String bookName) {
		this.bookName = bookName;
	}

	@Override
	public String toString() {
		return "OrdersDto [orderid=" + orderid + ", custid=" + custid + ", bookid=" + bookid + ", saleprice="
				+ saleprice + ", orderdate=" + orderdate + ", custName=" + custName + ", bookName=" + bookName + "]";
	}


}
