<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%@ page contentType="text/html; charset=iso-8859-1" language="java" errorPage=""%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Package Admin</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" />
<link rel="stylesheet" href="styles/jquery-confirm-3.3.2.css" type="text/css"/>
<link href="./styles/style-main.css" rel="stylesheet" type="text/css" />
<link href="./styles/package-admin-styles.css" rel="stylesheet" type="text/css" />
<script src="./scripts/jquery-1.10.2.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-confirm/3.3.2/jquery-confirm.min.js"></script>
<script language="Javascript">
function validate()
    {
      var f=document.forms[0];
         var login=f.txt_login_username.value;
         var pass=f.txt_login_password.value;
         if(login=="" || pass=="")
         {
		alertBox("Error", "Please Enter UserName/Password");
		return false;
		document.forms[0].pnrnumber.focus();
         }
	}
function alertBox(altTitle, altContent) {
    $.alert({
        title: altTitle,
        content: altContent,
        theme: 'modern',
        animation: 'scale',
        buttons: {
            okBtn: {
                text: 'close',
                btnClass: 'btn-purple'
            }
        }
    });
}
</script>
<style>
.backdrop-filter-div {
	position: absolute;
    top: 0;
    bottom: 0;
    left: 0;
    right: 0;
    backdrop-filter: blur(6px);
    background-color: rgba(41, 48, 74, 0.5);		
}
</style>
</head>
<body>
<jsp:include page="/WEB-INF/package_header.jsp"></jsp:include>
<form action="UserLoginAction.do" onsubmit="return validate();" method="post">
<script>
$(document).ready(function(){
//	alert('hi');
});

</script>

<!-- <nav class="navbar navbar-dark bg-purple purple-shadow text-center">
  <a class="navbar-brand">
    <b>Welcome to Package Admin Login</b>
  </a>
</nav>-->
<div class="clear"></div>
<div class="content_page" 
style="
background-image:url('./images/assets/banner-slider.png');
background-repeat:no-repeat;
background-position: center;
background-size: cover;
height:100vh;
position: relative; 
margin-top:-50px">
	<div class="backdrop-filter-div"></div>
	<br />
	<div id="content_box" class="border_a">
		<div class="d-flex justify-content-center">
			<div class="login-card" style="box-shadow: 0px 0px 15px 0px rgba(145,145,145,1); z-index: 1">
				<div class="form-group">
					<label for="txt_login_username">Username</label>
					<strong style="visibility: hidden;"><bean:message key="login.username" /></strong>
					<input typ="text" class="opa-text-field w-100" name="txt_login_username" id="txt_login_username" styleClass="curve_3 input_medium border_a" size="18" maxlength="25" value="" style="display: initial;" />
				</div>
				<div class="form-group">
					<label for="txt_login_password">Password</label>
					<strong style="visibility: hidden;"><bean:message key="login.password" /></strong>
					<input type="password" class="opa-text-field w-100" name="txt_login_password" id="txt_login_password" styleClass="curve_3 input_medium border_a" size="18" redisplay="false" maxlength="25" value="" style="display: initial;"/>
				</div>
				<tr height="30px">
					<td colspan="2" align="center">
					<%
					if (request.getAttribute("errorMessage") != null && request.getAttribute("errorMessage").toString().equalsIgnoreCase("Invalid Credentials"))
					{
						%><span class="fnt_11 col_red">(Wrong Username/Password. Please try again)</span><%
					}
					if (request.getAttribute("errorMessage") != null && request.getAttribute("errorMessage").toString().equalsIgnoreCase("Session Expired"))
					{
						%><span class="fnt_11 col_red">(Session Expired. Please Login Again)</span><%
					}
					%>
					</td>
				</tr>
				
				<div class="row">
					<div class="col-md-6">
						<input type="submit" class="btn btn-opa-dark w-100" name="Login" value="Login">
					</div>
					<div class="col-md-6">
						<input type="reset" class="btn btn-opa-light w-100" name="Reset" value="Clear">
					</div>
				</div>
			</div>
		</div>		
	</div>

</div>
<div id="footer_body">
	<div class="footer_wrraper">
		<jsp:include page="/WEB-INF/footer.jsp"></jsp:include>
	</div>
</div>
</form>
</body>
</html>