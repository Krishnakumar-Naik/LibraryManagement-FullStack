package com.library.servlet;

import java.io.IOException;

import com.library.dao.AdminDao;
import com.library.dao.AdminDaoImp;
import com.library.dto.Admin;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/login")
public class Login extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		AdminDao ad=new AdminDaoImp();
		String email=req.getParameter("mail");
		String pass=req.getParameter("pass");
		
		Admin a=ad.getAdmin(email, pass);
		if(a!=null) {
			HttpSession session = req.getSession(true);
			session.setAttribute("admin", a);
		    resp.sendRedirect("dashboard.jsp");
		}else {
			RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
			req.setAttribute("fail", "Login failed");
			rd.forward(req, resp);
		}
	}
	
}
