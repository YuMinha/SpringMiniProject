package com.mycom.myapp.orders.dto;

import java.util.List;

public class OrdersResultDto {
	private String result;
	private List<OrdersDto> list;
	private OrdersDto dto;
	private int orderid;
	private int count;
	public String getResult() {
		return result;
	}
	public void setResult(String result) {
		this.result = result;
	}
	public List<OrdersDto> getList() {
		return list;
	}
	public void setList(List<OrdersDto> list) {
		this.list = list;
	}
	public OrdersDto getDto() {
		return dto;
	}
	public void setDto(OrdersDto dto) {
		this.dto = dto;
	}
	public int getOrderid() {
		return orderid;
	}
	public void setOrderid(int orderid) {
		this.orderid = orderid;
	}
	public int getCount() {
		return count;
	}
	public void setCount(int count) {
		this.count = count;
	}


}