package com.library.servlet;

import java.io.IOException;

import com.library.dao.IssueDao;
import com.library.dao.IssueDaoImp;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/return")
public class Return extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		IssueDao id = new IssueDaoImp();
		int rid = Integer.parseInt(req.getParameter("id"));
		if(id.updateReturn(rid)) {
			resp.sendRedirect("issuemanage");
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("issuemanage.jsp");
			req.setAttribute("fail", "Failed to return");
			rd.forward(req, resp);
		}
	}
}
