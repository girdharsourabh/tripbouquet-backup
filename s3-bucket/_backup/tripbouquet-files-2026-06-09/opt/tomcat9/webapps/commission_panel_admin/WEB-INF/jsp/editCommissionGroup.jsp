<%@page import="com.dev.dbutil.Common"%>
<%@page import="org.apache.log4j.Logger"%>
<%@ page import="java.util.Date,java.text.*"%>
<%@ page import="java.util.ArrayList,com.dev.action.DsaBO"%>

<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>

<%
try
{
//System.out.println("previousComm " + request.getParameter("previousComm"));
		//ArrayList carrier = new ArrayList();
		//ArrayList airport = new ArrayList();request.getParameter("partnerID")
		
		Logger logs =Common.getLog("/log4j.xml", "DSAnWhiteLable");

		
		
		String discountid= request.getParameter("discountid").toString();
		String description= request.getParameter("description").toString();
		String geebakucommission= request.getParameter("geebakushare").toString();
		
		
	%>

<!doctype html>
<html>
<head>
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<title>OariHolidays</title>
	<script type="text/javascript">
	function submitAction(){
		window.document.updcom.action="updateCommissionGroup.do";	
		window.document.updcom.submit();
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
			
  		
		<form name="updcom" method="post">
			
			<h5 align="center">Modify Commission Group <%= description %></h5>
			<input type="hidden" name="commissiongroupid" value="<%= discountid %>" />				
			<input type="hidden" name="commissiongroupdesc" value="<%= description %>" />
			<input type="hidden" name="addupdate" value="update" />				
							
			<div class="row">
				<div class="col-md-12">
					<table class="datatable table table-bordered table-striped" >
						
						<tr>
							<td align="center">Commission Group ID</td>
							<td align="center">:</td>
							<td align="left" valign="middle" >
								<%= discountid %>
							</td>
						</tr>
				
						<tr>
							<td align="center">Commission Group Description</td>
							<td align="center">:</td>
							<td align="left" valign="middle" >
								<%= description %>
							</td>
						</tr>

						<tr>
							<td align="center">Company Share </td>
							<td align="center">:</td>
							<td align="left" valign="middle" >
								<input type="text" name="geebakushare" id="geebakushare" value="<%=geebakucommission%>" />
							</td>
						</tr>
						
					</table>
					
					
				</div>
	  		</div>
			<div class="row">
				<div class="col-md-4">
				
				</div>
				<div class="col-md-4">
					<table class="datatable table table-bordered table-striped" class="style1">	
						<tr>
							<td>
								<input type="button" class="btn btn-primary"
									value="Update"
									onclick="javascript:submitAction()" />
							</td>
							<td>
								<input type="button" class="btn btn-primary"
									value="Back"
									onclick="javascript:history.go(-1)" />
							</td>
						</tr>
					</table>
				
				</div>
				
				<div class="col-md-4"></div>
			</div>	  										
			
		</form>
	</div>
</main>
<div class="">
	<footer class="footer-box">
		<jsp:include page="/WEB-INF/footer.jsp"/>
		<jsp:include page="/WEB-INF/include-scripts.jsp"/>
	</footer>
</div>
</body>
</html>

<%
}
catch(Exception t)
		{
	t.printStackTrace();
		}
%>