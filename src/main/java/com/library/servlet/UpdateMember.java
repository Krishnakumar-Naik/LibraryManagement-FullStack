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
import jakarta.servlet.http.HttpSession;

@WebServlet("/updatemember")
public class UpdateMember extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Member m = null;
		MemberDao md = new MemberDaoImp();
		int id = Integer.parseInt(req.getParameter("id"));
		m = md.getMemberById(id);
		if(m!=null) {
			HttpSession memberSession = req.getSession(true);
			RequestDispatcher rd = req.getRequestDispatcher("membermanage");
			memberSession.setAttribute("member", m);
			rd.forward(req, resp);
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("membermanage");
			req.setAttribute("fail", "Failed to Update");
			rd.forward(req, resp);
		}
		
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession memberSession = req.getSession(false);
		MemberDao md = new MemberDaoImp();
		if(memberSession!=null) {
			Member m = (Member)memberSession.getAttribute("member");
			m.setName(req.getParameter("name"));
			m.setEmail(req.getParameter("email"));
			if(req.getParameter("phone").length()==10) {
				m.setPhone(Long.parseLong(req.getParameter("phone")));
				m.setAddress(req.getParameter("address"));
				
				if(md.updateMember(m)) {
					memberSession.removeAttribute("member");
					resp.sendRedirect("membermanage");
				}else {
					RequestDispatcher rd = req.getRequestDispatcher("membermanage");
					req.setAttribute("fail", "Failed to Update");
					rd.forward(req, resp);
				}
			}else {
				RequestDispatcher rd = req.getRequestDispatcher("membermanage");
				req.setAttribute("fail", "Invalid Phone");
				rd.forward(req, resp);
			}
			
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("membermanage");
			req.setAttribute("fail", "Member not found");
			rd.forward(req, resp);
		}
	}
}
