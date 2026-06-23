package com.mycom.myapp.books.service;

import java.util.List;
import java.util.Map;

import com.mycom.myapp.books.dto.BookDto;

public interface BookService {
	List<BookDto> listBook();
	List<BookDto> listBookLike(String searchWord);
	List<BookDto> listBookWhereIf(Map<String, String> map);
	
	BookDto detailBook(int bookId);
	int insertBook(BookDto bookDto);
	int updateBook(BookDto bookDto);
	int deleteBook(int bookId);
}
