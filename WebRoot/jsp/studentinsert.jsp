<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<%@ include file="include/head.jsp" %>
</head>
<body>
<% request.setAttribute("pageTitle", "添加学生"); request.setAttribute("activeNav", "add"); %>
<%@ include file="include/header.jsp" %>

<div class="page-wrap">
  <div class="page-card">
    <div class="page-head">
      <h2>添加学生信息</h2>
    </div>

    <div class="alert alert-info">
      西北师范大学学生管理系统 — 请填写完整学生信息，学号不可与已有记录重复。
    </div>

    <form action="${pageContext.request.contextPath}/InsertStudentServlet.do" method="post">
      <div class="form-grid">
        <div class="form-group">
          <label for="id">学号</label>
          <input type="number" id="id" name="id" required placeholder="例如：3">
        </div>
        <div class="form-group">
          <label for="name">姓名</label>
          <input type="text" id="name" name="name" required placeholder="请输入姓名">
        </div>
        <div class="form-group">
          <label for="sex">性别</label>
          <select id="sex" name="sex">
            <option value="男">男</option>
            <option value="女">女</option>
          </select>
        </div>
        <div class="form-group">
          <label for="age">年龄</label>
          <input type="number" id="age" name="age" required min="1" max="100" placeholder="例如：20">
        </div>
        <div class="form-group">
          <label for="grade">班级</label>
          <input type="text" id="grade" name="grade" required placeholder="例如：09计算机3班">
        </div>
        <div class="form-group">
          <label for="score">分数</label>
          <input type="number" id="score" name="score" required min="0" max="100" step="0.1" placeholder="0 ~ 100">
        </div>
      </div>
      <div class="form-actions">
        <button type="submit" class="btn btn-primary">提交保存</button>
        <button type="reset" class="btn btn-secondary">重置表单</button>
        <a href="${pageContext.request.contextPath}/ListStudentServlet.do" class="btn btn-secondary">返回列表</a>
      </div>
    </form>
  </div>
</div>

<%@ include file="include/footer.jsp" %>
</body>
</html>
