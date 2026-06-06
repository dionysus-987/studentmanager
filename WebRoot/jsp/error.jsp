<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<%@ include file="include/head.jsp" %>
</head>
<body>
<% request.setAttribute("pageTitle", "操作失败"); %>
<%@ include file="include/header.jsp" %>

<div class="page-wrap">
  <div class="page-card">
    <div class="page-head">
      <h2>操作失败</h2>
    </div>

    <div class="alert alert-error">
      ${error}
    </div>

    <div class="form-actions">
      <a href="${pageContext.request.contextPath}/ListStudentServlet.do" class="btn btn-primary">返回首页</a>
      <a href="javascript:history.back();" class="btn btn-secondary">↩ 返回上一页</a>
    </div>
  </div>
</div>

<%@ include file="include/footer.jsp" %>
</body>
</html>
