<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%
	try {
%>
<html>
	<head>

		<style type="text/css">
</style>
	</head>

	<body>
		<table width="780" border="0" align="center" cellpadding="0"
			cellspacing="0">

			<tr>
				<td height="18"></td>
			</tr>
		</table>
		<table width="780" cellspacing="0" cellpadding="0" align="center">

			<tr>
				<td colspan="2" class="linelrb">
					<table cellspacing="0" cellpadding="10" width="100%"
						bgcolor="#EFF3F7">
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
													<td class="bodytxt">

														<SPAN Class="font1"></SPAN>
														<br>
														<br>
														<br>
														
														<%
															try {
														%>

														<table width="780" border="0" align="center"
															cellpadding="0" cellspacing="0">

															<tr>
																<td height="18"></td>
															</tr>
														</table>
														<table width="780" cellspacing="0" cellpadding="0"
															align="center">

															<tr>
																<td colspan="2" class="linelrb">
																	<table cellspacing="0" cellpadding="10" width="100%"
																		bgcolor="#EFF3F7">
																		<tr>
																			<td>
																				<table cellspacing="0" cellpadding="0" width="100%">
																					<tr>
																						<td height="5" colspan="2"></td>
																					</tr>
																					<tr>
																						<td colspan="2" bgcolor="#F7FBFF">
																							<table border="0" cellspacing="0" cellpadding="0"
																								width="95%" align="center">
																								<tr>
																									<td class="bodytxt">

																										<SPAN Class="font1">The page you have
																											requested can not be displayed due to
																											Session has Expired.</SPAN>
																										<br>
																										<br>
																										<br>
																										Click
																										<a href="login.jsp">here</a>

																										to go to Login page.
																										<br>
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

														<%
															} catch (Exception e) {
																	e.printStackTrace();
																}
														%>

														<br>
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
	</body>
</html>
<%
	} catch (Exception e) {
		e.printStackTrace();
	}
%>
