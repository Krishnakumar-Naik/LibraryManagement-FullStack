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
		HttpSession session=req.getSession(true);
		if(a!=null) {
			RequestDispatcher rd=req.getRequestDispatcher("dashboard.jsp");
			req.setAttribute("success", "Login Successful");
			session.setAttribute("admin", a);
			rd.forward(req, resp);
		}else {
			RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
			req.setAttribute("fail", "Login failed");
			rd.forward(req, resp);
		}
	}
	
}
