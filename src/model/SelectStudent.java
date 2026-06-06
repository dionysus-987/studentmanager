package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import dbutil.Dbconn;
import entity.Student;

public class SelectStudent {
	private PreparedStatement ps;
	private ResultSet rs;
	private Dbconn dbconn = new Dbconn();

	public Student select(Integer id) {
		Student student = null;
		String sql = "select * from student where id = ?";
		try {
			Connection conn = dbconn.getConnection();
			ps = conn.prepareStatement(sql);
			ps.setInt(1, id.intValue());
			rs = ps.executeQuery();
			if (rs.next()) {
				student = new Student();
				student.setId(rs.getInt("id"));
				student.setName(rs.getString("name"));
				student.setSex(rs.getString("sex"));
				student.setAge(rs.getInt("age"));
				student.setGrade(rs.getString("grade"));
				student.setScore(rs.getFloat("score"));
			}
			dbconn.closeAll(conn, ps, rs);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return student;
	}
}