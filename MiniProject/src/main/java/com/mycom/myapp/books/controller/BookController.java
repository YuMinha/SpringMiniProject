package com.mycom.myapp.books.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.mycom.myapp.books.dto.BookDto;
import com.mycom.myapp.books.service.BookService;

@Controller
@ResponseBody
@RequestMapping("/books")
public class BookController {
	
	private final BookService bookService;
	public BookController(BookService bookService) {
		this.bookService=  bookService;
	}
	
	// 목록, 상세, 등록, 수정, 삭제는 json 데이터 응답
	// json 으로 변환할 자료구조 (model) 를 그대로 return 하는 메소드를 만들고 
	// 그 메소드 위에 @ResponseBody 를 붙여준다 -> Spring Framework 이 자동으로 json 응답을 만들어서 Client 에 전달
	
	// 목록
	@GetMapping("/list")
	@ResponseBody
	public List<BookDto> listBook() {
		List<BookDto> bookList = bookService.listBook();
		return bookList;
	}
	
	// 상세
	// @PathVariable
	@GetMapping("/detail/{bookId}")
	@ResponseBody
	public BookDto detailBook(@PathVariable Integer bookId) {//primitive 타입 썼을 떄 null 처리때문 (상관없)
		BookDto bookDto = bookService.detailBook(bookId);
		return bookDto;
	}
	
	// 등록
	@PostMapping("/insert")
	@ResponseBody
	public Map<String, String> insertBook(BookDto bookDto){
		int ret = bookService.insertBook(bookDto);
		Map<String, String> map = new HashMap<>();
		if(ret==1) {
			map.put("result", "success");
		}else {
			map.put("result", "fail");
		}
		
		return map;
	}
	
	// 수정
	@PostMapping("/update")
	@ResponseBody
	public Map<String, String> updateBook(BookDto bookDto){
		int ret = bookService.updateBook(bookDto);
		Map<String, String> map = new HashMap<>();
		if(ret==1) {
			map.put("result", "success");
		}else {
			map.put("result", "fail");
		}
		
		return map;
	}
	
	// 삭제
	@GetMapping("/delete/{bookId}")
	@ResponseBody
	public Map<String, String> deleteBook(@PathVariable Integer bookId){
		int ret = bookService.deleteBook(bookId);
		Map<String, String> map = new HashMap<>();
		if(ret==1) {
			map.put("result", "success");
		}else {
			map.put("result", "fail");
		}
		
		return map;
	}
}
