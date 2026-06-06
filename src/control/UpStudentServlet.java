package control;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.SelectStudent;
import entity.Student;

public class UpStudentServlet extends HttpServlet {

	public UpStudentServlet() {
		super();
	}

	public void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		this.doPost(request, response);
	}

	public void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String id = request.getParameter("id");
		if (id == null) {
			request.setAttribute("error", "没有学生ID");
			request.getRequestDispatcher("/jsp/error.jsp").forward(request, response);
			return;
		}
		Integer studentId = Integer.valueOf(id);

		SelectStudent selectStudent = new SelectStudent();
		Student student = selectStudent.select(studentId);

		if (student == null) {
			request.setAttribute("error", "没有指定ID的学生记录");
			request.getRequestDispatcher("/jsp/error.jsp").forward(request, response);
			return;
		}

		request.setAttribute("student", student);
		request.getRequestDispatcher("/jsp/studentupdate.jsp").forward(request, response);
	}
}