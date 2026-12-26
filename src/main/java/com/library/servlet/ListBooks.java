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

@WebServlet("/listbooks")
public class ListBooks extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String category = req.getParameter("category");
		BookDao bd = new BookDaoImp();
		
		List<Book> list = bd.getByCategory(category);
		if(list!=null) {
			RequestDispatcher rd = req.getRequestDispatcher("listbooks.jsp");
			req.setAttribute("list", list);
			rd.forward(req, resp);
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("explore.jsp");
			req.setAttribute("fail", "Books not found");
			rd.forward(req, resp);
		}
	}
}
