<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean"%>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html"%>
<%
	String url=request.getRequestURL().toString();
	int length=url.lastIndexOf("/");
	String finalurl=url.substring(0,length);
	if(finalurl.endsWith("WEB-INF"))
	{
		finalurl = finalurl.substring(0,finalurl.indexOf("/WEB-INF"));
	}
	if (session.getAttribute("HomeURLString")==null)
		session.removeAttribute("HomeURLString");
	
	session.setAttribute("HomeURLString", finalurl);

%>

<!doctype html>
<html>
<head>
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<title>OariHolidays</title>
	<script language="Javascript">
		function validate()
		{
			var f=document.loginfrm;
			var username=f.username.value;
           	var pwd=f.password.value;
           
			if(username=="")
               {
				alert(" User Name cannot be blank");					
				document.loginfrm.username.focus();
				return false;
               }
               if(pwd=="")
               {
				alert(" User Pin cannot be blank");					
				document.loginfrm.password.focus();
				return false;
               }
              
              return true; 
		}
		
		
		
		function submitform()
		{
			if(validate())
			{
				document.loginfrm.action = "login.do";
				document.loginfrm.submit();
			}
		}
	</script>
</head>
<body>
<div class="container">
	<header>
		<jsp:include page="/WEB-INF/include-styles.jsp"/>
		<jsp:include page="/WEB-INF/header.jsp"/>
	</header>
</div>
<main>
	<div class="container">
  		<div class="row">
  			<div class="col-md-12">
  				<div class="col-md-4">
					</div>
					<div class="col-md-4 login-box-bg" align="left">
						
						<form name="loginfrm" method="post">
							<h1 class="login">Login</h1>
							<hr/>
							<div class="pr-15">
								<div class="form-group">
							      	<label for="user-name">User Name</label><br/>
									<input class="form-control" id="username" placeholder="username" type="text" 
									value="" maxlength="255" name="username" />
								</div>
							    <div class="form-group">
							      	<label for="password">Password</label><br/>
									<input class="form-control" id="password" placeholder="password" type="password"
									 value="" maxlength="255" name="password" />
						       </div>
							    <div class="form-group">
							    	<br/>
							    	<button class="btn btn-primary" onclick="submitform()" type="submit" name="Login">Login</button> 
						    		<button class="btn btn-primary" onclick="window.close();" type="button" name="Close">Close</button> 
							    </div>
							</div>
						</form>
					</div>
					<div class="col-md-4">
					</div>
  			</div>
  		</div>
	</div>
</main>
<script>
	document.loginfrm.username.focus();
</script>
<div class="">
	<footer class="footer-box">
		<jsp:include page="/WEB-INF/footer.jsp"/>
		<jsp:include page="/WEB-INF/include-scripts.jsp"/>
	</footer>
</div>
</body>
</html>