<%@page import="com.dev.admin.actions.Common"%>
<div class="opa-nav" id="opa_navbar">
  <div class="container-fluid opa-flex">
    <div class="opa-nav-brand-wrap">
      <a class="opa-nav-brand" href="">
          <img class="logo-home" src="./images/assets/<%= Common.getKeyValue("Globals.logo.filename") %>"  height="50px">
      </a>
    </div>
    <div class="opa-nav-toggle-wrap">
      <button class="opa-nav-toggle-btn" id="opa_nav_toggle">
        <i class="fa fa-bars"></i>
      </button>
    </div>

    <div class="opa-nav-menu-wrap">
      <ul class="opa-nav-menu opa-flex">
        <li class="opa-nav-menu-item home-item">
			<a class="opa-nav-menu-link" href="login.do" title="Home">
	         <!--  <i class="fa fa-home"></i> -->
	         Home
	        </a>
        </li>
        <li class="opa-nav-menu-item logout-item">
          <a class="opa-nav-menu-link" href="login.do" title="Login">
            <!-- 	<i class="fa fa-sign-in"></i> -->
            Logout
          </a>
        </li>
      </ul>
    </div>
  </div>
</div>
