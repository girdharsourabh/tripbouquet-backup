<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title><title><bean:message key="title.welcome" /></title></title>
<link href="styles/indoflights.css" rel="stylesheet" type="text/css">
<style type="text/css">
<!--
.style1 {
	color: #b90000
}
-->
</style>
</head>

<body>
<table width="780" border="0" align="center" cellpadding="0"
	cellspacing="0">
	<tr>
		<td><a href="index.do" class="indo"><bean:message
			key="noaccess.page.indexlink" /><span class="flights"></span></a></td>
	</tr>
	<tr>
		<td height="18"></td>
	</tr>
</table>
<table width="780" cellspacing="0" cellpadding="0" align="center">
	<tr>

		<td width="90%" height="30" class="linebottom">&nbsp;</td>
	</tr>
	<tr>
		<td colspan="2" class="linelrb">
		<table cellspacing="0" cellpadding="10" width="100%" bgcolor="#EFF3F7">
			<tr>
				<td>
				<table cellspacing="0" cellpadding="0" width="100%">
					<tr>
						<td height="5" colspan="2"></td>
					</tr>

					<tr>
						<td colspan="2" bgcolor="#F7FBFF">
						<table border="0" cellspacing="0" cellpadding="0" width="95%"
							align="center">
							<tr>
								<td class="bodytxt"><br>
								<span class="errorMessage"><font color="red"><bean:message
									key="noaccess.page.sorry" /></font></span><br>
								<br>
								<SPAN CssClass="textnormal"> <SPAN class=textnormal
									id=HtmlPlaceholderControl1> <font color="red"><bean:message
									key="noaccess.page.noaccess" /> </font> </SPAN> </SPAN> <br>
								<br>
								<br>
								<bean:message key="error.page.click" /> <a href="index.do"><bean:message
									key="error.page.here" /></a> <bean:message key="error.page.label" /><br>
								<br>
								</td>
							</tr>
						</table>
						</td>
					</tr>
				</table>
				</td>
			</tr>
		</table>
		</td>
	</tr>
</table>
<table align="center">
	<tr>
		<td class="copyright"></td>
	</tr>
</table>
</body>
</html>
