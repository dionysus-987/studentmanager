package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import dbutil.Dbconn;

public class UpdateStudent {
	private PreparedStatement ps;
	private ResultSet rs;
	private Dbconn dbconn = new Dbconn();

	public int update(int id, String name, String sex, int age, String grade, float score) {
		int result = 0;
		try {
			Connection conn = dbconn.getConnection();
			String sql = "update student set name=?, sex=?, age=?, grade=?, score=? where id=?";
			ps = conn.prepareStatement(sql);
			ps.setString(1, name);
			ps.setString(2, sex);
			ps.setInt(3, age);
			ps.setString(4, grade);
			ps.setFloat(5, score);
			ps.setInt(6, id);
			result = ps.executeUpdate();
			dbconn.closeAll(conn, ps, rs);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return result;
	}
}