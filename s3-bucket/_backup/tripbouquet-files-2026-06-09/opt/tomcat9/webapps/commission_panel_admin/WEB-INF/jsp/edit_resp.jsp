<%@page import="java.util.ArrayList"%>
<%@ taglib uri="/WEB-INF/tlds/struts-bean.tld" prefix="bean"%>
<%@ taglib uri="/WEB-INF/tlds/struts-html.tld" prefix="html"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%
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
ArrayList commDiscArrayList = request.getAttribute("commDiscArrayList") != null ? (ArrayList) request
		.getAttribute("commDiscArrayList") : null;
String currency = "Rs";
//if (domInter.equalsIgnoreCase("I")) {
//currency = "$";
//}
%>

<!doctype html>
<html>
<head>
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<title>OariHolidays</title>
	<script type="text/javascript">
	function gotoEditPartnerComm(id,carrier,origin,destination,validfrom,validto,startDate,endDate,startTime,
	endTime,percent,actual,amount,flightNum, flightNumFrom, flightNumTo, classType, discountOn,classException,
	originException,destinationException,correspondingId,statusFlag, remark,previousComm,partnerToEdit,commOnTransCharge)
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
 		document.getElementById("to").value = document.getElementById("from").value;
 		window.document.forms[0].action="selectPartnerName.do";	
		window.document.forms[0].submit();
 	}
 	function hideDetails(function1,activateStatus,partnerID)
	{	
		document.getElementById("activateStatus").value=activateStatus;
		document.forms[0].partnerID[document.forms[0].partnerID.selectedIndex].value = partnerID;
		
		alert(function1);
		
		if(function1=='commDetails'){
			document.getElementById("discountTypeId").style="display:none";//.display="none";
			document.getElementById("discountTypeId").style.visibility="hidden";
			
		}else if(function1=='discDetails'){
			document.getElementById("discountTypeId").style="display:none;";
			//document.getElementById("discountTypeId").style.visibility="";
			
		}
	}
