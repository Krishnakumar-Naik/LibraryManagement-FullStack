package com.library.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.library.connection.Connect;
import com.library.dto.Admin;

public class AdminDaoImp implements AdminDao{
	Connection con = null;
	public AdminDaoImp() {
		con = Connect.getConnection();
	}
	@Override
	public boolean insertAdmin(Admin a) {
		PreparedStatement ps = null;
		String query = "INSERT INTO ADMIN VALUES(0, ?, ?, ?)";
		int res = 0;
		try {
			ps = con.prepareStatement(query);
			ps.setString(1, a.getName());
			ps.setString(2, a.getEmail());
			ps.setString(3, a.getPassword());
			
			res = ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		if(res>0) return true;
		return false;
	}

	@Override
	public Admin getAdmin(String email, String password) {
		PreparedStatement ps = null;
		Admin a = null;
		ResultSet rs = null;
		String query = "SELECT * FROM ADMIN WHERE EMAIL = ? AND PASSWORD = ?";
		try {
			ps = con.prepareStatement(query);
			ps.setString(1, email);
			ps.setString(2, password);
			
			rs = ps.executeQuery();
			
			while(rs.next()) {
				a = new Admin();
				a.setName(rs.getString("name"));
				a.setEmail(rs.getString("email"));
				a.setPassword(rs.getString("password"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return a;
	}
	@Override
	public Admin getAdmin(String email) {
		PreparedStatement ps = null;
		Admin a = null;
		ResultSet rs = null;
		String query = "SELECT * FROM ADMIN WHERE EMAIL = ?";
		try {
			ps = con.prepareStatement(query);
			ps.setString(1, email);
			
			rs = ps.executeQuery();
			
			while(rs.next()) {
				a = new Admin();
				a.setName(rs.getString("name"));
				a.setEmail(rs.getString("email"));
				a.setPassword(rs.getString("password"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return a;
	}
	@Override
	public Boolean updateAdmin(Admin a) {
		String query="UPDATE ADMIN SET PASSWORD=? WHERE EMAIL=?";
		PreparedStatement ps=null;
		int res=0;
		
		try {
			ps=con.prepareStatement(query);
			ps.setString(1, a.getPassword());
			ps.setString(2, a.getEmail());
			
			res=ps.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return res>0;
		
	}
	
	
}
