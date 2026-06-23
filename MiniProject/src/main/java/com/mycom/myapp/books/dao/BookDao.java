package com.mycom.myapp.books.dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import com.mycom.myapp.books.dto.BookDto;


@Mapper
public interface BookDao {
	List<BookDto> listBook();
	List<BookDto> listBookLike(String searchWord);
	List<BookDto> listBookWhereIf(Map<String, String> map);
	BookDto detailBook(int bookId);
	int insertBook(BookDto bookDto);
	int updateBook(BookDto bookDto);
	int deleteBook(int bookId);
}
