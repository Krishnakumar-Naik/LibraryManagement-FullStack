package com.library.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cancelupdate")
public class CancelUpdate extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session=req.getSession(false);


        String type = req.getParameter("type");

        if (session != null) {

            if ("member".equals(type)) {
                session.removeAttribute("member");
                resp.sendRedirect("membermanage");

            } else {
                session.removeAttribute("Book");
                resp.sendRedirect("bookmanage");
            }

        } else {

            if ("member".equals(type)) {
                resp.sendRedirect("membermanage");
            } else {
                resp.sendRedirect("bookmanage");
            }
        }
    }
}