package com.mycom.myapp.books.dto;

import java.util.List;

public class BookResultDto {
	private String result; 
	private List<BookDto> list; 
	private BookDto dto; 
	private int count; 
	
	public String getResult() {
		return result;
	}
	public void setResult(String result) {
		this.result = result;
	}
	public List<BookDto> getList() {
		return list;
	}
	public void setList(List<BookDto> list) {
		this.list = list;
	}
	public BookDto getDto() {
		return dto;
	}
	public void setDto(BookDto dto) {
		this.dto = dto;
	}
	public int getCount() {
		return count;
	}
	public void setCount(int count) {
		this.count = count;
	}
}