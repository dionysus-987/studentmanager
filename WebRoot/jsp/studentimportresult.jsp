<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<%@ include file="include/head.jsp" %>
</head>
<body>
<% request.setAttribute("pageTitle", "导入结果"); request.setAttribute("activeNav", "import"); %>
<%@ include file="include/header.jsp" %>

<div class="page-wrap">
  <div class="page-card">
    <div class="page-head">
      <h2>批量导入结果</h2>
    </div>

    <div class="alert alert-success">${importResult.message}</div>

    <div class="stats-row">
      <div class="stat-card success">
        <div class="num">${importResult.successCount}</div>
        <div class="lbl">成功导入</div>
      </div>
      <div class="stat-card fail">
        <div class="num">${importResult.failCount}</div>
        <div class="lbl">导入失败</div>
      </div>
    </div>

    <c:if test="${not empty importResult.errors}">
      <div class="table-wrap">
        <table class="data-table">
          <thead>
            <tr><th>错误明细</th></tr>
          </thead>
          <tbody>
            <c:forEach var="err" items="${importResult.errors}">
              <tr><td>${err}</td></tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </c:if>

    <div class="form-actions">
      <a href="${pageContext.request.contextPath}/ListStudentServlet.do" class="btn btn-primary">查看学生列表</a>
      <a href="${pageContext.request.contextPath}/ImportStudentServlet.do" class="btn btn-secondary">继续导入</a>
    </div>
  </div>
</div>

<%@ include file="include/footer.jsp" %>
</body>
</html>
