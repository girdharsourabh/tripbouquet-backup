<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<!-- <link href="styles/tabs.css" rel="stylesheet" type="text/css"> -->


<%@ page contentType="text/html; charset=iso-8859-1" language="java"
	import="java.sql.*" errorPage=""%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html:html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Package Admin</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" />
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css" />
<script type="text/javascript" src="scripts/jquery-1.10.2.min.js"></script>
<style type="text/css" media="screen">@import "styles/style-main.css";</style>
<link href="./styles/package-admin-styles.css" rel="stylesheet" type="text/css" />
<link rel="shortcut icon" href="favicon.ico?" type="image/x-icon" />
<style type="text/css">
.content_page {
	padding:20px;
}

.welcome-text {
	padding: 0 50px 0 50px ;
}

.action-wrap {
	margin:40px 0 60px 0;
}

#opa_navbar {
	background-color:rgba(255, 255, 255, 0.3);
	border-bottom:none !important;
}

.opa-nav .opa-nav-menu-wrap .opa-nav-menu-item.outlined {
	background:none;
	color:#FFB270;
}

.opa-nav .opa-nav-menu-wrap .opa-nav-menu-item.outlined .opa-nav-menu-link, 
.opa-nav .opa-nav-menu-wrap .opa-nav-menu-item.outlined:hover .opa-nav-menu-link {
	color:#000000;
}

.btn.btn-opa-dark {
	background: none;
	color:#000000;
	border-radius: 25px;
}

.btn.btn-opa-dark:hover {
	background:#FFB270;
	color:#000000;
}
</style>
</head>

<body
style="
background-image:url('https://www.indianyatri.com/images/assets/banner-one.png');
background-repeat:no-repeat;
background-position: center;
background-size: cover;"
>
<jsp:include page="/WEB-INF/package_header.jsp"></jsp:include>
<form id="form1" name="form1" method="post" action="">
<div class="clear"></div>
<div class="content_page" style="background-color:rgba(255, 255, 255, 0.3); margin-top:-20px; min-height:90vh"><br />
	<div id="content_box" class="border_a">
		
		<div class="row">
			<div class="col-lg-3"></div>
			<div class="col-lg-6 text-center">
				<div class="welcome-text">
					<h2 class="fnt_30">Welcome to Travlogy Entry Package Login</h2>
				</div>
				<div class="action-wrap">
					<a class="btn btn-opa-dark" style="text-decoration:none;" href="login.do">Click here to Login</a>
				</div>
			</div>
			<div class="col-lg-3"></div>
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
</html:html>