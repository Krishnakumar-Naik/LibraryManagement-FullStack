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

@WebServlet("/forgot")
public class ForgotPassword extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		AdminDao ad=new AdminDaoImp();
		
		String mail=req.getParameter("mail");
		String pass=req.getParameter("password");
		String confirm=req.getParameter("confirm");
		if(confirm.equals(pass)) {
			if(ad.getAdmin(mail)!=null) {
				Admin a=ad.getAdmin(mail);
				a.setPassword(pass);
				if(ad.updateAdmin(a)) {
					RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
					req.setAttribute("success", "Password Updated");
					rd.forward(req, resp);
				}else {
					RequestDispatcher rd=req.getRequestDispatcher("forgotpassword.jsp");
					req.setAttribute("fail", "Failed to Update");
					rd.forward(req, resp);
				}
			}else {
				RequestDispatcher rd=req.getRequestDispatcher("forgotpassword.jsp");
				req.setAttribute("fail", "User Not found");
				rd.forward(req, resp);
			}
			
			
		}else {
			RequestDispatcher rd=req.getRequestDispatcher("forgotpassword.jsp");
			req.setAttribute("fail", "Password Mismatch");
			rd.forward(req, resp);
		}
		
	}
}