</script>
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
					
					<div class="col-md-12">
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
									<td ><input type="radio" value="Gold" name="discountType" <%= gchecked %> onclick="submitAction()"> Gold</td>
									<td ><input type="radio" value="Silver" name="discountType" <%= schecked %> onclick="submitAction()"> Silver</td>
								</tr>
							</table>
						</div>
			  		</div>
	  			</div>
	  		</div>
					<div class="row">
  						<div class="col-md-12">
					
					
					<table class="datatable table table-bordered table-striped">
				<tr>
					<td height="35" align="center" colspan="1">
					</td>
					<td colspan="4" align="left" width="343" height="45">
						
					</td>
					<td colspan="4" align="left" width="330">
						
					</td>
					<td colspan="4" align="left" width="330">
						<table align="center" cellspacing="0" border="0" class="style1"
							width="70%" id="discountTypeId1">
							<tr>
								<%
									if (discountType.equalsIgnoreCase("Platinum")) {
								%>
								<td align="right"><input type="radio" name="discountType"
									value="Platinum" checked="checked"> Platinum</td>
								<td align="right"><input type="radio" name="discountType"
									value="Gold" onclick="submitAction()"> Gold</td>
								<td align="right"><input type="radio" name="discountType"
									value="Silver" onclick="submitAction()"> Silver</td>
								<%
									} else if (discountType.equalsIgnoreCase("Gold")) {
								%>
								<td align="right"><input type="radio" name="discountType"
									value="Platinum" onclick="submitAction()"> Platinum</td>
								<td align="right"><input type="radio" name="discountType"
									value="Gold" checked="checked"> Gold</td>
								<td align="right"><input type="radio" name="discountType"
									value="Silver" onclick="submitAction()"> Silver</td>
								<%
									} else if (discountType.equalsIgnoreCase("Silver")) {
								%>
								<td align="right"><input type="radio" name="discountType"
									value="Platinum" onclick="submitAction()"> Platinum</td>
								<td align="right"><input type="radio" name="discountType"
									value="Gold" onclick="submitAction()"> Gold</td>
								<td align="right"><input type="radio" name="discountType"
									value="Silver" checked="checked"> Silver</td>
								<%
									}
								%>
							</tr>
						</table>
					</td>
				
				</tr>
				<tr height="2"></tr>
				
				<tr height="20">
					<td width="154" height="35" align="center"
						colspan="2"></td>
					<td width="25" height="35" align="center">
						<html:select property="carrierParam">
							<html:option value="<%=carrierParam%>"><%=carrierParam%></html:option>
							<html:options collection="carrierParamName" property="carrierName"
								labelProperty="carrierName" />
						</html:select>
					</td>
					<td width="83" height="35" align="center"><input
						type="hidden" size="15" name="to" id="to" /> <input class="ft02"
						size="10" type="text" name="from" onFocus="this.blur()" id="from"
						value="<%=from%>" /> <script type="text/javascript">
												    function dateStatusHandler(date, y, m, d) {
												    var dt = new Date();
													var time = date.getTime();
													var currtime = dt.getTime() +(Date.DAY+2);
													if (time >= currtime)
														return false;
													else
														return true;
												    // return true above if you want to disable other dates
													}
												      function catcalc(cal) 
												      {
												        var date = cal.date;
												        var time = date.getTime();
												        // use the _other_ field
												        var field = document.getElementById("to");
												        
												        if (field == cal.params.inputField) {
												            field = document.getElementById("from");
												           time += (Date.DAY + 1); // substract one day
												        } else {
												           time += Date.DAY; // add one week
															var date2 = new Date(time);
												            field.value = date2.print("%Y-%m-%d");
												        }
												     }
												     Zapatec.Calendar.setup({
												        inputField     :    "from",
												        ifFormat       :    "%Y-%m-%d",
												        showsTime      :    false,
												        timeFormat     :    "24",
												        
														
														showsTime	   :	false,
														weekNumbers	   :	false,
													 	monthsInRow          : 1,
													 	numberMonths   :    2
												    });
												   
												   </script></td>
					<td width="83" height="35" align="center"><%--<input type="text" size="10" class="ft02"
													name="to" onFocus="this.blur()"
													id="to" value="<%=to%>" />
												<script type="text/javascript">
												function dateStatusHandler(date, y, m, d) {
											    var dt = new Date();
												var time = date.getTime();
												var currtime = dt.getTime() + (Date.DAY+3);
												if (time >= currtime)
													return false;
												else
													return true;
											    // return true above if you want to disable other dates
												}
											    function catcalc(cal) {
											        var date = cal.date;
											        var time = date.getTime()
											        // use the _other_ field
											        var field = document.getElementById("to");
											        if (field == cal.params.inputField) {
											            field = document.getElementById("from");
											            //time += (Date.DAY + 1); // substract one day
											        } else {
											            //time += Date.DAY; // add one week
														var date2 = new Date(time);
											            field.value = date2.print("%Y-%m-%d");
											        }
											        
											    }
											    
											    Zapatec.Calendar.setup({
											        inputField     :    "to",
											        ifFormat       :    "%Y-%m-%d",
											        showsTime      :    false,
											        timeFormat     :    "24",
											       
											       
													showsTime	   :	false,
													weekNumbers	   :	false,
													monthsInRow          : 1,
										 			numberMonths   :    2
											    });
											</script><% --%></td>
					<td width="250" height="35" align="center"
						colspan="3"><html:select property="partnerID">
						<html:option value="<%=partnerID%>"><%=session.getAttribute("partnerName").toString()%></html:option>
						<%--
										if (function.equalsIgnoreCase("commDetails")) {
										%>
										<html:option value="all">---All Partner---</html:option>
										<%
										}else {
										%>
										<html:option value="allDsa">---All DSA Partner---</html:option>
										<html:option value="allWL">---All WhiteLable Partner---</html:option>
										<%
										}
										--%>
						<html:options collection="partnerNames" property="code"
							labelProperty="name" />
					</html:select></td>
					<td width="83" height="35" align="center"></td>
					<td width="83" height="35" align="center"></td>

					<td width="83" height="35" align="center"><select
						id="activateStatus" name="activateStatus">
						<option value="All">All</option>
						<option value="E">Entry</option>
						<option value="W">Waiting</option>
						<option value="A">Approved</option>
						<option value="C">App n Copy</option>
						<option value="R">Rejected</option>
					</select></td>
					<td width="83" height="35" align="center"></td>
					<td width="83" height="35" align="center"><span
						class="tab047"> <a href="#" onclick="submitAction()">Search</a>
					</span></td>
				</tr>
				<%
					if (function.equalsIgnoreCase("commDetails") && commDiscArrayList != null) {
								//System.out.println("commDiscArrayList commDetails ="+commDiscArrayList);
				%>
				<tr height="20">
					<td height="35" align="center"></td>
					<td height="35" align="center"><strong>Partner
					</strong></td>
					<td height="35" align="center"><strong>Carrier
					</strong></td>
					<td height="35" align="center"><strong>Valid
					From </strong></td>
					<td height="35" align="center"><strong>Valid
					To </strong></td>
					<td height="35" align="center"><strong>From
					</strong></td>
					<td height="35" align="center"><strong>To
					</strong></td>
					<td height="35" align="center"><strong>Commission<br>
					On Basic</strong></td>
					<td height="35" align="center"><strong>Commission<br>
					On Gross</strong></td>
					<td height="35" align="center"><strong>Actual<br>
					Commission</strong></td>
					<td height="35" align="center"><strong>Approval<br>
					Status</strong></td>
					<td height="35" align="center"><strong></strong>
					</td>
					<td height="35" align="center"><strong></strong>
					</td>
				</tr>
				
				<%
					for (int i = 0; i < commDiscArrayList.size(); i++) {
									ArrayList arr = (ArrayList) commDiscArrayList.get(i);
									//System.out.println(i+" = "+arr);
				%>
				<tr>
					<td height="22" align="center" class="ft9"></td>
					<td height="22" align="center" class="ft9"><%=arr.get(31).toString()%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(0).toString()%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(6).toString()%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(7).toString()%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(2).hashCode() != 0 ? (arr.get(2).toString().length() > 12 ? arr.get(
									2).toString().substring(0, 11) : arr.get(2).toString()) : "All Sectors"%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(3).hashCode() != 0 ? (arr.get(3).toString().length() > 12 ? arr.get(
									3).toString().substring(0, 11) : arr.get(3).toString()) : "All Sectors"%></td>
					<td height="22" align="center" class="ft9">&nbsp;<%=arr.get(26).toString()%>&nbsp;%&nbsp;
					</td>
					<td height="22" align="center" class="ft9">&nbsp;<%=arr.get(27).toString()%>&nbsp;%&nbsp;</td>
					<td height="22" align="center" class="ft9">&nbsp;<%=arr.get(8).toString()%>&nbsp;<%=currency%>&nbsp;
					</td>
					<td height="22" align="center" class="ft9">
					<%
					if (userRole.equalsIgnoreCase("admin")) {
						if (arr.get(28).toString().equalsIgnoreCase("E")) {
					%> <a>Entry</a></td>
					<td height="22" align="center" class="ft9"><a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(11).toString()%>','W','<%=username%>','<%=arr.get(32).toString()%>')"
						href="#">Send For App</a> <%
					 	} else if (arr.get(28).toString().equalsIgnoreCase("W")) {
					 %> <a>Waiting</a></td>
					<td height="22" align="center" class="ft9"><a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(11).toString()%>','E','<%=username%>','<%=arr.get(32).toString()%>')"
						href="#">Rollback App</a> <%
					 	} else if (arr.get(28).toString().equalsIgnoreCase("A")) {
					 %> <a>Approved</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
						} else if (arr.get(28).toString().equalsIgnoreCase("C")) {
					%> <a>App & Copy</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
						} else if (arr.get(28).toString().equalsIgnoreCase("R")) {
					%> <a>Reject</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
						}
					} else if (userRole.equalsIgnoreCase("superAdmin")) {
						if (arr.get(28).toString().equalsIgnoreCase("E")) {
					%> <a>Entry</a></td>
					<td height="22" align="center" class="ft9"><a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(11).toString()%>','W','<%=username%>','<%=arr.get(32).toString()%>')"
						href="#">Send For App</a> <%
					 	} else if (arr.get(28).toString().equalsIgnoreCase("W")) {
					 %> <a>Waiting</a></td>
					<td height="22" align="center" class="ft9"><a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(11).toString()%>','A','<%=username%>','<%=arr.get(32).toString()%>')"
						href="#">App</a> <a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(11).toString()%>','R','<%=username%>','<%=arr.get(32).toString()%>')"
						href="#">Rej</a> <%
					 	} else if (arr.get(28).toString().equalsIgnoreCase("A")) {
					 %> <a>Approved</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
						} else if (arr.get(28).toString().equalsIgnoreCase("C")) {
					%> <a>App & Copy</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
						} else if (arr.get(28).toString().equalsIgnoreCase("R")) {
					%> <a>Reject</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
						}
					}
					%>
					</td>
					<td height="22" align="center" class="ft9">
					&nbsp;&nbsp; <span class="tab047"> <a href="#"
						onclick="gotoEditPartnerComm('<%=arr.get(11).toString()%>','<%=arr.get(0).toString()%>','<%=arr.get(9).toString()%>','<%=arr.get(10).toString()%>','<%=arr.get(6).toString()%>','<%=arr.get(7).toString()%>','<%=arr.get(19).toString()%>','<%=arr.get(20).toString()%>','<%=arr.get(14).toString()%>','<%=arr.get(15).toString()%>','<%=arr.get(26).toString()%>','<%=arr.get(8).toString()%>','<%=arr.get(17).toString()%>','<%=arr.get(12).toString()%>','<%=arr.get(21).toString()%>','<%=arr.get(22).toString()%>','<%=arr.get(13).toString()%>','<%=arr.get(27).toString()%>','<%=arr.get(23).toString()%>','<%=arr.get(24).toString()%>','<%=arr.get(25).toString()%>','0','<%=arr.get(28).toString()%>','<%=arr.get(29).toString()%>','<%=arr.get(30).toString()%>','<%=arr.get(32).toString()%>','<%=arr.get(4).toString()%>')">
					Edit </a> </span> <!--  gotoEditPartnerComm(		id,								carrier,					origin,							destination,					validfrom,					validto,					startDate,					endDate,					startTime,					endTime,								percent,							actual,						amount,							flightNum, 					flightNumFrom,				 flightNumTo, 				class, 							discountOn,          			classException				originException		destinationException        correspondigId       statusFlag           remark                             previousComm,    partnerToEdit , commOnTransCharge) -->
					</td>
				</tr>
				
				<%
					}
				} else if (function.equalsIgnoreCase("discDetails") && commDiscArrayList != null) {
					//System.out.println("commDiscArrayList discDetails="+commDiscArrayList);
				%>
				<tr height="20">
					<td height="35" align="center"></td>
					<td height="35" align="center"><strong>Partner
					</strong></td>
					<td height="35" align="center"><strong>Carrier
					</strong></td>
					<td height="35" align="center"><strong>Valid
					From </strong></td>
					<td height="35" align="center"><strong>Valid
					To </strong></td>
					<td height="35" align="center"><strong>From
					</strong></td>
					<td height="35" align="center"><strong>To
					</strong></td>
					<td height="35" align="center"><strong>Discount<br>
					On Basic</strong></td>
					<td height="35" align="center"><strong>Discount<br>
					On Gross</strong></td>
					<td height="35" align="center"><strong>ADiscount</strong>
					</td>
					<td height="35" align="center"><strong>Approval<br>
					Status</strong></td>
					<td height="35" align="center"><strong></strong>
					</td>
					<td height="35" align="center"><strong></strong>
					</td>
				</tr>
				
				<%
					for (int i = 0; i < commDiscArrayList.size(); i++) {
									ArrayList arr = (ArrayList) commDiscArrayList.get(i);
									//System.out.println(i+" = "+arr);
				%>
				<tr>
					<td height="22" align="center" class="ft9"></td>
					<td height="22" align="center" class="ft9"><%=arr.get(32).toString()%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(0).toString()%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(6).toString()%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(7).toString()%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(2).hashCode() != 0 ? (arr.get(2).toString().length() > 12 ? arr.get(
									2).toString().substring(0, 11) : arr.get(2).toString()) : "All Sectors"%></td>
					<td height="22" align="center" class="ft9"><%=arr.get(3).hashCode() != 0 ? (arr.get(3).toString().length() > 12 ? arr.get(
									3).toString().substring(0, 11) : arr.get(3).toString()) : "All Sectors"%></td>
					<td height="22" align="center" class="ft9">&nbsp;<%=arr.get(29).toString()%>&nbsp;%&nbsp;
					</td>
					<td height="22" align="center" class="ft9">&nbsp;<%=arr.get(30).toString()%>&nbsp;%&nbsp;</td>
					<td height="22" align="center" class="ft9">&nbsp;<%=arr.get(8).toString()%>&nbsp;<%=currency%>&nbsp;
					</td>
					<%
					if (!partnerType.equalsIgnoreCase("ap")) {
					%>
					<td height="22" align="center" class="ft9">
					<%
						if (arr.get(31).toString().equalsIgnoreCase("E")) {
					%> <a>Entry</a><br>
					<%
						} else if (arr.get(31).toString().equalsIgnoreCase("W")) {
					%> <a>Waiting</a><br>
					<%
						} else if (arr.get(31).toString().equalsIgnoreCase("A")) {
					%> <a>Approved</a> <%
					 	} else if (arr.get(31).toString().equalsIgnoreCase("C")) {
					 %> <a>App & Copy</a> <%
					 	} else if (arr.get(31).toString().equalsIgnoreCase("R")) {
					 %> <a>Reject</a> <%
					 	}
					 %>
					</td>
					<td height="22" align="center" class="ft9">--------</td>
					<%
					} else {
					%>
					<td height="22" align="center" class="ft9">
					<%
						if (userRole.equalsIgnoreCase("admin")) {
							if (arr.get(31).toString().equalsIgnoreCase("E")) {
					%> <a>Entry</a></td>
					<td height="22" align="center" class="ft9"><a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(18).toString()%>','W','<%=username%>','<%=arr.get(11).toString()%>')"
						href="#">Send For App</a> <%
					 		} else if (arr.get(31).toString().equalsIgnoreCase("W")) {
					 %> <a>Waiting</a></td>
					<td height="22" align="center" class="ft9"><a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(18).toString()%>','E','<%=username%>','<%=arr.get(11).toString()%>')"
						href="#">Rollback App</a> <%
					 		} else if (arr.get(31).toString().equalsIgnoreCase("A")) {
					 %> <a>Approved</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
							} else if (arr.get(31).toString().equalsIgnoreCase("C")) {
					%> <a>App & Copy</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
							} else if (arr.get(31).toString().equalsIgnoreCase("R")) {
					%> <a>Reject</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
							}
						} else if (userRole.equalsIgnoreCase("superAdmin")) {
							if (arr.get(31).toString().equalsIgnoreCase("E")) {
					%> <a>Entry</a></td>
					<td height="22" align="center" class="ft9"><a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(18).toString()%>','W','<%=username%>','<%=arr.get(11).toString()%>')"
						href="#">Send For App</a> <%
					 		} else if (arr.get(31).toString().equalsIgnoreCase("W")) {
					 %> <a>Waiting</a></td>
					<td height="22" align="center" class="ft9"><a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(18).toString()%>','A','<%=username%>','<%=arr.get(11).toString()%>')"
						href="#">App</a> <a
						onclick="gotoEditStatusPartnerComm('<%=arr.get(18).toString()%>','R','<%=username%>','<%=arr.get(11).toString()%>')"
						href="#">Rej</a> <%
					 		} else if (arr.get(31).toString().equalsIgnoreCase("A")) {
					 %> <a>Approved</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
							} else if (arr.get(31).toString().equalsIgnoreCase("C")) {
					%> <a>App & Copy</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
							} else if (arr.get(31).toString().equalsIgnoreCase("R")) {
					%> <a>Reject</a></td>
					<td height="22" align="center" class="ft9">-------
					<%
							}
						}
					%>
					</td>
					<%
					}
					%>
					<td height="22" align="center" class="ft9">&nbsp;&nbsp;
					<span class="tab047"> <a href="#"
						onclick="gotoEditPartnerComm('<%=arr.get(19).toString()%>','<%=arr.get(0).toString()%>','<%=arr.get(9).toString()%>','<%=arr.get(10).toString()%>','<%=arr.get(6).toString()%>','<%=arr.get(7).toString()%>','<%=arr.get(26).toString()%>','<%=arr.get(27).toString()%>','<%=arr.get(14).toString()%>','<%=arr.get(15).toString()%>','<%=arr.get(29).toString()%>','<%=arr.get(8).toString()%>','<%=arr.get(17).toString()%>','<%=arr.get(12).toString()%>','<%=arr.get(21).toString()%>','<%=arr.get(22).toString()%>','<%=arr.get(13).toString()%>','<%=arr.get(30).toString()%>','<%=arr.get(23).toString()%>','<%=arr.get(24).toString()%>','<%=arr.get(25).toString()%>','<%=arr.get(18).toString()%>','<%=arr.get(31).toString()%>','','<%=arr.get(34)==null?"":arr.get(34).toString()%>','<%=arr.get(33).toString()%>','0')">
					Edit </a> </span> <!--  gotoEditPartnerComm(		id,								carrier,					origin,							destination,					validfrom,					validto,					startDate,					endDate,					startTime,					endTime,					percent,							actual,						amount,							flightNum, 					flightNumFrom,				 flightNumTo, 				class, 							discountOn,          			classException				originException		destinationException			correspondigId            statusFlag               remark , previousComm   					partnerToEdit,                           commOnTransCharge) -->
					</td>
				</tr>
				
				<%
					}
				} else if (function.equalsIgnoreCase("commDetails")) {
					//System.out.println("commDiscArrayList commDetails null ="+commDiscArrayList);
				%>
				<tr>
					<td align="center" colspan="12">No Commission
					Available</td>
				</tr>
				<%
					} else {
								//System.out.println("commDiscArrayList discDetails null ="+commDiscArrayList);
				%>
				<tr class="style1">
					<td align="center" colspan="12">No Discount
					Available</td>
				</tr>
				<%
					}
				%>
				<%
					if (function.equalsIgnoreCase("commDetails") && !partnerID.equalsIgnoreCase("allDsa")
									&& !partnerID.equalsIgnoreCase("allWL")) {
				%>
				<tr class="style1" id="addComm">
					<td colspan="13" align="right"><html:button styleClass="tab06"
						value="Add Commission"
						style="background-image: url('image/heading.bmp');" property="add"
						onclick="addCommission();" /></td>
						
						<td colspan="13">
						<input type="button" class="btn btn-primary"
									value="Back"
									onclick="javascript:history.go(-1)" />	
									</td>	
				</tr>
				<%
					} else if (partnerType.equalsIgnoreCase("ap")) {
				%>
				<tr class="style1" id="addComm">
					<td colspan="13" align="right"><html:button styleClass="tab06"
						value="Add Discount"
						style="background-image: url('image/heading.bmp');" property="add"
						onclick="addCommission();" /></td>
						
						<td colspan="13">
						<input type="button" class="btn btn-primary"
									value="Back"
									onclick="javascript:history.go(-1)" />	
									</td>	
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
<div class="">
	<footer class="footer-box">
		<jsp:include page="/WEB-INF/footer.jsp"/>
		<jsp:include page="/WEB-INF/include-scripts.jsp"/>
	</footer>
</div>
</body>
</html>