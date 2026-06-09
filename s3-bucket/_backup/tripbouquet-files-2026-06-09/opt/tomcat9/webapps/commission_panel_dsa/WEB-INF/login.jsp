<%
try
{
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
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean"%>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html"%>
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
	           	var partner_ID=f.partnerID.value;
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
	               if(partner_ID=="")
	               {
					alert(" User partnerID cannot be blank");					
					document.loginfrm.partnerID.focus();
					return false;
	               }
	              return true; 
			}
			
			
			
			function submitform()
			{
				if(validate())
				{
					document.loginfrm.action = "logins.do";
					document.loginfrm.submit();
				}
			}
		</script>
		
		<link rel="stylesheet" href="./css/bootstrap.css">
		<link rel="stylesheet" href="./css/bootstrap-theme.min.css">
		<link rel="stylesheet" href="./css/owl.carousel.min.css">
		<link rel="stylesheet" href="./css/owl.theme.default.min.css">
		<link rel="stylesheet" href="./css/font-awesome.min.css">
		<link rel="stylesheet" href="./css/style-19.css">
		
	</head>
	<body>
		<header>
			<div class="login-top">
				<div class="container">
					<header>
						<jsp:include page="/WEB-INF/include-styles.jsp"/>
						<jsp:include page="/WEB-INF/header.jsp"/>
					</header>
				</div>
			</div>
		</header>
	
		<div class="container">
			<section>
				<%
				boolean searchFromMobile = false;
				if(request.getHeader("User-Agent").indexOf("Mobile") != -1) {
				    searchFromMobile = true;
				} else {
					  searchFromMobile= false;
				}
			   	if(searchFromMobile)
			   	{
			   	%>
			   		<div class="row">
			   			<div class="col-md-12">
			   				&nbsp;
			   			</div>
			   		</div>
			   	<%	
			   	}
				%>
				<div class="row">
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
							    <div>
							      	<label>PartnerID</label><br/>
							      	<input class="form-control" id="partnerID" placeholder="partnerID" type="text"
									 value="" maxlength="255" name="partnerID" />
							    </div>
							    <div class="form-group">
							    	<br/>
							    	<button class="btn btn-primary" onclick="submitform()" type="button" name="Login">Login</button> 
						    		<button class="btn btn-primary" onclick="window.close();" type="button" name="Close">Close</button> 
							    </div>
							</div>
						</form>
					</div>
					<div class="col-md-4">
					</div>
					
				</div>
			</section>
		</div>
		<footer class="footer-box">
			<jsp:include page="/WEB-INF/footer.jsp"/>
			<jsp:include page="/WEB-INF/include-scripts.jsp"/>
		</footer>
	</body>
</html>

<%
}
catch(Exception t)
{
	t.printStackTrace();
}
%>