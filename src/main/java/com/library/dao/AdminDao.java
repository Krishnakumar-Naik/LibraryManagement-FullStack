package com.library.dao;

import com.library.dto.Admin;

public interface AdminDao {
	public boolean insertAdmin(Admin s);
	public Admin getAdmin(String email, String password);
	public Admin getAdmin(String email);
	public Boolean updateAdmin(Admin a);
}
