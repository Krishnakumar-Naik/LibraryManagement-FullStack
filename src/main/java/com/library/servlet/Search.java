package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.BookDao;
import com.library.dao.BookDaoImp;
import com.library.dto.Book;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/search")
public class Search extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name = req.getParameter("name");
		BookDao bd = new BookDaoImp();
		List<Book> list = bd.getBook(name);
		if(list!=null) {
			RequestDispatcher rd = req.getRequestDispatcher("bookmanage.jsp");
			req.setAttribute("list", list);
			rd.forward(req, resp);
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("bookmanage.jsp");
			req.setAttribute("fail", "Book not found");
			rd.forward(req, resp);
		}
	}
}
