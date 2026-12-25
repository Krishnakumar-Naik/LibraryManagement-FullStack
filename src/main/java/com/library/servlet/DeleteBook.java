package com.library.servlet;

import java.io.IOException;

import com.library.dao.BookDao;
import com.library.dao.BookDaoImp;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/delete")
public class DeleteBook extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String isbn=req.getParameter("isbn");
		BookDao bd=new BookDaoImp();
		boolean res = bd.deleteBook(isbn);
		if(res) {
			resp.sendRedirect("bookmanage");
		}else {
			RequestDispatcher rd=req.getRequestDispatcher("bookmanage");
			req.setAttribute("fail", "Unable to delete book is issued");
			rd.forward(req, resp);
		}
	}
}
