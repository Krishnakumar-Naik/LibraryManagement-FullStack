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

@WebServlet("/issuemanage")
public class IssueManage extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Issue i = new Issue();
		IssueDao id = new IssueDaoImp();
		
		List<Issue> list = id.getIssues();
		
		if(list!=null) {
			RequestDispatcher rd = req.getRequestDispatcher("issuemanage.jsp");
			req.setAttribute("list", list);
			rd.forward(req, resp);
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("issuemanage.jsp");
			req.setAttribute("fail", "No issues found");
			rd.forward(req, resp);
		}
	}
}
