<%@ page language="java" pageEncoding="ISO-8859-1"%>
<%@ taglib uri="/WEB-INF/tlds/struts-bean.tld" prefix="bean"%>
<%@ taglib uri="/WEB-INF/tlds/struts-html.tld" prefix="html"%>
<html>
	<style type="text/css">
.style1 {
	BORDER-RIGHT: #000000 1px solid;
	BORDER-TOP: #000000 1px solid;
	BORDER-LEFT: #000000 1px solid;
	BORDER-BOTTOM: #000000 1px solid;
	background-color: silver;
	font-family: cursive;
	font-size: 15px;
	vertical-align: baseline;
}

.ft9 {
	font-family: cursive;
	font-size: 18px;
	border-bottom-style: groove;
	content: open-quote;
}

.tab {
	font-family: cursive;
	font-size: 18px;
	font: bolder;
	color: gray;
}
</style>
	<body>
		<html:form action="/login" focus="username">
			<table width="1003" border="0" cellspacing="0" cellpadding="0" align="center">
				<tr align="center">
					<td>
						<jsp:include page="/WEB-INF/header.jsp" />
					</td>
				</tr>
				<tr>
					<td>
						<table align="center" cellpadding="0" cellspacing="1" border="0">

							<tr height="100" align="center">
								<td><input type="hidden" name="partnerType" id="partnerType" /></td>
							</tr>
							
							<tr align="center">
								<td>
									<table align="center" class="style1" cellspacing="5" border="0"
										width="400" height="200">
									
										<tr>
											<td align="center">
												Username
											</td>
											<td align="center">
												:
											</td>
											<td align="left" valign="baseline">
												<html:text property="username" />
												<html:errors property="username" />
											</td>
										</tr>
										<tr>
											<td align="center">
												Password
											</td>
											<td align="center">
												:
											</td>
											<td align="left" valign="baseline">
												<html:password property="password" />
												<html:errors property="password" />
											</td>
										</tr>
										<tr>
											<td align="center">
												<html:submit styleClass="tab"
													style="background-image: url('image/heading.bmp');" />
											</td>
											<td />
											<td align="center">
												<html:button styleClass="tab" onclick="window.close();"
													property="close" value="Close"
													style="background-image: url('image/heading.bmp');" />
											</td>
										<tr>
										
										<tr>
											<td class="tab">
												Powered By
											</td>
											<td colspan="2" class="tab" align="center"
												style="background-image: url('image/logo.gif'); height: 50px; width: 50px; background-repeat: no-repeat" />
										</tr>
									</table>
								</td>
							</tr>

						</table>
					</td>
				</tr>
				<tr height="100"><td></td></tr>
				<tr>
					<td>
						<jsp:include page="/WEB-INF/footer.jsp" />
					</td>
				</tr>
			</table>
		</html:form>
	</body>
</html>

