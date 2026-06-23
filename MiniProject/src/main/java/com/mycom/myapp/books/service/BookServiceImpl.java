package com.mycom.myapp.books.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mycom.myapp.books.dao.BookDao;
import com.mycom.myapp.books.dto.BookDto;

// 단순 CRUD 로서 Service Layer 의 별도 Business Logic 이 없다.
@Service
public class BookServiceImpl implements BookService{
	
	@Autowired
	BookDao bookDao;
	
	@Override
	public List<BookDto> listBook() {
		return bookDao.listBook();
	}

	@Override
	public BookDto detailBook(int bookId) {
		return bookDao.detailBook(bookId);
	}

	@Override
	public int insertBook(BookDto bookDto) {
		return bookDao.insertBook(bookDto);
	}

	@Override
	public int updateBook(BookDto bookDto) {
		return bookDao.updateBook(bookDto);
	}

	@Override
	public int deleteBook(int bookId) {
		return bookDao.deleteBook(bookId);
	}

	@Override
	public List<BookDto> listBookLike(String searchWord) {
		return bookDao.listBookLike(searchWord);
	}

	@Override
	public List<BookDto> listBookWhereIf(Map<String, String> map) {
		return bookDao.listBookWhereIf(map);
	}

}
