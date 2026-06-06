<%@ page pageEncoding="UTF-8" %>
<%@ include file="site-vars.jsp" %>
<%
  String ctx = request.getContextPath();
  String pageTitle = (String) request.getAttribute("pageTitle");
  if (pageTitle == null) pageTitle = siteName;
  String activeNav = (String) request.getAttribute("activeNav");
  if (activeNav == null) activeNav = "";
%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><%= pageTitle %></title>
<link rel="icon" type="image/png" href="<%=ctx%>/images/<%=logoFile%>">
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
