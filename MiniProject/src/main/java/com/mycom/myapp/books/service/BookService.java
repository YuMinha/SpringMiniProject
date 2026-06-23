package com.mycom.myapp.books.service;

import com.mycom.myapp.books.dto.BookDto;
import com.mycom.myapp.books.dto.BookParamDto;
import com.mycom.myapp.books.dto.BookResultDto;

public interface BookService {
	BookResultDto listBook(BookParamDto paramDto);
	BookResultDto detailBook(int bookId);
	BookResultDto insertBook(BookDto bookDto);
	BookResultDto updateBook(BookDto bookDto);
	BookResultDto deleteBook(int bookId);
}