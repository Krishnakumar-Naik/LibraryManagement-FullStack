
package com.library.servlet;

import java.io.IOException;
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

@WebServlet("/filter")
public class FilterIssue extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        showFilteredIssues(req, resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        showFilteredIssues(req, resp);
    }

    private void showFilteredIssues(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String status = req.getParameter("selection");

        if(status == null || status.isEmpty()) {
            status = "All";
        }

        IssueDao id = new IssueDaoImp();
        List<Issue> issues;

        if(status.equalsIgnoreCase("All")) {
            issues = id.getIssues();
        } else {
            issues = id.getIssueByFilter(status);
        }

        req.setAttribute("list", issues);
        req.setAttribute("selectedFilter", status);

        if(issues == null) {
            req.setAttribute("fail", "Unable to load issue records");
        }

        RequestDispatcher rd = req.getRequestDispatcher("/issuemanage.jsp");
        rd.forward(req, resp);
    }
}
