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

@WebServlet("/signup")
public class Signup extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		AdminDao ad=new AdminDaoImp();
		Admin a=new Admin();
		
		a.setName(req.getParameter("name"));
		a.setEmail(req.getParameter("email"));

		String pass=req.getParameter("password");
		String confirm=req.getParameter("confirm");
		
		
		if(pass.equals(confirm)) {
			a.setPassword(req.getParameter("password"));
			if(ad.insertAdmin(a)) {
				RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
				req.setAttribute("success", "Signup successful");
				rd.forward(req, resp);
			}else {
				RequestDispatcher rd=req.getRequestDispatcher("signup.jsp");
				req.setAttribute("fail", "Signup failed");
				rd.forward(req, resp);
			}
		}else {
			RequestDispatcher rd=req.getRequestDispatcher("signup.jsp");
			req.setAttribute("password", "Password Mismatch");
			rd.forward(req, resp);
		}
		
	}
}
