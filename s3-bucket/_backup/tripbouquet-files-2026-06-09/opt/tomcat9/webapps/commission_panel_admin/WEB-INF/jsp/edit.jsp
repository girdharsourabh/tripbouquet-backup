<%@page import="com.dev.dto.DiscountDTO"%>
<%@page import="java.util.ArrayList"%>
<%@ taglib uri="/WEB-INF/tlds/struts-bean.tld" prefix="bean"%>
<%@ taglib uri="/WEB-INF/tlds/struts-html.tld" prefix="html"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%
try
{
String partnerID = request.getAttribute("partnerID") != null ? request.getAttribute("partnerID")
		.toString() : (request.getParameter("partnerID")!=null?request.getParameter("partnerID").toString():"");
String partnerType = request.getAttribute("partnerType") != null ? request.getAttribute("partnerType")
		.toString() : (request.getParameter("partnerType")!=null?request.getParameter("partnerType").toString():"");
String function = request.getAttribute("function") != null ? request.getAttribute("function")
		.toString() : (request.getParameter("function")!=null?request.getParameter("function").toString():"");
String domInter = request.getAttribute("domInter") != null ? request.getAttribute("domInter")
		.toString() : "D";
		
//System.out.println("YYY edit.jsp domInter:"+domInter);		
String discountType = request.getAttribute("discountType") != null ? request.getAttribute(
		"discountType").toString() : "Platinum";
String from = request.getAttribute("from")!= null ? request.getAttribute("from").toString()
		: request.getParameter("from").toString();
String to = request.getAttribute("to")!= null ? request.getAttribute("to").toString() 
	: request.getParameter("to").toString();
String activateStatus = request.getAttribute("activateStatus")!= null ? request
		.getAttribute("activateStatus").toString() : "All";
String carrierParam = request.getAttribute("carrierParam") != null ? request.getAttribute("carrierParam")
		.toString() : "all";
//System.out.println("partnerID in edit.jsp = "+partnerID);
String userRole = session.getAttribute("userRole").toString();
String username = session.getAttribute("username").toString();
		
		
ArrayList<DiscountDTO> dtoarr = request.getAttribute("CommissionArray") != null ? 
		(ArrayList<DiscountDTO>)request.getAttribute("CommissionArray") : null;
		
		//(ArrayList<DiscountDTO>) request.getAttribute("CommissionArray");
		
String currency = "&#8377";
//if (domInter.equalsIgnoreCase("I")) {
//currency = "$";
//}
String w_date4 =session.getAttribute("currentDate").toString();


%>

<!doctype html>
<html>
<head>
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<title>OariHolidays</title>
	<style type="text/css" media="screen">@import "scripts/calendar-tas.css";</style>
	<script language="javascript" src="scripts/zapatec.js"></script>
	<script language="javascript" src="scripts/calendarDateInput.js"></script>
	<script language="javascript" src="scripts/calendar.js"></script>
	<script language="javascript" src="scripts/calendar-en.js"></script>
	<script type="text/javascript">
	function gotoEditPartnerComm(id,carrier,origin,destination,validfrom,validto,startDate,endDate,startTime,
	endTime,percent,actual,amount,flightNum, flightNumFrom, flightNumTo, classType, discountOn,classException,
	originException,destinationException,correspondingId,statusFlag, remark,previousComm,partnerToEdit,commOnTransCharge
	,commissiontype,variable_commission,our_commission)
	{
		//alert("id = "+id);
		//alert("startDate = "+startDate);
		//alert("endDate = "+endDate);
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
		document.getElementById("commOnTransCharge").value = commOnTransCharge;
		
		document.getElementById("commissiontype").value = commissiontype;
		document.getElementById("dsa_share").value = variable_commission;
		document.getElementById("our_share").value = our_commission;
	
		
		//alert(document.getElementById("partnerID").value);
		//alert(document.forms[0].partnerID[document.forms[0].partnerID.selectedIndex].value);
		window.document.forms[0].action="edit.do";	
		window.document.forms[0].submit();
 	}
 	function gotoEditStatusPartnerComm(id,status,username,partnerToEdit)
	{
		document.getElementById("id").value = id;
		document.getElementById("status").value = status;
		document.getElementById("remark").value = "Status has changed to "+status+" by "+username;
		//alert(document.getElementById("remark").value);
		document.getElementById("partnerToEdit").value = partnerToEdit;
		
		window.document.forms[0].action="editStatus.do";	
		window.document.forms[0].submit();
 	}
 	function addCommission(){
 		window.document.forms[0].action="editAdd.do";	
		window.document.forms[0].submit();
 	}
 	function submitAction(){
 		//alert('sub');
 		document.getElementById("search-to-date").value = document.getElementById("search-from-date").value;
 		window.document.forms[0].action="selectPartnerName.do";	
		window.document.forms[0].submit();
 	}
 	function hideDetails(function1,activateStatus,partnerID)
	{	
		document.getElementById("activateStatus").value=activateStatus;
		document.forms[0].partnerID[document.forms[0].partnerID.selectedIndex].value = partnerID;
		
		//alert(function1 + ", "+ document.getElementById("partnerType").value);
		
		if(function1=='commDetails' || document.getElementById("partnerType").value =="ap"){
			document.getElementById("discountTypeId").style="display:none";//.display="none";
		}else if(function1=='discDetails'){
			document.getElementById("discountTypeId").style="display:;";
			
		}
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
<body onload="hideDetails('<%=function%>','<%=activateStatus%>','<%=partnerID%>');">
<div class="container">
	<header>
		<jsp:include page="/WEB-INF/include-styles.jsp"/>
		<jsp:include page="/WEB-INF/header.jsp"/>
	</header>
</div>
<main>
	<div class="container">
			
  		
		<html:form action="/selectPartnerName">
			<input type="hidden" name="commissiontype" id="commissiontype" value="" />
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
			<input type="hidden" name="flightNumFrom" id="flightNumFrom" value="" /> 
			<input type="hidden" name="flightNumTo" id="flightNumTo" value="" /> 
			<input type="hidden" name="classType" id="classType" value="" /> 
			<input type="hidden" name="discountOn" id="discountOn" value="" /> 
			<input type="hidden" name="classException" id="classException" value="" />
			<input type="hidden" name="originException" id="originException" value="" /> 
			<input type="hidden" name="destinationException" id="destinationException" value="" /> 
			<input type="hidden" name="status" id="status" value="" /> 
			<input type="hidden" name="remark" id="remark" value="" /> 
			<input type="hidden" name="previousComm" id="previousComm" value="" /> 
			<!-- <input type="hidden" name="partnerID" id="partnerID" value="<%=partnerID%>" />  --> 
			<input type="hidden" name="partnerType" id="partnerType" value="<%=partnerType%>" /> 
			<input type="hidden" name="partnerToEdit" id="partnerToEdit" value="" /> 
			<input type="hidden" name="correspondingId" id="correspondingId" value="" />
			<input type="hidden" name="commOnTransCharge" id="commOnTransCharge" value="" />
			<div class="row">
	  			<div class="col-md-4">
	  				<h4>Partner : <%=session.getAttribute("partnerName").toString()%>-Flight</h4>
	  			</div>
	  			<div class="col-md-3"></div>
	  			<div class="col-md-5">
	  				<small class="arzoo-red">*B= Base Fare *G= Gross Fare (Base Fare + Airport Tax) V= Variable Commission</small>
	  			</div>
	  		</div>
	  		<div class="row">
	  			<div class="col-md-7">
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
					}else if (domInter.equalsIgnoreCase("S")){
						sotochecked = "checked=\"checked\"";	
					}else if (domInter.equalsIgnoreCase("CI")){
						intcodechecked = "checked=\"checked\"";		
					}else{
						sotocodechecked = "checked=\"checked\"";	
					}%>
					
					<div class="col-md-12 row">
						<table class="datatable table table-bordered table-striped">
							<tr>
								<td><input type="radio" value="D" name="domInter" <%= domchecked %> onclick="submitAction()"> Domestic</td>
								<td><input type="radio" value="I" name="domInter" <%= intchecked %> onclick="submitAction()"> International</td>
								<td><input type="radio" value="S" name="domInter" <%= sotochecked %> onclick="submitAction()"> Soto</td>
								 
								<td><input type="radio" value="CI" name="domInter" <%= intcodechecked %> onclick="submitAction()"> CodeShare (Int)</td>
								<td><input type="radio" value="CS" name="domInter" <%= sotocodechecked %> onclick="submitAction()"> CodeShare (SOTO)</td> 
							</tr>
						</table>
					</div>	
	  			</div>
	  			<div class="col-md-5">
	  				<div class="row">
		  				<div class="col-md-12">
			  				<table class="datatable table table-bordered table-striped">
								<tr>
									<%if (function.equalsIgnoreCase("commDetails")) {%>
										<td align="right"><input type="radio" name="function" value="commDetails" checked="checked"> Commission</td>
										<td align="right"><input type="radio" name="function" value="discDetails" onclick="hideDetails(this.value,'<%=activateStatus%>','<%=partnerID%>');submitAction();">
											Discount
										</td>
									<%} else if (function.equalsIgnoreCase("discDetails")) {%>
										<td align="right">
											<%if (!partnerType.equalsIgnoreCase("ap")) {%> 
												<input type="radio" name="function" value="commDetails" onclick="hideDetails(this.value,'<%=activateStatus%>','<%=partnerID%>');submitAction()">
												Commission 
											<%} else {%>
												 Company Partner 
											<%}%>
										</td>
										<td align="right"><input type="radio" name="function" value="discDetails" checked="checked"> Discount</td>
									<%}%>
								</tr>
							</table>
						</div>
					</div>
					<div class="row" id="discountTypeId">
						<%
						String pchecked = "";
						String gchecked = "";
						String schecked = "";
						
						if (discountType.equalsIgnoreCase("Platinum")) {
							pchecked = "checked='checked'";
						} else if (discountType.equalsIgnoreCase("Gold")) {
							gchecked = "checked=\"checked\"";	
						}else if (discountType.equalsIgnoreCase("Silver")){
							schecked = "checked=\"checked\"";	
						}
						
						%>
						<div class="col-md-12">
							<table class="datatable table table-bordered table-striped">
								<tr>
									<td><input type="radio" value="Platinum" name="discountType" <%= pchecked %> onclick="submitAction()"> Platinum</td>
									<td><input type="radio" value="Gold" name="discountType" <%= gchecked %> onclick="submitAction()"> Gold</td>
									<td><input type="radio" value="Silver" name="discountType" <%= schecked %> onclick="submitAction()"> Silver</td> 
								</tr>
							</table>
						</div>
			  		</div>
	  			</div>
	  			
	  		</div>
	  		<div class="row">
				<div class="col-md-12">
					<table class="datatable table table-bordered table-striped">
						<tr height="20">
							<td>
								<html:select styleClass="form-control" property="carrierParam">
									<html:option value="<%=carrierParam%>"><%=carrierParam%></html:option>
									<html:options collection="carrierParamName" property="carrierName" labelProperty="carrierName" />
								</html:select>
							</td>
							<td>
								<input type="hidden" size="15" name="to" id="search-to-date" /> 
								<input class="form-control" size="10" type="text" name="from" 
								  id="search-from-date" value="<%=from%>" data-date-format="yyyy-MM-dd" />
								
							</td>
							<td colspan="3">
								<html:select styleClass="form-control" property="partnerID">
									<html:option value="<%=partnerID%>"><%=session.getAttribute("partnerName").toString()%></html:option>
									<html:options collection="partnerNames" property="code" labelProperty="name" />
								</html:select>
							</td>
							<td>
								<select id="activateStatus" class="form-control"  name="activateStatus">
									<option value="All">All</option>
									<option value="E">Entry</option>
									<option value="W">Waiting</option>
									<option value="A">Approved</option>
									<option value="C">App n Copy</option>
									<option value="R">Rejected</option>
								</select>
							</td>
							<td>
								<span class="btn btn-primary" onclick="submitAction()">Search</span>
							</td>
						</tr>
					</table>
				</div>	
  			</div>
			<div class="row">
				<div class="col-md-12">
					<table class="datatable table table-bordered table-striped">
						<%if (function.equalsIgnoreCase("commDetails") && dtoarr != null) {%>
							<thead>
								<tr  style="background-color:#666666; color:#ffffff">
									<th style="height:45px;line-height:45px;">Carrier</th>
									<th style="height:45px;line-height:45px;">Valid From</th>
									<th style="height:45px;line-height:45px;">Valid To</th>
									<th style="height:45px;line-height:45px;">From</th>
									<th style="height:45px;line-height:45px;">To</th>
									<th  style="height:45px;">Commission On Basic</th>
									<th style="height:45px;">Commission On Gross</th>
									<th style="height:45px;">Actual Commission</th>
									<th style="height:45px;">Variable Commission</th>
									<th style="height:45px;">Company Share</th>
									
									<th style="height:45px;">Approval Status</th>
									<th></th>
									<th></th>
								</tr>
							</thead>
							<%
							//ArrayList<DiscountDTO> dtoarr = (ArrayList<DiscountDTO>) request.getAttribute("CommissionArray");
							for (int i = 0; i < dtoarr.size(); i++) {
								DiscountDTO dist = dtoarr.get(i);
								%>
								<tr>
									<td><%=dist.getCarrier() %></td>
									<td><%=dist.getValidFrom()%></td>
									<td><%=dist.getValidTo()%></td>
									<td><%=dist.getOrigin().hashCode() != 0 ? (dist.getOrigin().length() > 12 ? dist.getOrigin().substring(0, 11) : dist.getOrigin()) : "All Sectors"%></td>
									<td><%=dist.getDestination().hashCode() != 0 ? (dist.getDestination().length() > 12 ? dist.getDestination().substring(0, 11) : dist.getDestination()) : "All Sectors"%></td>
									<%if(dist.getCommissiontype() != null && dist.getCommissiontype().equalsIgnoreCase("P")){ %>
										
										<td><%=dist.getPCommBasic()%>%</td>
										<td><%=dist.getPCommGross()%>%</td>
										<td><%=currency%> <%=dist.getA_Commission()%></td>
									<%}else{ %>
										<td>-</td>
										<td>-</td>
										<td>-</td>
									<%} %>
									<%if(dist.getCommissiontype() != null && dist.getCommissiontype().equalsIgnoreCase("V")){ %>
										<td><%=dist.getDsa_share()%>%</td>
									<%}else{ %>
										<td>-</td>
									<%} %>
									<td><%=dist.getOur_share()%>%</td>
									<%
									if (userRole.equalsIgnoreCase("admin")) {
										if (dist.getStatusFlag().equalsIgnoreCase("E")) {%> 
											<td>
												<a>Entry</a>
											</td>
											<td>
												<a onclick="gotoEditStatusPartnerComm('<%=dist.getU_Id()%>','W','<%=username%>','<%=dist.getClient_Id()%>')" href="#">Send For App</a> 
											<%
									 	} else if (dist.getStatusFlag().equalsIgnoreCase("W")) {%> 
									 		<td><a>Waiting</a></td>
											<td><a onclick="gotoEditStatusPartnerComm('<%=dist.getU_Id()%>','E','<%=username%>','<%=dist.getClient_Id()%>')" href="#"> Rollback App</a> 
										<%} else if (dist.getStatusFlag().equalsIgnoreCase("A")) {%> 
											<td><a>Approved</a></td>
											<td>-------</td>
										<%} else if (dist.getStatusFlag().equalsIgnoreCase("C")) {%> 
												<td><a>App & Copy</a></td>
												<td>-------</td>
										<%} else if (dist.getStatusFlag().equalsIgnoreCase("R")) {%> 
												<td><a>Reject</a></td>
												<td>-------</td>
										<%}
									} else if (userRole.equalsIgnoreCase("superAdmin")) {
										if (dist.getStatusFlag().equalsIgnoreCase("E")) {%> 
											<td><a>Entry</a></td>
											<td><a onclick="gotoEditStatusPartnerComm('<%=dist.getU_Id()%>','W','<%=username%>','<%=dist.getClient_Id()%>')" href="#">Send For App</a></td>
										<%} else if (dist.getStatusFlag().equalsIgnoreCase("W")) {%> 
											<td><a>Waiting</a></td>
											<td>
												<a onclick="gotoEditStatusPartnerComm('<%=dist.getU_Id()%>','A','<%=username%>','<%=dist.getClient_Id()%>')" href="#">App</a> 
												<a onclick="gotoEditStatusPartnerComm('<%=dist.getU_Id()%>','R','<%=username%>','<%=dist.getClient_Id()%>')" href="#">Rej</a>
											</td> 
										<%
									 	} else if (dist.getStatusFlag().equalsIgnoreCase("A")) {
									 	%> <td><a>Approved</a></td>
											<td>-------</td>
										<%
										} else if (dist.getStatusFlag().equalsIgnoreCase("C")) {
										%> <td><a>App & Copy</a></td>
											<td>-------</td>
										<%
										} else if (dist.getStatusFlag().equalsIgnoreCase("R")) {
											%> <td><a>Reject</a></td>
											<td>-------</td>
										<%
										}
									}
									%>
									<td>
									<%if (partnerType.equalsIgnoreCase("ap")) { %>
										<a href="#" class="btn glyphicon glyphicon-pencil" style="font-size:25px; transform: rotate(120deg);" onclick="gotoEditPartnerComm('<%=dist.getU_Id()%>','<%=dist.getCarrier()%>',
										'<%=dist.getOriginCode()%>','<%=dist.getDestCode()%>','<%=dist.getValidFrom()%>','<%=dist.getValidTo()%>',
										'<%=dist.getStartDT()%>','<%=dist.getEndDT()%>','<%=dist.getStart_Time()%>','<%=dist.getEnd_Time()%>',
										'<%=dist.getPCommBasic()%>','<%=dist.getA_Commission()%>','<%=dist.getA_Amount()%>',
										'<%=dist.getFlightNo()%>','<%=dist.getFlightno_from()%>','<%=dist.getFlightno_to()%>',
										'<%=dist.get_Class()%>','<%=dist.getPCommGross()%>','<%=dist.getClass_Exception()%>',
										'<%=dist.getOrigin_exception()%>','<%=dist.getDestination_exception()%>','0','<%=dist.getStatusFlag()%>',
										'<%=dist.getHistory()%>','<%=dist.getPrevious_comm()%>','<%=dist.getClient_Id()%>',
										'<%=dist.getCommission_on_transcharge()%>','<%=dist.getCommissiontype()%>','<%=dist.getDsa_share()%>',
										'<%=dist.getOur_share()%>')">
										</a>
										<%} %>
									</td>
								</tr>
							<%}
						} else if (function.equalsIgnoreCase("discDetails") && dtoarr != null) {
							//System.out.println("commDiscArrayList discDetails="+commDiscArrayList);
						%>
						<thead>
							<tr height="20"  style="background-color:#666666; color:#ffffff">
								<th style="height:45px;line-height:45px;" >Carrier</th>
								<th style="height:45px;line-height:45px;">Valid From </th>
								<th style="height:45px;line-height:45px;">Valid To </th>
								<th style="height:45px;line-height:45px;">From</th>
								<th style="height:45px;line-height:45px;">To</th>
								<th style="height:45px;">Discount On Basic</th>
								<th style="height:45px;" >Discount On Gross</th>
								<th style="height:45px;">Actual Discount</th>
								<th style="height:45px;">Variable Discount</th>
								<th style="height:45px;">Company Share</th>
								<th style="height:45px;">Approval Status</th>
								<th></th>
								<th></th>
							</tr>
						</thead>
								
							<%for (int i = 0; i < dtoarr.size(); i++) {
								//ArrayList arr = (ArrayList) commDiscArrayList.get(i);
								DiscountDTO dist = dtoarr.get(i);
								//System.out.println(i+"---udit = "+arr);
								%>
								<tr>
									<td><%=dist.getCarrier()%></td>
									<td><%=dist.getValidFrom()%></td>
									<td><%=dist.getValidTo()%></td>
									<td><%=dist.getOrigin().hashCode() != 0 ? (dist.getOrigin().length() > 12 ? dist.getOrigin().substring(0, 11) : dist.getOrigin()) : "All Sectors"%></td>
									<td><%=dist.getDestination().hashCode() != 0 ? (dist.getDestination().length() > 12 ? dist.getDestination().substring(0, 11) : dist.getDestination()) : "All Sectors"%></td>
									
									<%if(dist.getCommissiontype() != null && dist.getCommissiontype().equalsIgnoreCase("P")){ %>
										<td><%=dist.getPCommBasic()%>%</td>
										<td><%=dist.getPCommGross()%>%</td>
										<td>&#8377 <%=dist.getA_Commission()%></td>
									<%}else{ %>
										<td>-</td>
										<td>-</td>
										<td>-</td>
									<%} %>
									<%if(dist.getCommissiontype() != null && dist.getCommissiontype().equalsIgnoreCase("V")){ %>
										<td><%=dist.getDsa_share()%>%</td>
									<%}else{ %>
										<td>-</td>
									<%} %>
									
									<td><%=dist.getOur_share()%>%</td>
									<%if (!partnerType.equalsIgnoreCase("ap")) {%>
										<td>
											<%
											if (dist.getStatusFlag().equalsIgnoreCase("E")) {%> 
												<a>Entry</a><br>
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("W")) {%> 
												<a>Waiting</a><br>
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("A")) {%> 
												<a>Approved</a> 
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("C")) {%> 
												<a>App & Copy</a> 
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("R")) {%> 
												<a>Reject</a> 
											<%}%>
										</td>
										<td>--------</td>
									<%} else {%>
										
										<%if (userRole.equalsIgnoreCase("admin")) {
											if (dist.getStatusFlag().equalsIgnoreCase("E")) {%> 
												<td><a>Entry</a></td>
												<td><a onclick="gotoEditStatusPartnerComm('<%=dist.getC_Id()%>','W','<%=username%>','<%=dist.getClient_Id()%>')" href="#">
													Send For App</a> </td>
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("W")) {%> 
												<td><a>Waiting</a></td>
												<td><a onclick="gotoEditStatusPartnerComm('<%=dist.getC_Id()%>','E','<%=username%>','<%=dist.getClient_Id()%>')" href="#">
													Rollback App</a> </td>
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("A")) {%> 
												<td><a>Approved</a></td>
												<td>-------</td>
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("C")) {%> 
												<td><a>App & Copy</a></td>
												<td>-------</td>
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("R")) {%> 
												<td><a>Reject</a></td>
												<td>-------</td>
											<%}
										} else if (userRole.equalsIgnoreCase("superAdmin")) {
											if (dist.getStatusFlag().equalsIgnoreCase("E")) {%> 
												<td><a>Entry</a></td>
												<td><a onclick="gotoEditStatusPartnerComm('<%=dist.getC_Id()%>','W','<%=username%>','<%=dist.getClient_Id()%>')" href="#">
													Send For App</a></td> 
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("W")) {%> 
												<td><a>Waiting</a></td>
												<td><a onclick="gotoEditStatusPartnerComm('<%=dist.getC_Id()%>','A','<%=username%>','<%=dist.getClient_Id()%>')" href="#">
													App</a> 
												<a onclick="gotoEditStatusPartnerComm('<%=dist.getC_Id()%>','R','<%=username%>','<%=dist.getClient_Id()%>')" href="#">
													Rej</a></td> 
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("A")) {%> 
												<td><a>Approved</a></td>
												<td>-------</td>
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("C")) {%>
												<td><a>App & Copy</a></td>
												<td>-------</td>
											<%} else if (dist.getStatusFlag().equalsIgnoreCase("R")) {%> 
												<td><a>Reject</a></td>
												<td>-------</td>
											<%
											}
										}%>
									<%}%>
									<td>
									
								
										<a href="#" class="btn glyphicon glyphicon-pencil" style="font-size:25px; transform: rotate(120deg);"  onclick="gotoEditPartnerComm('<%=dist.getU_Id()%>','<%=dist.getCarrier()%>',
										'<%=dist.getOriginCode()%>','<%=dist.getDestCode()%>','<%=dist.getValidFrom()%>','<%=dist.getValidTo()%>',
										'<%=dist.getStartDT()%>','<%=dist.getEndDT()%>','<%=dist.getStart_Time()%>','<%=dist.getEnd_Time()%>',
										'<%=dist.getPCommBasic()%>','<%=dist.getA_Commission()%>','<%=dist.getA_Amount()%>','<%=dist.getFlightNo()%>',
										'<%=dist.getFlightno_from()%>','<%=dist.getFlightno_to()%>','<%=dist.get_Class()%>','<%=dist.getPCommGross()%>',
										'<%=dist.getClass_Exception()%>','<%=dist.getOrigin_exception()%>','<%=dist.getDestination_exception()%>','<%=dist.getC_Id()%>',
										'<%=dist.getClientName()%>','','<%=dist.getPrevious_comm()==null?"":dist.getPrevious_comm()%>','<%=dist.getClient_Id()%>','0',
										'<%=dist.getCommissiontype()%>','<%=dist.getDsa_share()%>','<%=dist.getOur_share()%>')"> 
										</a>
										
									</td>
								</tr>
							<%}
						} else if (function.equalsIgnoreCase("commDetails")) {%>
							<tr>
								<td colspan="12">No Commission Available</td>
							</tr>
						<%} else {%>
							<tr class="style1"> 
								<td colspan="12">No Discount Available</td>
							</tr>
						<%}%>
						
					</table>
				</div>
  			</div>									
			<div class="row">
				<div class="col-md-4"></div>
				
				<div class="col-md-4">
					
					<%if (function.equalsIgnoreCase("commDetails") && !partnerID.equalsIgnoreCase("allDsa") && !partnerID.equalsIgnoreCase("allWL")) { %>
							<span id="addComm">
								<%-- <html:button styleClass="btn btn-primary" value="Add Commission" property="add" onclick="addCommission();" /> --%>
								
								
							</span>
						<%} else if (partnerType.equalsIgnoreCase("ap")) {%>
							<span id="addComm"> 
								<html:button styleClass="btn btn-primary" value="Add Discount" property="add" onclick="addCommission();" />
								<input type="button" class="btn btn-primary"
									value="Back"
									onclick="javascript:history.go(-1)" />	
							</span>
						<%} else {%>
						<span id="addComm">
						<input type="button" class="btn btn-primary"
									value="Back"
									onclick="javascript:history.go(-1)" />
									</span>
									<%} %>
				</div>
				
					
				<div class="col-md-4"></div>
			</div>			
		</html:form>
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