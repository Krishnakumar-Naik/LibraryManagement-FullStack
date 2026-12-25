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
import jakarta.servlet.http.HttpSession;

@WebServlet("/updatebook")
public class UpdateBook extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		BookDao bd=new BookDaoImp();
		HttpSession BookSession=req.getSession(false);
		if(BookSession!=null) {
			Book b=(Book)BookSession.getAttribute("Book"); 
			b.setTitle(req.getParameter("title"));
			b.setAuthor(req.getParameter("Author"));
			b.setCategory(req.getParameter("Cat"));
			b.setIsbn(req.getParameter("Isbn"));
			b.setTotalCopies(Integer.parseInt(req.getParameter("Tcop")));
			b.setAvailableCopies(Integer.parseInt(req.getParameter("Acop")));
			
			if(bd.updateBook(b)) {
				BookSession.removeAttribute("Book");
				resp.sendRedirect("bookmanage");
				
			}else {
				RequestDispatcher rd = req.getRequestDispatcher("bookmanage");
				req.setAttribute("fail", "Failed to Update");
				rd.forward(req, resp);
			}
		}else {
			resp.sendRedirect("bookmanage");
		}
	}
}
