package com.mycom.myapp.books.service;

import java.util.List;
import org.springframework.stereotype.Service;
import com.mycom.myapp.books.dao.BookDao;
import com.mycom.myapp.books.dto.BookDto;
import com.mycom.myapp.books.dto.BookParamDto;
import com.mycom.myapp.books.dto.BookResultDto;

@Service
public class BookServiceImpl implements BookService {

	private final BookDao bookDao;
	public BookServiceImpl(BookDao bookDao) {
		this.bookDao = bookDao;
	}

	@Override
	public BookResultDto listBook(BookParamDto paramDto) {
		BookResultDto bookResultDto = new BookResultDto();
		try {
			List<BookDto> list = bookDao.listBook(paramDto);
			int count = bookDao.listBookTotalCount(paramDto);

			bookResultDto.setList(list);
			bookResultDto.setCount(count);
			bookResultDto.setResult("success");
		} catch (Exception e) {
			e.printStackTrace();
			bookResultDto.setResult("fail");
		}
		return bookResultDto;
	}

	@Override
	public BookResultDto detailBook(int bookId) {
		BookResultDto bookResultDto = new BookResultDto();
		try {
			BookDto bookDto = bookDao.detailBook(bookId);
			bookResultDto.setDto(bookDto);
			bookResultDto.setResult("success");
		} catch (Exception e) {
			e.printStackTrace();
			bookResultDto.setResult("fail");
		}
		return bookResultDto;
	}

	@Override
	public BookResultDto insertBook(BookDto bookDto) {
		BookResultDto bookResultDto = new BookResultDto();
		try {
			int ret = bookDao.insertBook(bookDto);
			if (ret == 1) bookResultDto.setResult("success");
			else bookResultDto.setResult("fail");
		} catch (Exception e) {
			e.printStackTrace();
			bookResultDto.setResult("fail");
		}
		return bookResultDto;
	}

	@Override
	public BookResultDto updateBook(BookDto bookDto) {
		BookResultDto bookResultDto = new BookResultDto();
		try {
			int ret = bookDao.updateBook(bookDto);
			if (ret == 1) bookResultDto.setResult("success");
			else bookResultDto.setResult("fail");
		} catch (Exception e) {
			e.printStackTrace();
			bookResultDto.setResult("fail");
		}
		return bookResultDto;
	}

	@Override
	public BookResultDto deleteBook(int bookId) {
		BookResultDto bookResultDto = new BookResultDto();
		try {
			int ret = bookDao.deleteBook(bookId);
			if (ret == 1) bookResultDto.setResult("success");
			else bookResultDto.setResult("fail");
		} catch (Exception e) {
			e.printStackTrace();
			bookResultDto.setResult("fail");
		}
		return bookResultDto;
	}
}