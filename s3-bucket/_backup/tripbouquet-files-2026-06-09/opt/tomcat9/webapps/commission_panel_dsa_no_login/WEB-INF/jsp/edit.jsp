
<%
try{
%>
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
	
	String partnerID = request.getAttribute("partnerID") != null ? request.getAttribute("partnerID")
			.toString() : "";
	//String partnerType = request.getAttribute("partnerType") != null ? request.getAttribute("partnerType")
	//.toString() : "";
	///	String function = request.getAttribute("function") != null ? request.getAttribute("function")
	//.toString() : "";
	String domInter = request.getAttribute("domInter") != null ? request.getAttribute("domInter")
			.toString() : "D";
	String discountType = request.getAttribute("discountType") != null ? request.getAttribute(
			"discountType").toString() : "Platinum";
	String from = request.getAttribute("from") != null ? request.getAttribute("from").toString() : "";
	String to = request.getAttribute("to") != null ? request.getAttribute("to").toString() : "";
	String activateStatus = request.getAttribute("activateStatus") != null ? request.getAttribute(
			"activateStatus").toString() : "All";
	String username = session.getAttribute("username").toString();
	ArrayList commDiscArrayList = request.getAttribute("commDiscArrayList") != null ? (ArrayList) request
			.getAttribute("commDiscArrayList") : null;
	String currency = "Rs";
	
	
	
%>
<!doctype html>
<html>
<head>
<meta name="viewport"
	content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
<title>OariHolidays</title>


<script type="text/javascript">
			function gotoEditPartnerComm(id,carrier,origin,destination,validfrom,validto,startDate,endDate,startTime,
			endTime,percent,actual,amount,flightNum, flightNumFrom, flightNumTo, classType, discountOn,classException,
			originException,destinationException,correspondingId,statusFlag, remark,previousComm,partnerToEdit,
			commissiontype,variable_commission,our_commission)
			{
				//alert("id = "+id);
				//alert("correspondingId = "+correspondingId);
				//alert("previousComm = "+previousComm);
				document.getElementById("id").value = id;
				document.getElementById("carrier").value = carrier;
				document.getElementById("origin").value =origin ;
				document.getElementById("destination").value =destination ;
				document.getElementById("validfrom").value =validfrom ;
				document.getElementById("validto").value =validto ;
				document.getElementById("startDate").value =startDate ;
				document.getElementById("endDate").value =endDate ;
				document.getElementById("startTime").value =startTime ;
				document.getElementById("endTime").value =endTime ;
				document.getElementById("percent").value =percent ;
				document.getElementById("actual").value =actual ;
				document.getElementById("amount").value =amount ;
				//alert(flightNum);
				document.getElementById("flightNum").value =flightNum ;
				document.getElementById("flightNumFrom").value =flightNumFrom ;
				document.getElementById("flightNumTo").value =flightNumTo ;
				document.getElementById("classType").value =classType ;
				//alert(classType);
				document.getElementById("discountOn").value =discountOn;
				
				document.getElementById("classException").value =classException ;
				document.getElementById("originException").value =originException ;
				document.getElementById("destinationException").value =destinationException;
				document.getElementById("correspondingId").value =correspondingId;
				document.getElementById("status").value =statusFlag;
				document.getElementById("remark").value =remark;
				document.getElementById("previousComm").value =previousComm;
				document.getElementById("partnerToEdit").value = partnerToEdit;
				
				document.getElementById("commissiontype").value = commissiontype;
				document.getElementById("dsa_share").value = variable_commission;
				document.getElementById("our_share").value = our_commission;
				
				window.document.forms[0].action="edit.do";	
				window.document.forms[0].submit();
		 	}
		 	
		 	function submitAction(){
		 		//alert('sub');
		 		document.getElementById("to").value = document.getElementById("from").value;
		 		window.document.forms[0].action="selectPartnerName.do";	
				window.document.forms[0].submit();
		 	}
		 	function hideDetails(activateStatus,partnerID)
			{	
				document.getElementById("activateStatus").value=activateStatus;
				document.getElementById("discountTypeId").style.display="";
				document.getElementById("discountTypeId").style.visibility="";
				
			}
		</script>
		<style type="text/css">
			body{
				font-style: "Roboto", "Helvetica", "Arial", sans-serif !important;
			}
			table {
		    	border-spacing: 0;
			}
			th{
				border: 1px solid #666666;
		
			} 
			td {
			    border: 1px solid #cccccc;
			    padding: 0.5em 1em;
			    font-style: "Roboto", "Helvetica", "Arial", sans-serif !important;
			}
			thead tr:first-child th:first-child {
			    border-radius: 0.6em 0 0 0;
			}
			thead tr:first-child th:last-child {
			    border-radius: 0 0.6em 0 0;
			}
			tbody tr:last-child td:first-child {
			    border-radius: 0 0 0 0.6em;
			}
			tbody tr:last-child td:last-child {
			    border-radius: 0 0 0.6em 0;
			}
				
			.table-bordered {
	    		 border: 0px solid transparent !important;; 
			}
			.table-bordered > thead > tr > th {
			    border: 1px solid #cccccc !important;;
			}
			thead:first-child > tr:first-child > th{
				border-left: 0px;
				border-right: 0px;
			}
		</style>

</head>
<body onload="hideDetails('<%=activateStatus%>','<%=partnerID%>');">
	<div class="container">
		<header>
			<jsp:include page="/WEB-INF/include-styles.jsp" />
			<jsp:include page="/WEB-INF/header.jsp" />
		</header>
	</div>
	<main>
		<div class="container">
			<html:form action="/selectPartnerName">
				<input type="hidden" name="commissiontype" id="commissiontype"
					value="" />
				<input type="hidden" name="dsa_share" id="dsa_share" value="" />
				<input type="hidden" name="our_share" id="our_share" value="" />

				<input type="hidden" name="id" id="id" value="" />
				<input type="hidden" name="carrier" id="carrier" value="" />
				<input type="hidden" name="origin" id="origin" value="" />
				<input type="hidden" name="destination" id="destination" value="" />
				<input type="hidden" name="validfrom" id="validfrom" value="" />
				<input type="hidden" name="validto" id="validto" value="" />
				<input type="hidden" name="startDate" id="startDate" value="" />
				<input type="hidden" name="endDate" id="endDate" value="" />
				<input type="hidden" name="startTime" id="startTime" value="" />
				<input type="hidden" name="endTime" id="endTime" value="" />
				<input type="hidden" name="percent" id="percent" value="" />
				<input type="hidden" name="actual" id="actual" value="" />
				<input type="hidden" name="amount" id="amount" value="" />
				<input type="hidden" name="discount" id="discount" value="" />
				<input type="hidden" name="flightNum" id="flightNum" value="" />
				<input type="hidden" name="flightNumFrom" id="flightNumFrom"
					value="" />
				<input type="hidden" name="flightNumTo" id="flightNumTo" value="" />
				<input type="hidden" name="classType" id="classType" value="" />
				<input type="hidden" name="discountOn" id="discountOn" value="" />
				<input type="hidden" name="classException" id="classException"
					value="" />
				<input type="hidden" name="originException" id="originException"
					value="" />
				<input type="hidden" name="destinationException"
					id="destinationException" value="" />
				<input type="hidden" name="status" id="status" value="" />
				<input type="hidden" name="remark" id="remark" value="" />
				<input type="hidden" name="previousComm" id="previousComm" value="" />
				<!-- <input type="hidden" name="partnerID" id="partnerID" value="<%=partnerID%>" />  -->
				<input type="hidden" name="partnerToEdit" id="partnerToEdit"
					value="" />
				<input type="hidden" name="correspondingId" id="correspondingId"
					value="" />
				<input type="hidden" name="activateStatus" id="activateStatus"
					value="<%=activateStatus%>" />
				<input type="hidden" name="to" id="to" value="<%=to%>" />
				<input type="hidden" name="from" id="from" value="<%=from%>" />
<%-- 
				<div class="row">
					<div class="col-md-4">
						<h4>
							Partner :
							<%=session.getAttribute("partnerName").toString()%></h4>
					</div>
					<div class="col-md-3">
						<h4>DSA Discount</h4>
					</div>
					<div class="col-md-5">
						<small class="arzoo-red">*B= Base Fare *G= Gross Fare
							(Base Fare + Airport Tax) V= Variable Commission</small>
					</div>
				</div> --%>
				<div class="row">
					<div class="col-md-8">
						<%
							String domchecked = "";
									String intchecked = "";
									String sotochecked = "";
									String intcodechecked = "";
									String sotocodechecked = "";

									if (domInter.equalsIgnoreCase("D")) {
										domchecked = "checked='checked'";
									} else if (domInter.equalsIgnoreCase("I")) {
										intchecked = "checked=\"checked\"";
									} else if (domInter.equalsIgnoreCase("S")) {
										sotochecked = "checked=\"checked\"";
									} else if (domInter.equalsIgnoreCase("CI")) {
										intcodechecked = "checked=\"checked\"";
									} else {
										sotocodechecked = "checked=\"checked\"";
									}
						%>

						<div class="col-md-12 row">
							<table class="datatable table table-bordered table-striped">
								<tr>
									<td><input type="radio" value="D" name="domInter"
										<%=domchecked%> onclick="submitAction()"> Domestic</td>
									<td><input type="radio" value="I" name="domInter"
										<%=intchecked%> onclick="submitAction()">
										International</td>
									<td><input type="radio" value="S" name="domInter"
										<%=sotochecked%> onclick="submitAction()"> Soto</td>
									<td><input type="radio" value="CI" name="domInter"
										<%=intcodechecked%> onclick="submitAction()">
										CodeShare (Int)</td>
									<td><input type="radio" value="CS" name="domInter"
										<%=sotocodechecked%> onclick="submitAction()">
										CodeShare (SOTO)</td>
								</tr>

							</table>
						</div>
					</div>

					<div class="col-md-4">

						<%
									String pchecked = "";
									String gchecked = "";
									String schecked = "";

									if (discountType.equalsIgnoreCase("Platinum")) {
										pchecked = "checked='checked'";
									} else if (discountType.equalsIgnoreCase("Gold")) {
										gchecked = "checked=\"checked\"";
									} else 
									if (discountType.equalsIgnoreCase("Silver")) {
										schecked = "checked=\"checked\"";
									}
						%>
						<div class="" id="discountTypeId">
							<table class="datatable table table-bordered table-striped">
								<tr>
									<td>
									
									<input type="radio" value="Platinum"
										name="discountType" <%=pchecked%> onclick="submitAction()">
										Platinum</td>
									<td><input type="radio" value="Gold" name="discountType"
										<%=gchecked%> onclick="submitAction()"> Gold</td>
									<td><input type="radio" value="Silver" name="discountType"
										<%=schecked%> onclick="submitAction()"> Silver</td>
								</tr>
							</table>
						</div>
					</div>
				</div>
				<div class="row">
					<div class="col-md-12">
						<table class=" table  table-striped">
							<%
								if (commDiscArrayList != null) {
							%>
							<thead>
								<tr  style="background-color:#666666; color:#ffffff">
									<th style="height:45px;line-height:45px;">Carrier</th>
									<th style="height:45px;line-height:45px;">Valid From</th>
									<th style="height:45px;line-height:45px;">Valid To</th>
									<th style="height:45px;line-height:45px;">From</th>
									<th style="height:45px;line-height:45px;">To</th>
									<th style="height:45px;">Discount On Basic
									</th>
									<th style="height:45px;">Discount On Gross
									</th>
									<th style="height:45px;line-height:45px;">ADiscount</th>
									<th style="height:45px;">Variable Discount
									</th>
									<th style="height:45px;">Approval Status
									</th>
									<th></th>
								</tr>
							</thead>
							<%
								String variableCommission = "P";
											for (int i = 0; i < commDiscArrayList.size(); i++) {
												ArrayList arr = (ArrayList) commDiscArrayList.get(i);
												variableCommission = arr.get(36).toString();
							%>
							<tr>
								<td><%=arr.get(0).toString()%></td>
								<td><%=arr.get(6).toString()%></td>
								<td><%=arr.get(7).toString()%></td>
								<td><%=arr.get(2).hashCode() != 0
									? (arr.get(2).toString().length() > 12 ? arr.get(2).toString().substring(0, 11)
											: arr.get(2).toString())
									: "All Sectors"%></td>
								<td><%=arr.get(3).hashCode() != 0
									? (arr.get(3).toString().length() > 12 ? arr.get(3).toString().substring(0, 11)
											: arr.get(3).toString())
									: "All Sectors"%></td>

								<%
									if (variableCommission.equalsIgnoreCase("P")) {
								%>
								<td><%=arr.get(29).toString()%>%</td>
								<td><%=arr.get(30).toString()%>%</td>
								<td><%=arr.get(8).toString()%><%=currency%></td>
								<%
									} else {
								%>
								<td>-</td>
								<td>-</td>
								<td>-</td>
								<%
									}
													if (variableCommission.equalsIgnoreCase("P")) {
								%>
								<td>-</td>
								<%
									} else {
								%>
								<td><%=arr.get(37).toString()%>%</td>
								<%
									}
								%>


								<%
									if (arr.get(31).toString().equalsIgnoreCase("E")) {
								%>
								<td>Entry</td>
								<%
									} else if (arr.get(31).toString().equalsIgnoreCase("W")) {
								%>
								<td>Waiting</td>
								<%
									} else if (arr.get(31).toString().equalsIgnoreCase("A")) {
								%>
								<td>Approved</td>
								<%
									} else if (arr.get(31).toString().equalsIgnoreCase("C")) {
								%>
								<td>App & Copy</td>
								<%
									} else if (arr.get(31).toString().equalsIgnoreCase("R")) {
								%>
								<td>Reject</td>
								<%
									}
								%>
								<td><%=arr.get(13).toString()%> 
								
								 <a href="#"
									class="btn glyphicon glyphicon-pencil" style="font-size:25px; transform: rotate(120deg);"
									onclick="gotoEditPartnerComm('<%=arr.get(19).toString()%>','<%=arr.get(0).toString()%>','<%=arr.get(9).toString()%>','<%=arr.get(10).toString()%>','<%=arr.get(6).toString()%>','<%=arr.get(7).toString()%>','<%=arr.get(26).toString()%>','<%=arr.get(27).toString()%>','<%=arr.get(14).toString()%>','<%=arr.get(15).toString()%>','<%=arr.get(29).toString()%>','<%=arr.get(8).toString()%>','<%=arr.get(17).toString()%>','<%=arr.get(12).toString()%>','<%=arr.get(21).toString()%>','<%=arr.get(22).toString()%>','<%=arr.get(13).toString()%>','<%=arr.get(30).toString()%>','<%=arr.get(23).toString()%>','<%=arr.get(24).toString()%>','<%=arr.get(25).toString()%>','<%=arr.get(18).toString()%>','<%=arr.get(31).toString()%>','','<%=arr.get(34) == null ? "" : arr.get(34).toString()%>','<%=arr.get(33).toString()%>'
													,'<%=arr.get(36).toString()%>','<%=arr.get(37).toString()%>','<%=arr.get(38).toString()%>')">
										</a> 
										
										</td>
							</tr>
							<%
								}
										} else {
							%>
							<tr class="style1">
								<td colspan="12">No Discount Available</td>
							</tr>
							<%
								}
							%>
						</table>
					</div>
				</div>
			</html:form>
		</div>
	</main>
	<div class="container">
		<footer class="footer-box">
			<jsp:include page="/WEB-INF/footer.jsp" />
			<jsp:include page="/WEB-INF/include-scripts.jsp" />
		</footer>
	</div>
</body>
</html>

<%
	} catch (Exception t) {
		t.printStackTrace();
	}
%>