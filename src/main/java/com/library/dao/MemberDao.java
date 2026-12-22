package com.library.dao;

import java.util.List;

import com.library.dto.Member;

public interface MemberDao {
	public boolean insertMember(Member m);
	public Member getMemberById(int id);
	public Member getMemberByPhone(String ph);
	public boolean updateMember(Member m);
	public boolean deleteMember(Member m);
	public List<Member> viewAllMembers();
	public List<Member> searchMember(Member m);
	int getTotalMemberCount();
}
