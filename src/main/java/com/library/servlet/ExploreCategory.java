package com.library.servlet;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import com.library.dao.BookDao;
import com.library.dao.BookDaoImp;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/explore")
public class ExploreCategory extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		BookDao bd = new BookDaoImp();
		HttpSession mapSession = req.getSession(true);
		Map<String, Integer> map = bd.getCategories();
		if(map!=null) {
			RequestDispatcher rd = req.getRequestDispatcher("explore.jsp");
			mapSession.setAttribute("map", map);
			rd.forward(req, resp);
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("explore.jsp");
			req.setAttribute("fail", "Categories not found");
			rd.forward(req, resp);
		}
	}
}
