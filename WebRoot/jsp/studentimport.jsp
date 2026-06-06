<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<%@ include file="include/head.jsp" %>
</head>
<body>
<% request.setAttribute("pageTitle", "Excel 批量导入"); request.setAttribute("activeNav", "import"); %>
<%@ include file="include/header.jsp" %>

<div class="page-wrap">
  <div class="page-card">
    <div class="page-head">
      <h2>Excel 批量导入</h2>
    </div>

    <div class="alert alert-info">
      支持 <strong>.xls</strong> 和 <strong>.xlsx</strong> 格式，适用于西北师范大学学生信息批量录入。首行为表头，列顺序：学号、姓名、性别、年龄、班级、分数。
    </div>

    <form action="${pageContext.request.contextPath}/ImportStudentServlet.do" method="post" enctype="multipart/form-data">
      <div class="upload-zone">
        <img src="${pageContext.request.contextPath}/images/school-logo.png" alt="校徽" style="width:64px;height:64px;object-fit:contain;margin-bottom:12px;">
        <p>选择 Excel 文件上传</p>
        <input type="file" name="excelFile" accept=".xls,.xlsx" required>
      </div>
      <div class="form-actions">
        <button type="submit" class="btn btn-primary">开始导入</button>
        <a href="${pageContext.request.contextPath}/samples/students_import_template.xls" class="btn btn-secondary">下载导入模板</a>
        <a href="${pageContext.request.contextPath}/ListStudentServlet.do" class="btn btn-secondary">返回列表</a>
      </div>
    </form>
  </div>
</div>

<%@ include file="include/footer.jsp" %>
</body>
</html>
