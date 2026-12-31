package com.library.servlet;

import java.io.IOException;

import com.library.dao.BookDao;
import com.library.dao.BookDaoImp;
import com.library.dto.Book;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addbook")
public class AddBook extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Book b = new Book();
		BookDao bd = new BookDaoImp();
		
		
		b.setTitle(req.getParameter("name"));
		b.setAuthor(req.getParameter("author"));
		b.setCategory(req.getParameter("category"));
		b.setIsbn(req.getParameter("isbn"));
		b.setTotalCopies(Integer.parseInt(req.getParameter("totalcopies")));
		b.setAvailableCopies(Integer.parseInt(req.getParameter("availablecopies")));
		
		if(bd.insertBook(b)) {
			resp.sendRedirect("bookmanage");
			req.setAttribute("success", "Book Added Successfully ...");
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("bookmanage.jsp");
			req.setAttribute("fail", "Failed to add the book ...");
		}
	}
}
