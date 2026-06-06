package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import dbutil.Dbconn;

public class InsertStudent {
	private PreparedStatement ps;
	private ResultSet rs;
	private Dbconn dbconn = new Dbconn();

	public int insert(int id, String name, String sex, int age, String grade, float score) {
		int result = 0;
		try {
			Connection conn = dbconn.getConnection();
			String sql = "insert into student(id, name, sex, age, grade, score) values(?,?,?,?,?,?)";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, id);
			ps.setString(2, name);
			ps.setString(3, sex);
			ps.setInt(4, age);
			ps.setString(5, grade);
			ps.setFloat(6, score);
			result = ps.executeUpdate();
			dbconn.closeAll(conn, ps, rs);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return result;
	}
}