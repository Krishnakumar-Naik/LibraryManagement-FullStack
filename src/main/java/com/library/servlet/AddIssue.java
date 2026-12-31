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

@WebServlet("/addissue")
public class AddIssue extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int bid = Integer.parseInt(req.getParameter("bookid"));
		int mid = Integer.parseInt(req.getParameter("memberid"));
		IssueDao id = new IssueDaoImp();
		if(id.issueBook(bid, mid)) {
			resp.sendRedirect("issuemanage");
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("issuemanage.jsp");
			req.setAttribute("fail", "Failed to Issue Book");
			rd.forward(req, resp);
		}
	}
}
