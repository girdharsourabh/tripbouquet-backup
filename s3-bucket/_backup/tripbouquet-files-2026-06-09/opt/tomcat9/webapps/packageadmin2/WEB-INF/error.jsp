<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title>:: Phoenix Voyages ::</title>
</head>
<body>
<table width="780" cellspacing="0" cellpadding="0" align="center">
	<tr>
		<td width="10%" height="30" class="linetlr">Error</td>
	</tr>
	<tr>
		<td>
			<span><bean:message key="error.page.message1" /></span><br/><br/>
			<span id=HtmlPlaceholderControl1><bean:message key="error.page.message2" /></span><br/><br/>
			<bean:message key="error.page.click" />
				<a href="login.do"><bean:message key="error.page.here" /></a><br/><br/>
			<bean:message key="error.page.label" />
		</td>
	</tr>
</table>
</body>
</html>
