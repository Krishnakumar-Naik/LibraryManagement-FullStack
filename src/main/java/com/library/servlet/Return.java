
package com.library.servlet;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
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

@WebServlet("/return")
public class Return extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        IssueDao id = new IssueDaoImp();

        int rid = Integer.parseInt(req.getParameter("id"));

        String status = req.getParameter("selection");

        if(status == null || status.isEmpty()) {
            status = "All";
        }

        if(id.updateReturn(rid)) {
            resp.sendRedirect("filter?selection=" + URLEncoder.encode(status, StandardCharsets.UTF_8));
        } else {

            List<Issue> issues;

            if(status.equalsIgnoreCase("All")) {
                issues = id.getIssues();
            } else {
                issues = id.getIssueByFilter(status);
            }

            req.setAttribute("list", issues);
            req.setAttribute("selectedFilter", status);
            req.setAttribute("fail", "Failed to return");

            RequestDispatcher rd = req.getRequestDispatcher("/issuemanage.jsp");
            rd.forward(req, resp);
        }
    }
}
