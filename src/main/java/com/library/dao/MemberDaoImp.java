package com.library.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.library.connection.Connect;
import com.library.dto.Member;

public class MemberDaoImp implements MemberDao{
	Connection con = null;
	public MemberDaoImp() {
		con = Connect.getConnection();
	}

	@Override
	public boolean insertMember(Member m) {
		PreparedStatement ps = null;
		String query = "INSERT INTO MEMBER VALUES(0, ?, ?, ?, ?, SYSDATE())";
		int res = 0;
		try {
			ps = con.prepareStatement(query);
			ps.setString(1, m.getName());
			ps.setString(2, m.getEmail());
			ps.setLong(3, m.getPhone());
			ps.setString(4, m.getAddress());
			
			res = ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		if(res>0) {
			return true;
		}
		return false;
	}

	@Override
	public boolean updateMember(Member m) {
		PreparedStatement ps = null;
		int res = 0;
		String query = "UPDATE MEMBER SET NAME=?,EMAIL=?,PHONE=?,ADDRESS=? WHERE MEMBER_ID=?";
		
		try {
			ps = con.prepareStatement(query);
			ps.setString(1, m.getName());
			ps.setString(2, m.getEmail());
			ps.setLong(3, m.getPhone());
			ps.setString(4, m.getAddress());
			ps.setInt(5, m.getMemberId());
			
			res = ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		if(res>0) {
			
			return true;
		}
		return false;
	}

	@Override
	public boolean deleteMember(Member m) {
		PreparedStatement ps = null;
		String query = "DELETE FROM MEMBER WHERE MEMBER_ID=?";
		int res = 0;
		
		try {
			ps = con.prepareStatement(query);
			ps.setInt(1, m.getMemberId());
			
			res = ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return res>0;
	}

	@Override
	public List<Member> viewAllMembers() {
		PreparedStatement ps = null;
		String query = "SELECT * FROM MEMBER";
		ResultSet rs = null;
		Member m = null;
		List<Member> li = new ArrayList();
		
		try {
			ps = con.prepareStatement(query);
			rs = ps.executeQuery();
			while(rs.next()) {
				m = new Member();
				m.setMemberId(rs.getInt("member_id"));
				m.setName(rs.getString("name"));
				m.setPhone(rs.getLong("phone"));
				m.setEmail(rs.getString("email"));
				m.setAddress(rs.getString("address"));
				m.setDate(rs.getString("registration_date"));
				li.add(m);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return li;
	}

	@Override
	public List<Member> searchMember(Member m) {
		PreparedStatement ps = null;
		ResultSet rs = null;
		String query = "SELECT * FROM MEMBER WHERE NAME LIKE ?";
		List<Member> li = new ArrayList<Member>();
		Member m1 = null;
		try {
			ps = con.prepareStatement(query);
			ps.setString(1, "%"+m.getName()+"%");
			rs = ps.executeQuery();
			while(rs.next()) {
				m1 = new Member();
				m1.setMemberId(rs.getInt("member_id"));
				m1.setName(rs.getString("name"));
				m1.setPhone(rs.getLong("phone"));
				m1.setEmail(rs.getString("email"));
				m1.setAddress(rs.getString("address"));
				m1.setDate(rs.getString("registration_date"));
				li.add(m1);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return li;
	}

	@Override
	public Member getMemberById(int id) {
		PreparedStatement ps = null;
		String query = "SELECT * FROM MEMBER WHERE MEMBER_ID=?";
		ResultSet rs = null;
		Member m = null;
		try {
			ps = con.prepareStatement(query);
			ps.setInt(1, id);
			rs = ps.executeQuery();
			while(rs.next()) {
				m = new Member();
				m.setMemberId(rs.getInt("member_id"));
				m.setName(rs.getString("name"));
				m.setEmail(rs.getString("email"));
				m.setPhone(rs.getLong("phone"));
				m.setAddress(rs.getString("address"));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return m;
	}

	@Override
	public Member getMemberByPhone(String ph) {
		
		PreparedStatement ps = null;
		String query = "SELECT * FROM MEMBER WHERE PHONE=?";
		ResultSet rs = null;
		Member m = null;
		try {
			ps = con.prepareStatement(query);
			ps.setString(1, ph);
			rs = ps.executeQuery();
			while(rs.next()) {
				m = new Member();
				m.setMemberId(rs.getInt("member_id"));
				m.setName(rs.getString("name"));
				m.setEmail(rs.getString("email"));
				m.setPhone(rs.getLong("phone"));
				m.setAddress(rs.getString("address"));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return m;
	}

	@Override
	public int getTotalMemberCount() {
		String query = "SELECT COUNT(*) AS TOTAL_COUNT FROM MEMBER";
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

}
