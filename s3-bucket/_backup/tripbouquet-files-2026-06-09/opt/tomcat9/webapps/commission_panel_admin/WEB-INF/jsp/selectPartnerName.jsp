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
System.out.println(request.getAttribute("partnerType"));
String partnerType =  request.getAttribute("partnerType") != null ? request.getAttribute("partnerType").toString() : "ap";
String function = request.getAttribute("function") != null ? request.getAttribute("function").toString() : "commDetails";
//System.out.println("partnerType " + partnerType);
String dsachecked ="";
String psachecked = "";
String wlchecked = "";


String commissionchecked = "";
String discountchecked = "";
if(function.equalsIgnoreCase("commDetails")){
	commissionchecked = "checked='checked'";
}

if(function.equalsIgnoreCase("discDetails")){
	discountchecked = "checked='checked'";
}



if(partnerType.equalsIgnoreCase("ap"))
	psachecked = "selected";
else if (partnerType.equalsIgnoreCase("dsa"))
	dsachecked = "selected";
else
	wlchecked = "selected";

String w_date4 =session.getAttribute("currentDate").toString();


%>

<!doctype html>
<html>
<head>
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<title>OariHolidays</title>
	<script type="text/javascript">
	function submitAction()
	{
		document.getElementById("search-to-date").value = document.forms[0].from.value;
		var serOp = document.getElementById("service").value;
		if("flight" == serOp)
		{
			document.forms[0].action = "selectPartnerName.do";
			document.forms[0].submit();
		}
		else if("hotel" == serOp)
		{
			//alert("Hotel");
			document.forms[0].action = "hotelfromlist.do";
			document.forms[0].submit();
		}
		else if("mobrec" == serOp)
		{
			document.forms[0].action = "mobilerechargefromlist.do";
			document.forms[0].submit();
		}
		else if("themePark" == serOp)
		{
			document.forms[0].action = "imagicafromlist.do";
			document.forms[0].submit();
		}
		else if("bus" == serOp)
		{
			document.forms[0].action = "busfromlist.do";
			document.forms[0].submit();
		}
		if("car" == serOp)
		{
			document.forms[0].action = "carformlist.do";
			document.forms[0].submit();
		}
		else
		{
		
		}
	
	}
	function setPartnerType(partnerType){
		if(partnerType=='wl')
			document.forms[0].partnerType.selectedIndex =1;
		else if(partnerType=='ap')
			document.forms[0].partnerType.selectedIndex =2; 
		//document.forms[0].partnerType[document.forms[0].partnerType.selectedIndex].value=partnerType;
 	}
 	
	function changePartner(partnerType)
	{	
		window.document.forms[0].action="login.do";	
		window.document.forms[0].submit();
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
  				<div class="col-md-3">
					</div>
					<div class="col-md-6 login-box-bg">
						<html:form action="/selectPartnerName" focus="0">
							<input type="hidden" name="carrierParam" id="carrierParam" value="all" />
							<h5 align="center">Commission Details</h5>
							<table class="datatable table table-bordered table-striped">
								<tr style="display:none;">
									<td colspan="3" align="center">
										
										Commission Details
										<input <%=commissionchecked %> type="radio" name="function"
											value="commDetails" onclick="hideDetails(this.value)"/>
										&nbsp;&nbsp;&nbsp;	
											
										Discount Details
										<input <%=discountchecked %> type="radio" name="function" 
										value="discDetails" 
										onclick="hideDetails(this.value)"/>
									</td>
								</tr>		
								<tr>
									<td align="center">Select PartnerType</td>
									<td align="center">:</td>
									<td align="left" valign="middle" >
										<select name="partnerType" class="form-control" onchange="changePartner(this.value)">
											
											<%-- <option value="wl" <%= wlchecked %>>---WhiteLable Partner---</option>--%>
											<option value="ap" <%= psachecked %>>---Company Partner---</option>
											<option value="dsa" <%= dsachecked %>>---DSA Partner---</option>
										</select>
									</td>
								</tr>
								<tr>
									<td align="center">
										Select PartnerName
									</td>
									<td align="center">
										:
									</td>
									<td align="left" valign="middle">
										<html:select styleClass="form-control" property="partnerID">
											<!-- <html:option value="all">---All Partner---</html:option>-->
											<html:options collection="partnerNames" property="code"
												labelProperty="name" />
										</html:select>
									</td>
								</tr>										
								<tr>
									<td align="center">
										Select ActivateStatus
									</td>
									<td align="center">
										:
									</td>
									<td align="left" valign="middle">
										<html:select styleClass="form-control" property="activateStatus">
											<html:option value="All">---All---</html:option>
											<html:option value="E">---Entry---</html:option>
											<html:option value="W">---Waiting---</html:option>
											<html:option value="A">---Approved---</html:option>
											<html:option value="C">---App n Copy---</html:option>
											<html:option value="R">---Rejected---</html:option>
										</html:select>
									</td>
								</tr>
								<tr style="display: none">
									<td align="center">
										Services
									</td>
									<td align="center">
										:
									</td>
									<td align="left" valign="middle">
										<select name="service" class="form-control" id="service">
											<option value="flight">---Flight---</option>
											<!--  <option value="hotel">---Hotel---</option>
											<option value="car">---Car---</option>
											<option value="bus">---Bus---</option>
											<option value="train">---Train---</option>
											<option value="mobrec">---Mobile Recharge---</option>
											<option value="themePark">---Theme Park---</option> -->
										</select>
									</td>
								</tr>
								<tr>
									<td height="35" align="center" class="text02">
										Date
									</td>
									<td height="35" align="center" class="text02">
										:
									</td>
									<td height="35" align="left">
										<input type="hidden" size="15" name="to" id="search-to-date" />
										<input class="form-control" size="15" type="text" name="from"
											id="search-from-date" value="<%= w_date4 %>" data-date-format="yyyy-MM-dd" />
										
									</td>

								</tr>
										
								<tr>
									<td colspan="3" align="center">
										
										<input type="hidden" name="activateStatus" id="activateStatus" value="All" />
										<button class="btn btn-primary" onclick="submitAction()" type="button" name="Submit">Submit</button>
										<button class="btn btn-primary" onclick="window.close();" type="button" name="Close">Close</button> 
							  
									</td>
								<tr>
								
							</table>
						</html:form>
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