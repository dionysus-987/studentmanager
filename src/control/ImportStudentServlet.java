package control;

import java.io.IOException;
import java.io.InputStream;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import model.ImportStudent;
import model.ImportStudent.ImportResult;

/**
 * Excel 批量导入控制器（C）。使用 Servlet 原生 multipart，兼容 Tomcat 11 / Jakarta EE。
 */
@MultipartConfig(maxFileSize = 10485760)
public class ImportStudentServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.getRequestDispatcher("/jsp/studentimport.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		ImportResult importResult = null;
		try {
			Part filePart = request.getPart("excelFile");
			if (filePart == null || filePart.getSize() == 0) {
				request.setAttribute("error", "未选择 Excel 文件");
				request.getRequestDispatcher("/jsp/error.jsp").forward(request, response);
				return;
			}
			String fileName = getSubmittedFileName(filePart);
			if (fileName == null || fileName.length() == 0) {
				request.setAttribute("error", "无法读取文件名");
				request.getRequestDispatcher("/jsp/error.jsp").forward(request, response);
				return;
			}
			String lower = fileName.toLowerCase();
			if (!lower.endsWith(".xls") && !lower.endsWith(".xlsx")) {
				request.setAttribute("error", "仅支持 .xls 或 .xlsx 格式");
				request.getRequestDispatcher("/jsp/error.jsp").forward(request, response);
				return;
			}
			InputStream excelStream = filePart.getInputStream();
			ImportStudent importStudent = new ImportStudent();
			importResult = importStudent.importFromExcel(excelStream, fileName);
			excelStream.close();
		} catch (Exception e) {
			request.setAttribute("error", "上传处理失败：" + e.getMessage());
			request.getRequestDispatcher("/jsp/error.jsp").forward(request, response);
			return;
		}
		request.setAttribute("importResult", importResult);
		request.getRequestDispatcher("/jsp/studentimportresult.jsp").forward(request, response);
	}

	private String getSubmittedFileName(Part part) {
		String header = part.getHeader("content-disposition");
		if (header == null) {
			return null;
		}
		for (String token : header.split(";")) {
			token = token.trim();
			if (token.startsWith("filename=")) {
				String name = token.substring(token.indexOf('=') + 1).trim().replace("\"", "");
				int slash = Math.max(name.lastIndexOf('/'), name.lastIndexOf('\\'));
				if (slash >= 0) {
					name = name.substring(slash + 1);
				}
				return name;
			}
		}
		return null;
	}
}
