package com.library.dao;

import java.util.List;

import com.library.dto.Issue;

public interface IssueDao {
	boolean issueBook(int bid,int mid);
	List<Issue> getIssues();
	boolean returnBook(int issueId);
	Issue getIssue(int id);
	int calculate(String dueDate,String returnDate);
	boolean updateReturn(int issueId);
	int getTotalIssueCount();
	int getTotalReturnCount();
	int getCurrentlyIssueCount();
	int getTotalDueCount();
	List<Issue> getIssueByFilter(String status);

}
