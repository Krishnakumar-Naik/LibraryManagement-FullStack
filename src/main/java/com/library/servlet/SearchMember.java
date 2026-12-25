package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.MemberDao;
import com.library.dao.MemberDaoImp;
import com.library.dto.Member;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/searchmember")
public class SearchMember extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		MemberDao md = new MemberDaoImp();
		Member m = new Member();
		m.setName(req.getParameter("name"));
		List<Member> list = md.searchMember(m);
		
		if(list!=null) {
			RequestDispatcher rd = req.getRequestDispatcher("membermanage.jsp");
			req.setAttribute("list", list);
			rd.forward(req, resp);
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("membermanage.jsp");
			req.setAttribute("fail", "Member not found");
			rd.forward(req, resp);
		}
	}
}
