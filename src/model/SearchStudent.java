package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import dbutil.Dbconn;
import entity.Student;

public class SearchStudent {
	private PreparedStatement ps;
	private ResultSet rs;
	private Dbconn dbconn = new Dbconn();

	public List search() {
		List studentlist = null;
		String sql = "select * from student";
		try {
			Connection conn = dbconn.getConnection();
			ps = conn.prepareStatement(sql);
			rs = ps.executeQuery();
			studentlist = new ArrayList();
			while (rs.next()) {
				Student student = new Student();
				student.setId(rs.getInt("id"));
				student.setName(rs.getString("name"));
				student.setAge(rs.getInt("age"));
				student.setSex(rs.getString("sex"));
				student.setGrade(rs.getString("grade"));
				student.setScore(rs.getFloat("score"));
				studentlist.add(student);
			}
			dbconn.closeAll(conn, ps, rs);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return studentlist;
	}
}