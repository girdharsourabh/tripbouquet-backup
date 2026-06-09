<%@ page language="java" pageEncoding="ISO-8859-1"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.dev.dbutil.Common,java.net.*,java.io.*"%>
<%
	String demoHeader = "";
	String demoFooter = "";
	if (request.getParameter("header") != null) {
		demoHeader = request.getParameter("header").toString();
	}
	if (request.getParameter("footer") != null) {
		demoFooter = request.getParameter("footer").toString();
	}
	String redirect_url = "index.do";
	//if ("Y".equalsIgnoreCase(session.getAttribute("psa_module").toString())) {
		//redirect_url = "corporateflight.do";
	//}
	//Common.getKeyValue("");
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html:html lang="true">

<body>
	<table border="0" width="100%" id="table1" align="center"
		cellspacing="0" cellpadding="0">
		<tr>
			<td height="20">
				<%
					try {
						URL header = new URL(demoHeader);
						header.openConnection();
						BufferedReader in = new BufferedReader(new InputStreamReader(header.openStream()));
						String inputLine;
						while ((inputLine = in.readLine()) != null) {
							inputLine = inputLine.trim();
							inputLine = inputLine + "\n";
							out.println(inputLine);
						}
						in.close();
					} catch (Exception e) {
						e.printStackTrace();
					} finally {

					}
				%>
			</td>
		</tr>
		<tr>
			<td height="20">
			</td>
		</tr>
		<tr>
			<td>
				<table width="100%" align="left" border="0" cellpadding=0
					cellspacing=0>
					<tr align="center">
						<A>Body</A>
					</tr>
				</table>
			</td>
		</tr>
		<tr>
			<td height="20">
				<%
					try {
						URL header = new URL(demoFooter);
						header.openConnection();
						BufferedReader in = new BufferedReader(new InputStreamReader(header.openStream()));
						String inputLine;
						while ((inputLine = in.readLine()) != null) {
							inputLine = inputLine.trim();
							inputLine = inputLine + "\n";
							out.println(inputLine);
						}
						in.close();
					} catch (Exception e) {
						e.printStackTrace();
					} finally {

					}
				%>
			</td>
		</tr>

		<tr>
			<td bgcolor="#990000" height="1"></td>
		</tr>
	</table>
</body>
</html:html>
