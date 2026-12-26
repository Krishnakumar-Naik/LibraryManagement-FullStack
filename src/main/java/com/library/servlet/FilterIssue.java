package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.IssueDao;
import com.library.dao.IssueDaoImp;
import com.library.dto.Issue;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/filter")
public class FilterIssue extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String status = req.getParameter("selection");
		IssueDao id = new IssueDaoImp();
		List<Issue> i = null;
		if(status.equalsIgnoreCase("all")) {
			i = id.getIssues();
		}else {
			i = id.getIssueByFilter(status);
		}
		
		if(i!=null) {
			RequestDispatcher rd = req.getRequestDispatcher("issuemanage.jsp");
			req.setAttribute("list", i);
			rd.forward(req, resp);
			
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("issuemanage.jsp");
			req.setAttribute("fail", "Issue not found");
			rd.forward(req, resp);
		}
	}
}
