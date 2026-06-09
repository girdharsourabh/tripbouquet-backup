<%@page import="com.dev.admin.actions.Common"%>
<div class="opa-nav" id="opa_navbar">
  <div class="opa-header-container opa-flex">
    <div class="opa-nav-brand-wrap">
      <%
      String contextPath = request.getContextPath();
      if (session.getAttribute("logdeIn") != null && session.getAttribute("logdeIn").toString().equals("lOgdEIn@UsEr")) {
      	if(session.getAttribute("adminUser")!=null && session.getAttribute("adminUser").toString().equalsIgnoreCase("true"))
  		{
  		%>
  			<a class="opa-nav-brand" href="AdminCategory.do">
          		<img class="logo-home" src="<%=contextPath  %>/images/assets/<%= Common.getKeyValue("Globals.logo.filename") %>"  style=" margin-top: 0; height: 100px;">
        	</a>
  		<%
  		}
  		else
  		{
  		%>
  			<a class="opa-nav-brand" href="categoryadmin.do" >
          		<img class="logo-home" src="<%=contextPath  %>/images/assets/<%= Common.getKeyValue("Globals.logo.filename") %>"  style=" margin-top: 0; height: 100px; ">
        	</a>
  		<%
  		}
      } else {
    	  %>
    	  <a class="opa-nav-brand" href="/packageadmin" >
          		<img class="logo-home" src="<%=contextPath  %>/images/assets/<%= Common.getKeyValue("Globals.logo.filename") %>" style=" margin-top: -5px;  height: 100px;">
        	</a>
    	  <%
    	  String servletPath = request.getServletPath();
    	  String jspPath = servletPath.substring(servletPath.lastIndexOf("/"), servletPath.length());
    	  
    	  if (session.getAttribute("logdeIn") == null && !jspPath.equals("/TplAdminLogin.jsp") && !jspPath.equals("/home.jsp")) {
    		  %>
    		  <script type="text/javascript">
    		  alert("Session expired! Please login again to start a new session.");
    		  window.location.href = "/packageadmin";
    		  </script>
    		  <%
    	  }
      }
      
    %>
    </div>
    <div class="opa-nav-toggle-wrap">
      <button class="opa-nav-toggle-btn" id="opa_nav_toggle">
        <i class="fa fa-bars"></i>
      </button>
    </div>

    <div class="opa-nav-menu-wrap">
      <ul class="opa-nav-menu opa-flex">
      <%
      if (session.getAttribute("logdeIn") != null && session.getAttribute("logdeIn").toString().equals("lOgdEIn@UsEr")) {
    	  %>
        <li class="opa-nav-menu-item filled home-item">
			<%
			
			if(session.getAttribute("adminUser")!=null && session.getAttribute("adminUser").toString().equalsIgnoreCase("true"))
	  		{
	  		%>
	  		<a class="opa-nav-menu-link" href="AdminCategory.do" title="Home">
	          <!-- <i class="fa fa-home"></i> -->
	          Home
	        </a>
	  		<%
	  		}
	  		else
	  		{
	  		%>
	  		<a class="opa-nav-menu-link" href="categoryadmin.do" title="Home">
	       <!-- <i class="fa fa-home"></i> -->
	          Home
	        </a>
	  		<%
	  		}
	  		%>
        </li>
        <%
      }
        if (session.getAttribute("logdeIn") != null && session.getAttribute("logdeIn").toString().equals("lOgdEIn@UsEr")) {
        %>
        <li class="opa-nav-menu-item outlined logout-item">
			<a class="opa-nav-menu-link" href="logout.do" title="Logout">
				<!-- <i class="fa fa-sign-out"></i> -->
				Logout
			</a>
        </li>
        <%
        	} else {
		%>
		<li class="opa-nav-menu-item outlined">
			<a class="opa-nav-menu-link" href="login.do" title="Login">
				Login
			</a>
        </li>
		<%
        	} 
		%>
      </ul>
    </div>
  </div>
</div>
<script type="text/javascript">
$('#opa_nav_toggle').on('click', function() {
	var menu_wrap = $('.opa-nav-menu-wrap');
	if (menu_wrap.css("display") == "none") {
		/* menu_wrap.removeClass("slider-menu-closed"); */
		menu_wrap.css("display", "block");
		/* menu_wrap.addClass("slider-menu-open"); */
	} else {
		/* menu_wrap.removeClass("slider-menu-open"); */
		/* menu_wrap.addClass("slider-menu-closed"); */
		menu_wrap.css("display", "none");
	}
});
</script>
