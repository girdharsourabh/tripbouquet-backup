<%
try
{%>
<%@page import="com.dev.dto.CommissionGroupDTO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@ taglib uri="/WEB-INF/tlds/struts-bean.tld" prefix="bean"%>
<%@ taglib uri="/WEB-INF/tlds/struts-html.tld" prefix="html"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%
String url=request.getRequestURL().toString();
String path= request.getContextPath();
int length=url.lastIndexOf("/");
String finalurl=url.substring(0,length);
if(finalurl.endsWith("WEB-INF"))
{
	finalurl = finalurl.substring(0,finalurl.indexOf("/WEB-INF"));
}
if (session.getAttribute("HomeURLString")==null)
	session.removeAttribute("HomeURLString");

	session.setAttribute("HomeURLString", path);
	String homeURL = session.getAttribute("HomeURLString").toString();


String commissiongroupstring = "";
%>

<!doctype html>
<html>
<head>
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<title>OariHolidays</title>
	<script type="text/javascript">
	 	function gotoEditCommissionGroups(id,description,geebakushare)
		{
	 		window.document.updcom.discountid.value = id;
			window.document.updcom.description.value = description;
			window.document.updcom.geebakushare.value = geebakushare;
			window.document.updcom.action="editCommissionGroup.do";	
			window.document.updcom.submit();
	 	}
		
	 	function addCommission()
	 	{
	 		document.getElementById("addcommissiongroup").style="display:";
	 		document.getElementById("comgrpbtn").style="display:none;";
	 		
	 	}
	 	function addCommissionback()
	 	{
	 		document.getElementById("addcommissiongroup").style="display:none;";
	 		document.getElementById("comgrpbtn").style="display:;";
	 		
	 	}
	 	function addsubmitAction()
	 	{
	 		var commissiongrp = document.getElementById("commissiongroupstring").value.split(",");
	 		var commissiongrpadd = window.document.addcom.commissiongroupdesc.value.trim();
	 		
	 		
	 		if(commissiongrpadd=="")
	 		{
	 			alert("Commission Group Description should not be blank!!!!");
	 			window.document.addcom.commissiongroupdesc.focus();
	 			
	 			return false;
	 		}
	 		
	 		var found ="";
	 		for (i=0;i < commissiongrp.length;i++)
	 		{
	 			//alert(commissiongrp[i].trim().toLowerCase()+ ","+ commissiongrpadd.trim().toLowerCase());
	 			if(commissiongrpadd.trim().toLowerCase() == commissiongrp[i].trim().toLowerCase())
	 			{
	 				found="found";
	 				break;
	 			}
	 		}
	 		
	 		//alert(found);
	 		if(found!="")
	 		{
	 			alert("Commission Group Already Exist!!!!");
	 			document.getElementById("commissiongroupdesc").value=commissiongrpadd.trim();
	 			window.document.addcom.commissiongroupdesc.focus();
	 			return false;
	 			
	 		}
	 		else
	 		{
	 			window.document.addcom.commissiongroupdesc.value=commissiongrpadd.trim();
	 			window.document.addcom.action="addCommissionGroup.do";	
	 			window.document.addcom.submit();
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
				<form name="updcom" method = "post" >
					<input type="hidden" name="discountid" id="discountid" value="" />
					<input type="hidden" name="description" id="description" value="" />
					<input type="hidden" name="geebakushare" id="geebakushare" value="0" />
					
					<h5 align="center">Commission Group Details</h5>

					<table class="datatable table table-bordered table-striped">
						<thead>
							<tr  style="background-color:#666666; color:#ffffff">
								<th style="height:45px;line-height:45px;">Sr. No.</th>
								<th style="height:45px;line-height:45px;">Commission Group ID</th>
								<th style="height:45px;line-height:45px;">Group Description</th>
								<th style="height:45px;line-height:45px;">Class</th>
								<th style="height:45px;line-height:45px;">Company Share</th>
								<th></th>
							</tr>
						</thead>
						
						<%
						ArrayList<CommissionGroupDTO> dtoarr =(ArrayList<CommissionGroupDTO>) session.getAttribute("commissionGroups") ;

						
						for (int i = 0; i < dtoarr.size(); i++) {
							CommissionGroupDTO dist = dtoarr.get(i);
							
							if(!commissiongroupstring.equalsIgnoreCase(""))
								commissiongroupstring+=",";
							commissiongroupstring+=dist.getDescription();
						%>
							<tr>
								<td><%= (i+1) %></th>
								<td><%= dist.getDiscount_id() %></td>
								<td><%= dist.getDescription() %></td>
								<td><%= dist.getUser_class()%></td>
								<td><%= dist.getVariable_commission_retain() %></td>
								<td><a href="#" class="btn btn-primary" onclick="gotoEditCommissionGroups('<%= dist.getDiscount_id() %>','<%= dist.getDescription() %>','<%= dist.getVariable_commission_retain() %>')">Edit</a></td>
							</tr>
						<%
						}
						%>
					</table>
				</form>

			</div>
			<input type="hidden" id="commissiongroupstring" value="<%= commissiongroupstring %>"/>	
  			<div class="row">
				<div class="col-md-3"></div>
				<div class="col-md-6">
					
					<br/>
					<a id="comgrpbtn" href="#" class="btn btn-primary" onclick="addCommission()">Add Commission Group</a>
					<br/><br/>
					<div id="addcommissiongroup" style="display:none;">
						<form name="addcom" method="post">
							<input type="hidden" name="addupdate" value="add" />				
							
							<input type="hidden" name="commissiongroupid" value="" />				
							<table class="datatable table table-bordered table-striped" >
								<tr>
									<td colspan="3">
										<h5 align="center">Add Commission Group</h5>
									</td>
								</tr>
								<tr>
									<td align="center">Commission Group Description</td>
									<td align="center">:</td>
									<td align="left" valign="middle" >
										<input type="text" name="commissiongroupdesc" id="commissiongroupdesc" value="" />
									</td>
								</tr>
								<tr>
									<td align="center">Company Share </td>
									<td align="center">:</td>
									<td align="left" valign="middle" >
										<input type="text" name="geebakushare" id="geebakushare" value="0" />
									</td>
								</tr>
								<tr>
									<td colspan="3" align="center">
										<input type="button" class="btn btn-primary"
												value="Add Commission Group"
												onclick="javascript:addsubmitAction()" />
												
												<input type="button" class="btn btn-primary"
												value="Back"
												onclick="javascript:addCommissionback()" />
									
									</td>
								</tr>				
							</table>
						</form>
					</div>
				</div>
  			
				<div class="col-md-3">
				</div>
  			</div>
  			
  			
  		</div>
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