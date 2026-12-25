package com.library.dao;

import java.util.List;
import java.util.Map;

import com.library.dto.Book;

public interface BookDao {
	boolean insertBook(Book b);
	boolean updateBook(Book b);
	boolean deleteBook(String isbn);
	Book getBook(int bookId);
	Book getBookByISBN(String isbn);
	List<Book> getBook();
	List<Book> getBook(String title);
	boolean deleteCopies(int id);
	boolean addCopies(int id);
	List<Book> getByCategory(String cat);
	
	//dashboard abstract methods:-
	
	int getTotalBookCount();
	int getTotalAvailableCopies();
	int getTotalCopies();
	
	Map<String,Integer> getCategories();
}
