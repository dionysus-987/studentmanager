package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import dbutil.Dbconn;

public class DeleteStudent {
	private PreparedStatement ps;
	private ResultSet rs;
	private Dbconn dbconn = new Dbconn();

	public int delete(int id) {
		int result = 0;
		try {
			Connection conn = dbconn.getConnection();
			String sql = "delete from student where id=?";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, id);
			result = ps.executeUpdate();
			dbconn.closeAll(conn, ps, rs);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return result;
	}
}