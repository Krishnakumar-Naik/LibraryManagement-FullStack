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

@WebServlet("/addmember")
public class AddMember extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Member m = new Member();
		MemberDao md = new MemberDaoImp();
		
		m.setName(req.getParameter("name"));
		m.setEmail(req.getParameter("email"));
		if(req.getParameter("phone").length()==10) {
			m.setPhone(Long.parseLong(req.getParameter("phone")));
			m.setAddress(req.getParameter("address"));
			
			if(md.insertMember(m)) {
				resp.sendRedirect("membermanage");
			}else {
				RequestDispatcher rd = req.getRequestDispatcher("membermanage.jsp");
				req.setAttribute("fail", "Failed to add the member ...");
				rd.forward(req, resp);
			}
		}else {
			RequestDispatcher rd = req.getRequestDispatcher("membermanage.jsp");
			req.setAttribute("fail", "Invalid Phone Number");
			rd.forward(req, resp);
		}
		
	}
}
