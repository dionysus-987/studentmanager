<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ taglib uri="jakarta.tags.functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<%@ include file="include/head.jsp" %>
</head>
<body>
<% request.setAttribute("pageTitle", "学生列表"); request.setAttribute("activeNav", "list"); %>
<%@ include file="include/header.jsp" %>

<div class="page-wrap">
  <div class="page-card">
    <div class="page-head">
      <h2>学生信息列表</h2>
      <div class="toolbar">
        <a href="${pageContext.request.contextPath}/jsp/studentinsert.jsp" class="btn btn-primary">添加学生</a>
        <a href="${pageContext.request.contextPath}/ImportStudentServlet.do" class="btn btn-secondary">Excel 批量导入</a>
      </div>
    </div>

    <c:if test="${not empty studentlist}">
      <div class="stats-bar">
        <div class="stat-box highlight">
          <div class="num">${fn:length(studentlist)}</div>
          <div class="lbl">在读学生总数</div>
        </div>
        <div class="stat-box">
          <div class="num">NWNU</div>
          <div class="lbl">西北师范大学</div>
        </div>
        <div class="stat-box">
          <div class="num">MVC</div>
          <div class="lbl">JSP + Servlet 架构</div>
        </div>
      </div>
    </c:if>

    <c:choose>
      <c:when test="${empty studentlist}">
        <div class="empty-state">
          <img src="${pageContext.request.contextPath}/images/school-logo.png" alt="">
          <p>暂无学生记录，请点击「添加学生」或「Excel 批量导入」</p>
          <a href="${pageContext.request.contextPath}/jsp/studentinsert.jsp" class="btn btn-primary" style="margin-top:16px;">立即添加</a>
        </div>
      </c:when>
      <c:otherwise>
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th>学号</th>
                <th>姓名</th>
                <th>性别</th>
                <th>年龄</th>
                <th>班级</th>
                <th>分数</th>
                <th>操作</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="studentitem" items="${studentlist}">
                <tr>
                  <td class="id-cell">${studentitem.id}</td>
                  <td><strong>${studentitem.name}</strong></td>
                  <td>
                    <span class="sex-badge ${studentitem.sex == '女' ? 'female' : 'male'}">${studentitem.sex}</span>
                  </td>
                  <td>${studentitem.age}</td>
                  <td>${studentitem.grade}</td>
                  <td>
                    <span class="score-badge ${studentitem.score >= 85 ? 'high' : ''}">${studentitem.score}</span>
                  </td>
                  <td>
                    <div class="actions">
                      <a href="${pageContext.request.contextPath}/UpStudentServlet.do?id=${studentitem.id}" class="btn btn-secondary btn-sm">修改</a>
                      <a href="${pageContext.request.contextPath}/showStudent.do?id=${studentitem.id}" class="btn btn-danger btn-sm">删除</a>
                    </div>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<%@ include file="include/footer.jsp" %>
</body>
</html>
