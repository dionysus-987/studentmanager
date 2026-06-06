<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<%@ include file="include/head.jsp" %>
</head>
<body>
<% request.setAttribute("pageTitle", "删除确认"); request.setAttribute("activeNav", "list"); %>
<%@ include file="include/header.jsp" %>

<div class="page-wrap">
  <div class="page-card">
    <div class="page-head">
      <h2>删除学生信息</h2>
    </div>

    <div class="alert alert-error">
      请确认以下学生信息，删除后<strong>不可恢复</strong>。
    </div>

    <div class="detail-grid">
      <div class="detail-item">
        <div class="label">学号</div>
        <div class="value">${student.id}</div>
      </div>
      <div class="detail-item">
        <div class="label">姓名</div>
        <div class="value">${student.name}</div>
      </div>
      <div class="detail-item">
        <div class="label">性别</div>
        <div class="value">${student.sex}</div>
      </div>
      <div class="detail-item">
        <div class="label">年龄</div>
        <div class="value">${student.age}</div>
      </div>
      <div class="detail-item">
        <div class="label">班级</div>
        <div class="value">${student.grade}</div>
      </div>
      <div class="detail-item">
        <div class="label">分数</div>
        <div class="value"><span class="score-badge">${student.score}</span></div>
      </div>
    </div>

    <div class="form-actions">
      <form action="${pageContext.request.contextPath}/DeleteStudentServlet.do?id=${student.id}" method="post" style="display:inline;">
        <button type="submit" class="btn btn-danger">确认删除</button>
      </form>
      <a href="${pageContext.request.contextPath}/ListStudentServlet.do" class="btn btn-secondary">取消并返回</a>
    </div>
  </div>
</div>

<%@ include file="include/footer.jsp" %>
</body>
</html>
