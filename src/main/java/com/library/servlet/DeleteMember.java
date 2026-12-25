package com.library.servlet;

import java.io.IOException;

import com.library.dao.MemberDao;
import com.library.dao.MemberDaoImp;
import com.library.dto.Member;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deletemember")
public class DeleteMember extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Member m = new Member();
		m.setMemberId(Integer.parseInt(req.getParameter("id")));
		MemberDao md = new MemberDaoImp();
		
		if(md.deleteMember(m)) {
			resp.sendRedirect("membermanage");
			req.setAttribute("success", "Member Deleted Successfully");
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("membermanage.jsp");
			req.setAttribute("fail", "Failed to delete member");
		}
	}
}
