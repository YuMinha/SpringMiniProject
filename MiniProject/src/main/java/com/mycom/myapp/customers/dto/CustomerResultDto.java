package com.mycom.myapp.customers.dto;

import java.util.List;

public class CustomerResultDto {
	private String result;
	private List<CustomerDto> list;
	private CustomerDto dto;
	private int count;

	public String getResult() {
		return result;
	}
	public void setResult(String result) {
		this.result = result;
	}
	public List<CustomerDto> getList() {
		return list;
	}
	public void setList(List<CustomerDto> list) {
		this.list = list;
	}
	public CustomerDto getDto() {
		return dto;
	}
	public void setDto(CustomerDto dto) {
		this.dto = dto;
	}
	public int getCount() {
		return count;
	}
	public void setCount(int count) {
		this.count = count;
	}
}