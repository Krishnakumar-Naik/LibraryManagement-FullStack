package com.library.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.library.connection.Connect;
import com.library.dto.Issue;

public class IssueDaoImp implements IssueDao{

	Connection con = null;

	public IssueDaoImp() {
		con = Connect.getConnection();
	}
	
	@Override
	public boolean issueBook(int bid, int mid) {
		String query="INSERT INTO ISSUE VALUES(0,?,?,SYSDATE(),DATE_ADD(SYSDATE(),INTERVAL 30 DAY),NULL,'ISSUED')";
		PreparedStatement ps=null;
		int rs=0;
		
		try {
			ps=con.prepareStatement(query);
			ps.setInt(1, bid);
			ps.setInt(2, mid);
			
			rs=ps.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		return rs>0;
	}

	@Override
	public List<Issue> getIssues() {
		String query="SELECT * FROM ISSUE";
		PreparedStatement ps=null;
		ResultSet rs=null;
		Issue i=null;
		List<Issue> li=new ArrayList<>();
		
		try {
			ps=con.prepareStatement(query);
			rs=ps.executeQuery();
			
			while(rs.next()) {
				i=new Issue();
				i.setIssueId(rs.getInt("issue_id"));
				i.setBookId(rs.getInt("book_id"));
				i.setMemberId(rs.getInt("member_id"));
				i.setIssueDate(rs.getString("issue_date"));
				i.setDueDate(rs.getString("due_date"));
				i.setReturnDate(rs.getString("return_date"));
				i.setStatus(rs.getString("status"));
				
				li.add(i);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return li;
	}

	@Override
	public boolean returnBook(int issueId) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public Issue getIssue(int id) {
		String query="SELECT * FROM ISSUE WHERE ISSUE_ID=?";
		PreparedStatement ps=null;
		ResultSet rs=null;
		Issue i=null;
		
		try {
			ps=con.prepareStatement(query);
			ps.setInt(1, id);
			
			rs=ps.executeQuery();
			
			while(rs.next()) {
				i=new Issue();
				i.setIssueId(rs.getInt("issue_id"));
				i.setBookId(rs.getInt("book_id"));
				i.setMemberId(rs.getInt("member_id"));
				i.setIssueDate(rs.getString("issue_date"));
				i.setDueDate(rs.getString("due_date"));
				i.setReturnDate(rs.getString("return_date"));
				i.setStatus(rs.getString("status"));
				
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return i;
	}

	@Override
	public int calculate(String dueDate, String returnDate) {
		String query="SELECT DATEDIFF(?,?) as delay";
		PreparedStatement ps=null;
		ResultSet rs=null;
		int ans=0;
		try {
			
			ps=con.prepareStatement(query);
			
			ps.setString(1, dueDate);
			ps.setString(2, returnDate);
			
			rs=ps.executeQuery();
			while(rs.next()) {
				ans=rs.getInt("delay");
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		return ans;
	}

	@Override
	public boolean updateReturn(int issueId) {
		String query="UPDATE ISSUE SET RETURN_DATE=SYSDATE(),STATUS='RETURNED' WHERE ISSUE_ID=?";
		PreparedStatement ps=null;
		int res=0;
		
		
		try {
			ps=con.prepareStatement(query);
			ps.setInt(1, issueId);
			
			res=ps.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return res>0;
	}

	@Override
	public int getTotalIssueCount() {
		String query = "SELECT COUNT(*) AS TOTAL_COUNT FROM ISSUE";
		PreparedStatement ps = null;
		ResultSet rs = null;
		int count = 0;
		try {
			ps = con.prepareStatement(query);
			rs = ps.executeQuery();
			while(rs.next()) {
				count = rs.getInt("total_count");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return count;
	}

	@Override
	public int getTotalReturnCount() {
		String query = "SELECT COUNT(*) AS RETURN_COUNT FROM ISSUE WHERE STATUS='RETURNED'";
		PreparedStatement ps = null;
		ResultSet rs = null;
		int count = 0;
		try {
			ps = con.prepareStatement(query);
			rs = ps.executeQuery();
			while(rs.next()) {
				count = rs.getInt("return_count");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return count;
	}

	@Override
	public int getCurrentlyIssueCount() {
		String query = "SELECT COUNT(*) AS ISSUED_COUNT FROM ISSUE WHERE STATUS='ISSUED'";
		PreparedStatement ps = null;
		ResultSet rs = null;
		int count = 0;
		try {
			ps = con.prepareStatement(query);
			rs = ps.executeQuery();
			while(rs.next()) {
				count = rs.getInt("issued_count");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return count;
	}

	@Override
	public int getTotalDueCount() {
		String query = "SELECT COUNT(*) AS duecount FROM issue WHERE DATEDIFF(CURDATE(), due_date) > 0 AND status = 'ISSUED'";
		PreparedStatement ps = null;
		ResultSet rs = null;
		int count = 0;
		try {
			ps = con.prepareStatement(query);
			rs = ps.executeQuery();
			while(rs.next()) {
				count = rs.getInt("duecount");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return count;
	}

	@Override
	public List<Issue> getIssueByFilter(String status) {
		String query="SELECT * FROM ISSUE WHERE STATUS=?";
		PreparedStatement ps=null;
		ResultSet rs=null;
		Issue i=null;
		List<Issue> list = new ArrayList();
		try {
			ps=con.prepareStatement(query);
			ps.setString(1, status);
			rs=ps.executeQuery();
			
			while(rs.next()) {
				i=new Issue();
				i.setIssueId(rs.getInt("issue_id"));
				i.setBookId(rs.getInt("book_id"));
				i.setMemberId(rs.getInt("member_id"));
				i.setIssueDate(rs.getString("issue_date"));
				i.setDueDate(rs.getString("due_date"));
				i.setReturnDate(rs.getString("return_date"));
				i.setStatus(rs.getString("status"));
				list.add(i);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
	}



}
