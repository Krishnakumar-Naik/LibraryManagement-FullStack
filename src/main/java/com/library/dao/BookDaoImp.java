package com.library.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.library.connection.Connect;
import com.library.dto.Book;

public class BookDaoImp implements BookDao {

	Connection con = null;

	public BookDaoImp() {
		con = Connect.getConnection();
	}

	@Override
	public boolean insertBook(Book b) {
		String query = "INSERT INTO BOOK VALUES (0,?,?,?,?,?,?)";
		PreparedStatement ps = null;
		int res = 0;

		try {
			ps = con.prepareStatement(query);
			ps.setString(1, b.getTitle());
			ps.setString(2, b.getAuthor());
			ps.setString(3, b.getCategory());
			ps.setString(4, b.getIsbn());
			ps.setInt(5, b.getTotalCopies());
			ps.setInt(6, b.getAvailableCopies());

			res = ps.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if (res > 0)
			return true;
		else
			return false;
	}

	@Override
	public boolean updateBook(Book b) {
		String query = "UPDATE BOOK SET TITLE=?,AUTHOR=?,CATEGORY=?,TOTAL_COPIES=?,AVAILABLE_COPIES=? WHERE ISBN=?";
		PreparedStatement ps = null;
		int res = 0;

		try {
			ps = con.prepareStatement(query);
			ps.setString(1, b.getTitle());
			ps.setString(2, b.getAuthor());
			ps.setString(3, b.getCategory());
			ps.setInt(4, b.getTotalCopies());
			ps.setInt(5, b.getAvailableCopies());
			ps.setString(6, b.getIsbn());

			res = ps.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if (res > 0)
			return true;
		else
			return false;
	}

	@Override
	public boolean deleteBook(String isbn) {
		String query = "DELETE FROM BOOK WHERE ISBN=?";
		PreparedStatement ps = null;
		int res = 0;
		try {
			ps = con.prepareStatement(query);
			ps.setString(1, isbn);

			res = ps.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if (res > 0)
			return true;
		else
			return false;
	}

	@Override
	public Book getBook(int bookId) {
		String query="SELECT * FROM BOOK WHERE BOOK_ID=?";
		PreparedStatement ps=null;
		ResultSet rs=null;
		Book b=null;
		
		try {
			ps=con.prepareStatement(query);
			ps.setInt(1, bookId);
			rs=ps.executeQuery();
			while(rs.next()) {
				b=new Book();
				b.setBookId(rs.getInt("book_id"));
				b.setTitle(rs.getString("title"));
				b.setCategory(rs.getString("category"));
				b.setAuthor(rs.getString("author"));
				b.setIsbn(rs.getString("isbn"));
				b.setTotalCopies(rs.getInt("total_copies"));
				b.setAvailableCopies(rs.getInt("available_copies"));
				
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return b;
	}

	@Override
	public List<Book> getBook() {
		String query = "SELECT * FROM BOOK";
		PreparedStatement ps = null;
		ResultSet rs = null;
		Book b = null;
		List<Book> list = new ArrayList<>();

		try {
			ps = con.prepareStatement(query);

			rs = ps.executeQuery();

			while (rs.next()) {
				b = new Book();
				b.setBookId(rs.getInt("book_id"));
				b.setTitle(rs.getString("title"));
				b.setCategory(rs.getString("category"));
				b.setAuthor(rs.getString("author"));
				b.setIsbn(rs.getString("isbn"));
				b.setTotalCopies(rs.getInt("total_copies"));
				b.setAvailableCopies(rs.getInt("available_copies"));
				list.add(b);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public Book getBookByISBN(String isbn) {
		String query = "SELECT * FROM BOOK WHERE ISBN=?";
		PreparedStatement ps = null;
		ResultSet rs = null;
		Book b = null;

		try {
			ps = con.prepareStatement(query);

			ps.setString(1, isbn);

			rs = ps.executeQuery();

			while (rs.next()) {
				b = new Book();
				b.setBookId(rs.getInt("book_id"));
				b.setTitle(rs.getString("title"));
				b.setCategory(rs.getString("category"));
				b.setAuthor(rs.getString("author"));
				b.setIsbn(rs.getString("isbn"));
				b.setTotalCopies(rs.getInt("total_copies"));
				b.setAvailableCopies(rs.getInt("available_copies"));
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return b;
	}

	@Override
	public List<Book> getBook(String title) {
		String query = "SELECT * FROM BOOK WHERE TITLE LIKE ?";
		PreparedStatement ps = null;
		Book b = null;
		ResultSet rs = null;
		List<Book> list=new ArrayList<>();

		try {
			ps = con.prepareStatement(query);
			ps.setString(1, "%"+title+"%");

			rs = ps.executeQuery();
			while(rs.next()) {
				b = new Book();
				b.setBookId(rs.getInt("book_id"));
				b.setTitle(rs.getString("title"));
				b.setCategory(rs.getString("category"));
				b.setAuthor(rs.getString("author"));
				b.setIsbn(rs.getString("isbn"));
				b.setTotalCopies(rs.getInt("total_copies"));
				b.setAvailableCopies(rs.getInt("available_copies"));
				list.add(b);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public boolean deleteCopies(int id) {
		String query="UPDATE BOOK SET AVAILABLE_COPIES=AVAILABLE_COPIES-1 WHERE BOOK_ID=?";
		PreparedStatement ps=null;
		int res=0;
		
		try {
			ps=con.prepareStatement(query);
			ps.setInt(1, id);
			res=ps.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return res>0;
	}

	@Override
	public boolean addCopies(int id) {
		String query="UPDATE BOOK SET AVAILABLE_COPIES=AVAILABLE_COPIES+1 WHERE BOOK_ID=?";
		PreparedStatement ps=null;
		int res=0;
		
		try {
			ps=con.prepareStatement(query);
			ps.setInt(1, id);
			res=ps.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return res>0;
	}

	@Override
	public int getTotalBookCount() {
		String query = "SELECT COUNT(*) AS TOTAL_COUNT FROM BOOK";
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
	public int getTotalAvailableCopies() {
		String query = "SELECT SUM(AVAILABLE_COPIES) AS TOTAL_COUNT FROM BOOK";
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
	public Map<String, Integer> getCategories() {

	    String query = "SELECT LOWER(CATEGORY) AS category, COUNT(*) AS total FROM BOOK GROUP BY LOWER(CATEGORY)";

	    PreparedStatement ps = null;
	    ResultSet rs = null;
	    Map<String, Integer> hm = new HashMap<>();

	    try {
	        ps = con.prepareStatement(query);
	        rs = ps.executeQuery();

	        while (rs.next()) {
	            hm.put(rs.getString("category"), rs.getInt("total"));
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return hm;
	}

	@Override
	public List<Book> getByCategory(String cat) {
		String query = "SELECT * FROM BOOK WHERE CATEGORY LIKE ?";
		PreparedStatement ps = null;
		Book b = null;
		ResultSet rs = null;
		List<Book> list=new ArrayList<>();

		try {
			ps = con.prepareStatement(query);
			ps.setString(1, "%"+cat+"%");

			rs = ps.executeQuery();
			while(rs.next()) {
				b = new Book();
				b.setBookId(rs.getInt("book_id"));
				b.setTitle(rs.getString("title"));
				b.setCategory(rs.getString("category"));
				b.setAuthor(rs.getString("author"));
				b.setIsbn(rs.getString("isbn"));
				b.setTotalCopies(rs.getInt("total_copies"));
				b.setAvailableCopies(rs.getInt("available_copies"));
				list.add(b);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public int getTotalCopies() {
		String query = "SELECT SUM(TOTAL_COPIES) AS TOTAL_COUNT FROM BOOK";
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
