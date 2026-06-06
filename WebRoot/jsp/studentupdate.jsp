<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<%@ include file="include/head.jsp" %>
</head>
<body>
<% request.setAttribute("pageTitle", "修改学生"); request.setAttribute("activeNav", "list"); %>
<%@ include file="include/header.jsp" %>

<div class="page-wrap">
  <div class="page-card">
    <div class="page-head">
      <h2>修改学生信息</h2>
    </div>

    <div class="alert alert-warning">
      正在编辑学号为 <strong>${student.id}</strong> 的学生记录，请修改后提交保存。
    </div>

    <form action="${pageContext.request.contextPath}/DoStudentServlet.do" method="post">
      <input type="hidden" name="id" value="${student.id}" />
      <div class="form-grid">
        <div class="form-group">
          <label>学号（不可改）</label>
          <input type="text" value="${student.id}" disabled>
        </div>
        <div class="form-group">
          <label for="name">姓名</label>
          <input type="text" id="name" name="name" value="${student.name}" required>
        </div>
        <div class="form-group">
          <label for="sex">性别</label>
          <select id="sex" name="sex">
            <option value="男" ${student.sex == '男' ? 'selected' : ''}>男</option>
            <option value="女" ${student.sex == '女' ? 'selected' : ''}>女</option>
          </select>
        </div>
        <div class="form-group">
          <label for="age">年龄</label>
          <input type="number" id="age" name="age" value="${student.age}" required min="1" max="100">
        </div>
        <div class="form-group">
          <label for="grade">班级</label>
          <input type="text" id="grade" name="grade" value="${student.grade}" required>
        </div>
        <div class="form-group">
          <label for="score">分数</label>
          <input type="number" id="score" name="score" value="${student.score}" required min="0" max="100" step="0.1">
        </div>
      </div>
      <div class="form-actions">
        <button type="submit" class="btn btn-primary">保存修改</button>
        <button type="reset" class="btn btn-secondary">重置</button>
        <a href="${pageContext.request.contextPath}/ListStudentServlet.do" class="btn btn-secondary">返回列表</a>
      </div>
    </form>
  </div>
</div>

<%@ include file="include/footer.jsp" %>
</body>
</html>
