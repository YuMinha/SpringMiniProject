package com.mycom.myapp.books.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.mycom.myapp.books.dto.BookDto;
import com.mycom.myapp.books.dto.BookParamDto;
import com.mycom.myapp.books.dto.BookResultDto;
import com.mycom.myapp.books.service.BookService;

@RestController
@RequestMapping("/books")
public class BookController {

	private final BookService bookService;
	public BookController(BookService bookService) {
		this.bookService = bookService;
	}

	@GetMapping("/list")
	public BookResultDto listBook(BookParamDto paramDto) {
		if (paramDto.getLimit() == null) paramDto.setLimit(10);
		if (paramDto.getOffset() == null) paramDto.setOffset(0);
		
		return bookService.listBook(paramDto);
	}

	@GetMapping("/detail/{bookId}")
	public BookResultDto detailBook(@PathVariable int bookId) {
		return bookService.detailBook(bookId);
	}

	@PostMapping("/insert")
	public BookResultDto insertBook(BookDto bookDto) {
		return bookService.insertBook(bookDto);
	}

	@PostMapping("/update")
	public BookResultDto updateBook(BookDto bookDto) {
		return bookService.updateBook(bookDto);
	}

	@GetMapping("/delete/{bookId}")
	public BookResultDto deleteBook(@PathVariable int bookId) {
		return bookService.deleteBook(bookId);
	}
}