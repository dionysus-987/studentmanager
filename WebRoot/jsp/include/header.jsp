<header class="site-header">
  <div class="header-top">
    <div class="header-inner">
      <div class="brand">
        <img src="<%=ctx%>/images/<%=logoFile%>" alt="" class="logo">
        <div>
          <div class="site-title"><%=siteShortName%></div>
          <div class="site-subtitle"><%=siteEn%></div>
        </div>
      </div>
      <nav class="nav">
        <a href="<%=ctx%>/ListStudentServlet.do" class="<%= "list".equals(activeNav) ? "active" : "" %>">学生列表</a>
        <a href="<%=ctx%>/jsp/studentinsert.jsp" class="<%= "add".equals(activeNav) ? "active" : "" %>">添加学生</a>
        <a href="<%=ctx%>/ImportStudentServlet.do" class="<%= "import".equals(activeNav) ? "active" : "" %>">Excel导入</a>
      </nav>
    </div>
  </div>
  <div class="hero-banner">
    <div class="hero-content">
      <div class="hero-pattern"></div>
      <img src="<%=ctx%>/images/<%=logoFile%>" alt="" class="hero-logo">
      <div class="hero-text">
        <p class="hero-badge">NWNU · MVC 实验系统</p>
        <h1 class="hero-title"><%=siteName%></h1>
        <p class="hero-subtitle"><%=siteSubtitle%></p>
      </div>
    </div>
  </div>
</header>
