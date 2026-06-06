package model;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import dbutil.Dbconn;
import entity.Student;

/**
 * 从 Excel 批量导入学生信息（模型层 M）。
 * Excel 首行为表头，数据列顺序：学号、姓名、性别、年龄、班级、分数。
 */
public class ImportStudent {
	private Dbconn dbconn = new Dbconn();

	public ImportResult importFromExcel(InputStream in, String fileName) {
		ImportResult result = new ImportResult();
		Workbook workbook = null;
		try {
			if (fileName != null && fileName.toLowerCase().endsWith(".xlsx")) {
				workbook = new XSSFWorkbook(in);
			} else {
				workbook = new HSSFWorkbook(in);
			}
			Sheet sheet = workbook.getSheetAt(0);
			if (sheet == null) {
				result.message = "Excel 文件中没有工作表";
				return result;
			}
			List<Student> students = parseSheet(sheet, result);
			if (!students.isEmpty()) {
				batchInsert(students, result);
			}
			if (result.message == null) {
				result.message = "导入完成：成功 " + result.successCount + " 条，失败 " + result.failCount + " 条";
			}
		} catch (Exception e) {
			result.message = "导入失败：" + e.getMessage();
			e.printStackTrace();
		} finally {
			if (workbook != null) {
				try {
					workbook.close();
				} catch (Exception ignored) {
				}
			}
		}
		return result;
	}

	private List<Student> parseSheet(Sheet sheet, ImportResult result) {
		List<Student> list = new ArrayList<Student>();
		Iterator<Row> rows = sheet.rowIterator();
		boolean firstRow = true;
		while (rows.hasNext()) {
			Row row = rows.next();
			if (firstRow) {
				firstRow = false;
				continue;
			}
			if (isEmptyRow(row)) {
				continue;
			}
			try {
				Student student = new Student();
				student.setId((int) getNumericCellValue(row.getCell(0)));
				student.setName(getStringCellValue(row.getCell(1)));
				student.setSex(getStringCellValue(row.getCell(2)));
				student.setAge((int) getNumericCellValue(row.getCell(3)));
				student.setGrade(getStringCellValue(row.getCell(4)));
				student.setScore((float) getNumericCellValue(row.getCell(5)));
				if (student.getName() == null || student.getName().trim().length() == 0) {
					result.failCount++;
					result.errors.add("第 " + (row.getRowNum() + 1) + " 行：姓名为空");
					continue;
				}
				list.add(student);
			} catch (Exception e) {
				result.failCount++;
				result.errors.add("第 " + (row.getRowNum() + 1) + " 行解析失败：" + e.getMessage());
			}
		}
		return list;
	}

	private void batchInsert(List<Student> students, ImportResult result) {
		Connection conn = null;
		PreparedStatement ps = null;
		String sql = "insert into student(id, name, sex, age, grade, score) values(?,?,?,?,?,?)";
		try {
			conn = dbconn.getConnection();
			ps = conn.prepareStatement(sql);
			for (Student student : students) {
				try {
					ps.setInt(1, student.getId());
					ps.setString(2, student.getName());
					ps.setString(3, student.getSex());
					ps.setInt(4, student.getAge());
					ps.setString(5, student.getGrade());
					ps.setFloat(6, student.getScore());
					int n = ps.executeUpdate();
					if (n > 0) {
						result.successCount++;
					} else {
						result.failCount++;
						result.errors.add("学号 " + student.getId() + " 插入失败");
					}
				} catch (SQLException e) {
					result.failCount++;
					result.errors.add("学号 " + student.getId() + "：" + e.getMessage());
				}
			}
		} catch (Exception e) {
			result.message = "数据库错误：" + e.getMessage();
			e.printStackTrace();
		} finally {
			dbconn.closeAll(conn, ps, null);
		}
	}

	private boolean isEmptyRow(Row row) {
		if (row == null) {
			return true;
		}
		Cell cell = row.getCell(0);
		return cell == null || cell.getCellType() == Cell.CELL_TYPE_BLANK;
	}

	private String getStringCellValue(Cell cell) {
		if (cell == null) {
			return "";
		}
		int type = cell.getCellType();
		if (type == Cell.CELL_TYPE_STRING) {
			return cell.getStringCellValue().trim();
		}
		if (type == Cell.CELL_TYPE_NUMERIC) {
			return String.valueOf((long) cell.getNumericCellValue());
		}
		if (type == Cell.CELL_TYPE_BOOLEAN) {
			return String.valueOf(cell.getBooleanCellValue());
		}
		return "";
	}

	private double getNumericCellValue(Cell cell) {
		if (cell == null) {
			return 0;
		}
		int type = cell.getCellType();
		if (type == Cell.CELL_TYPE_NUMERIC) {
			return cell.getNumericCellValue();
		}
		if (type == Cell.CELL_TYPE_STRING) {
			String s = cell.getStringCellValue().trim();
			if (s.length() == 0) {
				return 0;
			}
			return Double.parseDouble(s);
		}
		return 0;
	}

	public static class ImportResult {
		public int successCount;
		public int failCount;
		public String message;
		public List<String> errors = new ArrayList<String>();

		public int getSuccessCount() {
			return successCount;
		}

		public int getFailCount() {
			return failCount;
		}

		public String getMessage() {
			return message;
		}

		public List<String> getErrors() {
			return errors;
		}
	}
}
