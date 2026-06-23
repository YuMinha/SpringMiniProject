package com.mycom.myapp.books.dao;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import com.mycom.myapp.books.dto.BookDto;
import com.mycom.myapp.books.dto.BookParamDto;

@Mapper
public interface BookDao {
	List<BookDto> listBook(BookParamDto paramDto);
	int listBookTotalCount(BookParamDto paramDto);
	BookDto detailBook(int bookId);
	int insertBook(BookDto bookDto);
	int updateBook(BookDto bookDto);
	int deleteBook(int bookId);
}