<nav class="navbar navbar-expand-lg navbar-light bg-light">
  <a class="navbar-brand" href="#">Navbar w/ text</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarText" aria-controls="navbarText" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>
  <div class="collapse navbar-collapse" id="navbarText">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item active">
        <a class="nav-link" href="#">Home <span class="sr-only">(current)</span></a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#">Features</a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#">Pricing</a>
      </li>
    </ul>
    <span class="navbar-text">
      Navbar text with an inline element
    </span>
  </div>
</nav>
<div class="inner-header-0">
	<div class="nav-box">
		<div class="wrapper clear-after">
		<%
		if(session.getAttribute("adminUser")!=null && session.getAttribute("adminUser").toString().equalsIgnoreCase("true"))
		{
		%>
			<a href="AdminCategory.do" >Welcome</a>
		<%
		}
		else
		{
		%>
			<a href="categoryadmin.do" ><img class="logo-home" src="images/logo.gif"  height="60px"></a>
		<%
		}
		%>
	    </div>
	</div>
</div>

<div align="center">
	<a href="logout.do"><h3><strong>Logout</strong></h3></a>
</div>
