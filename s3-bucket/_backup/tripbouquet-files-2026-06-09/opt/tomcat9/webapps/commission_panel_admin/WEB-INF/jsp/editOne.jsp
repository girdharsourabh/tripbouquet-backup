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
		String userRole = session.getAttribute("userRole").toString();
		ArrayList commForDiscount = new ArrayList();
		DsaBO dsaBO = new DsaBO();
		//carrier = dsaBO.getCarriers();
		//airport = dsaBO.getAirport();
		String domInter = "D";
		if(request.getParameter("domInter") != null)
			domInter = request.getParameter("domInter");
		String partnerType = request.getParameter("partnerType").toString() != null ? request.getParameter("partnerType").toString() : "";
		String activateStatus = request.getParameter("activateStatus").toString() != null ? request.getParameter("activateStatus").toString() : "All";
		//System.out.println("request.getParameter.toString() one "+request.getParameter("partnerToEdit").toString());
		String carrierParam = request.getParameter("carrierParam") != null ? request.getParameter("carrierParam")
		.toString() : "all";
		//System.out.println("request.getParameter(correspondingId):"+request.getParameter("correspondingId"));
		if (request.getParameter("function").equalsIgnoreCase("discDetails")&&!partnerType.equalsIgnoreCase("ap")) {
			commForDiscount = dsaBO.getCommForDiscount(request.getParameter("correspondingId"), domInter,logs);
		} 
		String percentCommOnBasic = "0";
		String percentCommOnGross = "0";
		String actualComm = "0";
		String amountComm = "0";
		
		String commissiontype=request.getParameter("commissiontype");
		
		String fixselected = "";
		String variableselected = "";
		if(commissiontype.equalsIgnoreCase("P"))
			fixselected="selected";
		if(commissiontype.equalsIgnoreCase("V"))
			variableselected="selected";
		String dsa_share=request.getParameter("dsa_share");
		String our_share=request.getParameter("our_share");
		
		//System.out.println("commissiontype " + commissiontype+ "," + dsa_share + "," +our_share );
		
		//System.out.println("commForDiscount.size():"+commForDiscount.size()+" commForDiscount:"+commForDiscount);
		if (commForDiscount.size() > 0) {
		//	System.out.println("commForDiscount:"+commForDiscount);
	percentCommOnBasic = commForDiscount.get(0).toString();
	percentCommOnGross = commForDiscount.get(1).toString();
	actualComm = commForDiscount.get(2).toString();
	amountComm = commForDiscount.get(3).toString();
		}
		/****For validFrom****/
		String validFrom = request.getParameter("validfrom").toString();
		String validFromSplit[] = validFrom.split(" ");
		validFrom = validFromSplit[0];
		//System.out.println("validFromSplit[1] " + validFromSplit[1]);
		String dateSplit[]= new String[3];
		//try{
		if(request.getParameter("validfrom").toString().length()<11){
	dateSplit[0] = "00";
	dateSplit[1] = "00";
	dateSplit[2] = "00";
		}else{
	if (validFromSplit[1].split(":").length < 3) {
		validFromSplit[1] = validFromSplit[1] + ":00";
		//System.out.println("validFromSplit[1]55 " + validFromSplit[1]);
		dateSplit = validFromSplit[1].split(":");
		//System.out.println("dateSplit len55 " + dateSplit.length);
	} else {
		//System.out.println("validFromSplit[1]66 " + validFromSplit[1]);
		dateSplit = validFromSplit[1].split(":");
		//System.out.println("dateSplit len66 " + dateSplit.length);
	}
		}	
		//}catch (Exception e) {
		//	e.printStackTrace();
		//}
		/****For validTo****/
		String validTo = request.getParameter("validto").toString();
		String validToSplit[] = validTo.split(" ");
		validTo = validToSplit[0];
		String dateSplitTo[]= new String[3];
		if(request.getParameter("validto").toString().length()<11){
	dateSplitTo[0] = "00";
	dateSplitTo[1] = "00";
	dateSplitTo[2] = "00";
		}else{
		 	dateSplitTo = validToSplit[1].split(":");
		}
		//System.out.println("validTo"+validTo);
		//System.out.println("dateSplitTo len "+ dateSplitTo.length);
		/****For start****/
		String start = request.getParameter("startDate").toString().trim();
		String startTime = request.getParameter("startTime").toString().trim();
		String startSplit[] = new String[2];
		String dateSplitstart[] = new String[3];
		//System.out.println("start"+start);
		try{
	if (!start.equals("") && start != null) {
		//System.out.println("start length"+start.length());
		if(startTime.length()<7){
			dateSplitstart[0] = "00";
			dateSplitstart[1] = "00";
			dateSplitstart[2] = "00";
		}else{
			startSplit = start.split(" ");
			start = startSplit[0];
			dateSplitstart = startTime.split(":");
		}
		//System.out.println("dateSplitstart len "+ dateSplitstart.length);
		
	} else {
		startSplit[0] = "";
		startSplit[1] = "";
		dateSplitstart[0] = "";
		dateSplitstart[1] = "";
		dateSplitstart[2] = "";
	}
		}catch (Exception e) {
	e.printStackTrace();
		}
		/****For end****/
		String end = request.getParameter("endDate").toString().trim();
		String endTime = request.getParameter("endTime").toString().trim();
		String endSplit[] = new String[2];
		String dateSplitend[] = new String[3];
		if (!end.equals("") && end != null) {
			if(endTime.length()<7){
				dateSplitend[0] = "23";
				dateSplitend[1] = "59";
				dateSplitend[2] = "59";
			}else{
				endSplit = end.split(" ");
				end = endSplit[0];
				dateSplitend = endTime.split(":");
			}
	
		} else {
			endSplit[0] = "";
			endSplit[1] = "";
			dateSplitend[0] = "";
			dateSplitend[1] = "";
			dateSplitend[2] = "";
		}
		try{
	if (validFrom.length() >= 17) {
		validFrom = validFrom.substring(0, 16);
	}
	if (validTo.length() >= 17) {
		validTo = validTo.substring(0, 16);
	}
	if (start.length() >= 17) {
		start = start.substring(0, 16);
	}
	if (end.length() >= 17) {
		end = end.substring(0, 16);
	}
		}catch (Exception e) {
	e.printStackTrace();
		}
		
		
		
		String DiscType = "";
		String function = request.getParameter("function") != null ? request.getParameter("function").toString() : "";
		if(request.getParameter("discountType") != null && function.equalsIgnoreCase("discDetails"))
		{
			DiscType = request.getParameter("discountType");
			DiscType = " - "+DiscType;
		}
		
		String DomInterFlag = "";
		if(domInter.equalsIgnoreCase("D"))
			DomInterFlag = "Domestic";
		else if(domInter.equalsIgnoreCase("I"))
			DomInterFlag = "International";
		else if(domInter.equalsIgnoreCase("S"))
			DomInterFlag = "Soto";
		else if(domInter.equalsIgnoreCase("CI"))
			DomInterFlag = "CodeShare (Int)";
		else if(domInter.equalsIgnoreCase("CS"))
			DomInterFlag = "CodeShare (Soto)";
%>

<!doctype html>
<html>
<head>
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<title>OariHolidays</title>
	<script type="text/javascript">
	function amountCheckFormat(amount){
		var anum=/(^\d+$)|(^\d+\.\d+$)/
		if(!anum.test(amount)){
			alert("Kindly Enter valid amount");
		}
		//return anum.test(amount) //returns true or false depending on userinput
	}
function onload1(carrier,origin,destination,discountOn,function1,partnerType){
	//alert(origin);
	//alert(destination);
	document.getElementById("carrier").value =carrier ;
	if(origin==''){
		document.getElementById("origin").value =origin ;
		//document.getElementById("origin").value =document.forms[0].origin[0].value ;
	}
	else
		document.getElementById("origin").value =origin ;
	if(destination=='')	{
		document.getElementById("destination").value =destination;
		//document.getElementById("destination").value =document.forms[0].destination[0].value;
	}
	else
		document.getElementById("destination").value =destination ;
	document.getElementById("discountOn").value =discountOn ;
	//if(function1=='discDetails'){
	if(partnerType!='ap'&&function1=='discDetails')
	{
		//alert('hidding Discount fields');
		document.getElementById("carrier").disabled='disabled';
		document.getElementById("origin").disabled='disabled';
		document.getElementById("destination").disabled='disabled';
		document.getElementById("search-from-date").disabled='disabled';
		document.getElementById("search-to-date").disabled='disabled';
		document.getElementById("from-date").disabled='disabled';
		document.getElementById("to-date").disabled='disabled';
		document.getElementById("startTime").disabled='disabled';
		document.getElementById("endTime").disabled='disabled';
		document.getElementById("flightNum").disabled='disabled';
		document.getElementById("flightNumFrom").disabled='disabled';
		document.getElementById("flightNumTo").disabled='disabled';
		document.getElementById("classType").disabled='disabled';
		//document.getElementById("discountOn").disabled='disabled';
		document.getElementById("classException").disabled='disabled';
		document.getElementById("originException").disabled='disabled';
		document.getElementById("destinationException").disabled='disabled';
		document.getElementById("validfromHH").disabled='disabled';
		document.getElementById("validfromMM").disabled='disabled';
		document.getElementById("validfromSS").disabled='disabled';
		document.getElementById("validtoHH").disabled='disabled';
		document.getElementById("validtoMM").disabled='disabled';
		document.getElementById("validtoSS").disabled='disabled';
		document.getElementById("startDateHH").disabled='disabled';
		document.getElementById("startDateMM").disabled='disabled';
		document.getElementById("startDateSS").disabled='disabled';
		document.getElementById("endDateHH").disabled='disabled';
		document.getElementById("endDateMM").disabled='disabled';
		document.getElementById("endDateSS").disabled='disabled';
		//alert("1");
		document.getElementById("commission_type").disabled ='disabled';
		
	}
	
	
	if(document.getElementById("comtype").value=="P")
	{
		document.getElementById("fixpercentage").style="display:;";
		document.getElementById("variablecommission").style="display:none;";
	}
	else
	{
		document.getElementById("variablecommission").style="display:;";
		document.getElementById("fixpercentage").style="display:none;";
	}
}
function submitAction(){
	if(document.getElementById("function").value =='discDetails'&&document.getElementById("partnerType").value !='ap'){
		if(parseFloat(document.getElementById("percent").value) >parseFloat(document.getElementById("percentCommOnBasic").value)){
			alert('Percentage Discount On Basic Should not be greater than '+document.getElementById("percentCommOnBasic").value);
			document.getElementById('percent').focus();
			return false;
		}
		if(parseFloat(document.getElementById("discountOn").value) >parseFloat(document.getElementById("percentCommOnGross").value)){
			alert('Percentage Discount On Gross Should not be greater than '+document.getElementById("percentCommOnGross").value);
			document.getElementById('discountOn').focus();
			return false;
		}
		if(parseFloat(document.getElementById("actual").value) >parseFloat(document.getElementById("actualComm1").value)){
			alert('Actual Discount Should not be greater than '+document.getElementById("actualComm1").value);
			document.getElementById('actual').focus();
			return false;
		}
		if(parseFloat(document.getElementById("amount").value) <parseFloat(document.getElementById("amountComm1").value) && parseFloat(document.getElementById("amount").value) !=0){
			alert('Actual Amount Should not be less than '+document.getElementById("amountComm1").value);
			document.getElementById('amount').focus();
			return false;
		}
		if(document.getElementById("flightNum").value ==''){
			alert('flight No. Should not be blank');
			document.getElementById('flightNum').focus();
			return false;
		}
	}
	if(document.getElementById("carrier").value.length >5){
			alert('Carrier Code should Not be More than 5 characters');
			document.getElementById('carrier').focus();
			return false;
	}
		//else if(document.getElementById("origin").value.length >5){
		//	alert('Carrier Code should Not be More than 5 characters');
		//	document.getElementById('origin').focus();
		//	return false;
		//}
		//else if(document.getElementById("destination").value.length >5){
		//	alert('Carrier Code should Not be More than 5 characters');
		//	document.getElementById('destination').focus();
		//	return false;
		//}
	if(document.getElementById("percent").value ==''||document.getElementById("percent").value ==null){
		document.getElementById("percent").value =0;
	}
	if(document.getElementById("discountOn").value ==''||document.getElementById("discountOn").value ==null){
		document.getElementById("discountOn").value =0;
	}
	if(document.getElementById("actual").value ==''||document.getElementById("actual").value ==null){
		document.getElementById("actual").value =0;
	}
	if(document.getElementById("amount").value ==''||document.getElementById("amount").value ==null){
		document.getElementById("amount").value =0;
	}
	if(document.getElementById("function").value =='commDetails'){
		if(document.getElementById("commOnTransCharge").value ==''||document.getElementById("commOnTransCharge").value ==null){
				//alert('commOnTransCharge value is null');
				document.getElementById("commOnTransCharge").value =100;
		}
	}
	
	if(parseFloat(document.getElementById("discountOn").value) >50){
		alert('Percentage Discount On Gross Should not be greater than 50%');
		document.getElementById('discountOn').focus();
		return false;
	}
	else if( (document.getElementById("function").value =='discDetails') && !( parseFloat(document.getElementById("discountOn").value) >=0.1 || parseFloat(document.getElementById("discountOn").value) == 0) ){
		alert('The entered value should be either 0% or 1%');
		document.getElementById('discountOn').focus();
		return false;
	}
	else if(parseFloat(document.getElementById("percent").value) >50){
		alert('Percentage Discount On Basic Should not be greater than 50%');
		document.getElementById('percent').focus();
		return false;
	}
	else if( (document.getElementById("function").value =='discDetails') && !( parseFloat(document.getElementById("percent").value) >=0.1 || parseFloat(document.getElementById("percent").value) == 0) ){
		alert('The entered value should be either 0% or 1%');
		document.getElementById('percent').focus();
		return false;
	}
	else if(parseFloat(document.getElementById("actual").value) >500){
		alert('Actual Discount Should not be greater than 500 Rs');
		document.getElementById('actual').focus();
		return false;
	}
	else if(parseFloat(document.getElementById("amount").value) <500 && parseFloat(document.getElementById("amount").value) != 0){
		alert('Actual Amount Should not be less than 500 Rs');
		document.getElementById('amount').focus();
		return false;
	}if(document.getElementById("function").value =='commDetails'){
		if(parseFloat(document.getElementById("commOnTransCharge").value) >100){
			alert('Commission On Transaction Charge Should not be greater than 100 %');
			document.getElementById('commOnTransCharge').focus();
			return false;
		}
	}	
	var anum=/(^\d+$)|(^\d+\.\d+$)/
	if(!anum.test(document.getElementById("discountOn").value)){
		alert('Percentage Discount On Gross Should be Proper');
		return false; //returns true or false depending on userinput
	}	
	if(!anum.test(document.getElementById("actual").value)){
		alert('Actual Discount Should be Proper');
		return false; //returns true or false depending on userinput
	}	
	if(!anum.test(document.getElementById("amount").value)){
		alert('Actual amount Should be Proper');
		return false; //returns true or false depending on userinput
	}	
	if(!anum.test(document.getElementById("percent").value)){
		alert('Percentage Discount On Basic Should be Proper');
		return false; //returns true or false depending on userinput
	}
	if(document.getElementById("function").value =='commDetails'){
		if(!anum.test(document.getElementById("commOnTransCharge").value)){
			alert('Commission On Transaction Charge Should be Proper');
			return false; //returns true or false depending on userinput
		}
	}
	document.getElementById("search-from-date").value = document.getElementById("search-from-date").value+" "+document.getElementById("validfromHH").value+":"+document.getElementById("validfromMM").value+":"+document.getElementById("validfromSS").value;
	document.getElementById("search-to-date").value = document.getElementById("search-to-date").value+" "+document.getElementById("validtoHH").value+":"+document.getElementById("validtoMM").value+":"+document.getElementById("validtoSS").value;
	if(document.getElementById("from-date").value!=""&&document.getElementById("from-date").value!=null){
		//alert("hi");
		//alert("me"+document.getElementById("from-date").value+"u");
		document.getElementById("from-date").value = document.getElementById("from-date").value;
		document.getElementById("startTime").value=document.getElementById("startDateHH").value+":"+document.getElementById("startDateMM").value+":"+document.getElementById("startDateSS").value;
	}
	else{
		document.getElementById("from-date").value = '';
		document.getElementById("startTime").value = '';
	}
	if(document.getElementById("to-date").value!=""&&document.getElementById("to-date").value!=null)
	{
		document.getElementById("to-date").value = document.getElementById("to-date").value;
		document.getElementById("endTime").value=document.getElementById("endDateHH").value+":"+document.getElementById("endDateMM").value+":"+document.getElementById("endDateSS").value;
	}
	else{
		document.getElementById("to-date").value = '';
		document.getElementById("endTime").value ='';
	}
	//alert(document.getElementById("to-date").value );
	window.document.forms[0].action="editOne.do";	
	window.document.forms[0].submit();
} 
function gotoEditStatusPartnerComm(id,status)
{
	document.getElementById("id").value = id;
	document.getElementById("status").value = status;
	//document.getElementById("remark").value = "Status has changed to "+status+" by "+username;
	//document.getElementById("partnerToEdit").value = partnerToEdit;
	window.document.forms[0].action="editStatus.do";	
	window.document.forms[0].submit();
}

function sweptables()
{
//commission_type
	var comtype = document.getElementById("commission_type").value;
	//alert();
	if(comtype=="P")
	{
		document.getElementById("fixpercentage").style="display:;";
		document.getElementById("variablecommission").style="display:none;";
	}
	else
	{
		document.getElementById("variablecommission").style="display:;";
		document.getElementById("fixpercentage").style="display:none;";
	}
}
</script>
<!-- 
	<style type="text/css" media="screen">@import "scripts/calendar-tas.css";</style>
	<script language="javascript" src="scripts/zapatec.js"></script>
	<script language="javascript" src="scripts/calendarDateInput.js"></script>
	<script language="javascript" src="scripts/calendar.js"></script>
	<script language="javascript" src="scripts/calendar-en.js"></script> -->
	
</head>
<body
	onload="onload1('<%=request.getParameter("carrier")%>','<%=request.getParameter("origin")%>','<%=request.getParameter("destination")%>','<%=request.getParameter("discountOn")%>','<%=request.getParameter("function")%>','<%=request.getParameter("partnerType")%>');">
<div class="container">
	<header>
		<jsp:include page="/WEB-INF/include-styles.jsp"/>
		<jsp:include page="/WEB-INF/header.jsp"/>
	</header>
</div>
<main>
	<div class="container">
			
  		
		<html:form action="/editOne">
			<input type="hidden" name="id" id="id" value="<%=request.getParameter("id")%>" />
			<input type="hidden" name="partnerID" id="partnerID" value="<%=request.getParameter("partnerID")%>" />
			<input type="hidden" name="domInter" id="domInter" value="<%=request.getParameter("domInter")%>" />
			<input type="hidden" name="function" id="function" value="<%=request.getParameter("function")%>" />
			<input type="hidden" name="discountType" id="discountType" value="<%=request.getParameter("discountType")%>" />
			<input type="hidden" name="from" id="from" value="<%=request.getParameter("from")%>" />
			<input type="hidden" name="to" id="to" value="<%=request.getParameter("to")%>" />
			<input type="hidden" name="percentCommOnBasic" id="percentCommOnBasic" value="<%=percentCommOnBasic%>" />
			<input type="hidden" name="percentCommOnGross" id="percentCommOnGross" value="<%=percentCommOnGross%>" />
			<input type="hidden" name="actualComm1" id="actualComm1" value="<%=actualComm%>" />
			<input type="hidden" name="amountComm1" id="amountComm1" value="<%=amountComm%>" />
			<input type="hidden" name="activateStatus" id="activateStatus" value="<%=activateStatus%>" />
			<input type="hidden" name="status" id="status" value="" />
			<input type="hidden" name="partnerToEdit" id="partnerToEdit" value="<%=request.getParameter("partnerToEdit")%>" />
			<input type="hidden" name="partnerType" id="partnerType" value="<%=partnerType%>" />
			<input type="hidden" name="correspondingId" id="correspondingId" value="<%=request.getParameter("correspondingId")%>" />
			<input type="hidden" name="carrierParam" id="carrierParam" value="<%=carrierParam%>" />
			<input type="hidden" name="comtype" id="comtype" value="<%=commissiontype%>" />
			
			<div class="row">
				<div class="col-md-12">
					<table class="datatable table table-bordered table-striped">
						<tr><td width="33%">Flight</td>
						<td width="34%"><%=session.getAttribute("partnerName").toString()%><%=DiscType %></td>
						<td width="33%"><%=DomInterFlag%></td></tr>
					</table>
				</div>
			</div>
			
			<div class="row">
				<div class="col-md-12">
					<table class="datatable table table-bordered table-striped" >
						<tr>
							<td width="24%">Carrier</td>
							<td width="1%">:</td>
							<td width="25%">
								<input name="carrier" id="carrier" type="text" size="20"
									value="<%=request.getParameter("carrier").toString()%>"
									<%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
									readonly="readonly" <%} %> readonly/>
							
							</td>
							<td width="24%">Commission Type</td>
							<td width="1%">:</td>
							<td width="25%">
							
								<select name="commission_type" id="commission_type" <%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
									disabled="disabled" <%} %> onchange="sweptables()" >
									<option <%=fixselected %> value="P">Fixed Percentage</option>
									<option <%=variableselected %> value="V">Variable</option>
								</select>
							</td>
						</tr>
						<tr style="display: none">
							<td>Origin</td>
							<td>:</td>
							<td>
								<input name="origin" id="origin" type="text" size="20" value="<%=request.getParameter("origin").toString()%>"
									<%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
									 readonly="readonly" <%} %> />
								
							</td>
							<td>Destination</td>
							<td>:</td>
							<td>
								<input name="destination" id="destination" type="text" size="20" value="<%=request.getParameter("destination").toString()%>"
									<%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
								readonly="readonly" <%} %> />
							</td>
						</tr>
						<tr>
							<td>Valid From</td>
							<td>:</td>
							<td nowrap="nowrap">
								<input type="text" size="8" name="validfrom" id="search-from-date"
								 value="<%=validFrom%>" data-date-format="yyyy-MM-dd" />
								
								<select name="validfromHH" id="validfromHH">xxxxxxxxxxx
									<option value="<%=dateSplit[0]%>">
										<b><%=dateSplit[0]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 23; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								:
								<select name="validfromMM" id="validfromMM">
									<option value="<%=dateSplit[1]%>">
										<b><%=dateSplit[1]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
:
								<select name="validfromSS" id="validfromSS">
									<option value="<%=dateSplit[2]%>">
										<b><%=dateSplit[2]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								<br>
								<span class="ft10">YYYY-MM-DD HH:MM:SS</span>
							</td>
							<td>Valid Till</td>
							<td>:</td>
							<td nowrap="nowrap">
								<input type="text" name="validto"
								 id="search-to-date" value="<%=validTo%>" data-date-format="yyyy-mm-dd" />
								
								<select name="validtoHH" id="validtoHH">
									<option value="<%=dateSplitTo[0]%>">
										<b><%=dateSplitTo[0]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 23; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								:
								<select name="validtoMM" id="validtoMM">
									<option value="<%=dateSplitTo[1]%>">
										<b><%=dateSplitTo[1]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								:
								<select name="validtoSS" id="validtoSS">
									<option value="<%=dateSplitTo[2]%>">
										<b><%=dateSplitTo[2]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								<br>
								<span class="ft10">YYYY-MM-DD HH:MM:SS</span>
							</td>
						</tr>
						<tr style="display: none">
							<td>Start Date
								<%if (!request.getParameter("function").equalsIgnoreCase("discDetails")) {%>
									<a href="#" onclick="document.getElementById('startDate').value='';document.getElementById('startDateHH').value='';document.getElementById('startDateMM').value='';">(Reset)</a>
								<%}%>
							</td>
							<td>:</td>
							<td nowrap="nowrap">
								<input type="text" name="startDate" id="from-date" value="<%=start%>"  data-date-format="yyyy-mm-dd"  />
								
								<br>
								<span class="ft10">YYYY-MM-DD</span>
							</td>
							<td>
								End Date
								<%if (!request.getParameter("function").equalsIgnoreCase("discDetails")) {%>
									<a href="#" onclick="document.getElementById('endDate').value='';document.getElementById('endDateHH').value='';document.getElementById('endDateMM').value='';">(Reset)</a>
								<%}%>
							</td>
							<td>:</td>
							<td nowrap="nowrap">
								<input type="text" onfocus="this.blur()" name="endDate" id="to-date" value="<%=end%>" data-date-format="yyyy-mm-dd"  />
								
								<br>
								<span class="ft10">YYYY-MM-DD</span>
							</td>
						</tr>
						<tr style="display: none">
							<td>Start Time</td>
							<td>:</td>
							<td>
								<input name="startTime" id="startTime" type="hidden" size="20" value="<%=request.getParameter("startTime").toString()%>" />
								<select name="startDateHH" id="startDateHH">
									<option value="<%=dateSplitstart[0]%>">
										<b><%=dateSplitstart[0]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 23; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								:
								<select name="startDateMM" id="startDateMM">
									<option value="<%=dateSplitstart[1]%>">
										<b><%=dateSplitstart[1]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								:
								<select name="startDateSS" id="startDateSS">
									<option value="<%=dateSplitstart[2]%>">
										<b><%=dateSplitstart[2]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								<br>
								<span class="ft10">HH : MM : SS</span>
							</td>
							<td>End Time</td>
							<td>:</td>
							<td>
								<input name="endTime" id="endTime" type="hidden" size="20" value="<%=request.getParameter("endTime").toString()%>" />
								<select name="endDateHH" id="endDateHH">
									<option value="<%=dateSplitend[0]%>">
										<b><%=dateSplitend[0]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 23; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								:
								<select name="endDateMM" id="endDateMM">
									<option value="<%=dateSplitend[1]%>">
										<b><%=dateSplitend[1]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								:
								<select name="endDateSS" id="endDateSS">
									<option value="<%=dateSplitend[2]%>">
										<b><%=dateSplitend[2]%></b>
									</option>
									<option value="">
										<b>---</b>
									</option>
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								<br>
								<span class="ft10">HH : MM : SS</span>
							</td>
						</tr>
						

						
						
					</table>
					
					<table class="datatable table table-bordered table-striped" id="fixpercentage">
						<tr>
							<td width="24%">On Gross</td>
							<td width="1%">:</td>
							<td width="25%">
								<input name="discountOn" id="discountOn" size="20" value="<%=request.getParameter("discountOn").toString()%>" />
								<span>%</span>
								<%if (request.getParameter("function").equalsIgnoreCase("discDetails")&&!partnerType.equalsIgnoreCase("ap")) {%>
									<br>
									<span>Discount (OnGross) % should not greater than <%=percentCommOnGross%></span>
								<%}%>
							</td>
							<td width="24%">On Basic</td>
							<td width="1%">:</td>
							<td width="25%">
								<input name="percent" id="percent" size="20" value="<%=request.getParameter("percent").toString()%>" />
								<span>%</span>
								<%if (request.getParameter("function").equalsIgnoreCase("discDetails")&&!partnerType.equalsIgnoreCase("ap")) {%>
									<br>
									<span>Discount (OnBasic) % should not greater than <%=percentCommOnBasic%></span>
								<%}%>
							</td>
						</tr>
						<tr>
							<td>Actual Discount</td>
							<td>:</td>
							<td>
								<input name="actual" id="actual" type="text" size="20"value="<%=request.getParameter("actual").toString()%>" />
								<span>Rs</span>
								<%if (request.getParameter("function").equalsIgnoreCase("discDetails")&&!partnerType.equalsIgnoreCase("ap")) {%>
									<br>
									<span>Discount (OnActual) Actual should not greater than <%=actualComm%></span>
								<%}%>
							</td>
							<td></td>
							<td></td>
							<td>
								<input name="amount" id="amount" type="hidden" size="20"value="<%=request.getParameter("amount").toString()%>" />
							</td>
						</tr>
						<tr>
							<td>Flight No.</td>
							<td>:</td>
							<td>
								<input name="flightNum" id="flightNum" type="text" size="20" 
								value="<%=request.getParameter("flightNum").toString()%>" />
							</td>
							<%if (request.getParameter("function").equalsIgnoreCase("discDetails")) {%>
								<td colspan="3"></td>
							<%} else if (request.getParameter("function").equalsIgnoreCase("commDetails")) {%>
								<td>Comm on Trans</td>
								<td>:</td>
								<td>
									<input name="commOnTransCharge" id="commOnTransCharge" type="text" size="20" value="<%=request.getParameter("commOnTransCharge").toString()%>" />
									<span>%</span>
								</td>
							<%}%>
						</tr>
						<tr>
							<td>Flight No. From</td>
							<td>:</td>
							<td>
								<input name="flightNumFrom" id="flightNumFrom" type="text" size="20" 
								value="<%=request.getParameter("flightNumFrom").toString()%>" <%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
								readonly="readonly" <%} %> />
							</td>
							<td>Flight No. To</td>
							<td>:</td>
							<td>
								<input name="flightNumTo" id="flightNumTo" type="text" size="20" 
								value="<%=request.getParameter("flightNumTo").toString()%>" <%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
								readonly="readonly" <%} %> />
							</td>
						</tr>
						<tr>
							<td>Class</td>
							<td>:</td>
							<td>
								<input name="classType" id="classType" type="text" size="20" 
								value="<%=request.getParameter("classType").toString()%>" <%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
								readonly="readonly" <%} %> />
							</td>
							<td>Class Exception</td>
							<td>:</td>
							<td>
								<input name="classException" id="classException" type="text" size="20" 
								value="<%=request.getParameter("classException").toString()%>" <%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
								readonly="readonly" <%} %> />
							</td>
						</tr>
						<tr>
							<td>Origin Exception</td>
							<td>:</td>
							<td>
								<input name="originException" id="originException" type="text" size="20" 
								value="<%=request.getParameter("originException").toString()%>" <%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
								readonly="readonly" <%} %> />
							</td>
							<td>Destination Exception</td>
							<td>:</td>
							<td>
								<input name="destinationException" id="destinationException" type="text" size="20" 
								value="<%=request.getParameter("destinationException").toString()%>" <%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
								readonly="readonly" <%} %> />
							</td>
						</tr>
					</table>
					
					<table class="datatable table table-bordered table-striped" id="variablecommission">	
						<tr>
							<td width="24%"> <%if(partnerType.equalsIgnoreCase("ap")){%> &nbsp; <%} else { %> Agent Share(%) <%}%></td>
							<td width="1%"><%if(partnerType.equalsIgnoreCase("ap")){%> &nbsp; <%} else { %> : <%}%></td>
							<td width="25%" >
								<input name="dsashare" id="dsashare" <%if(partnerType.equalsIgnoreCase("ap")){%>type="hidden" <%} else { %> type="text" <%}%> size="20" value="<%=dsa_share%>" <%if(partnerType.equalsIgnoreCase("ap")){%>
								readonly="readonly" <%} %> />
							</td>
							<td width="24%"><%if(partnerType.equalsIgnoreCase("ap")){%>
								Company Share(%) <%} else { %> &nbsp; <%} %></td>
							<td width="1%">&nbsp;</td>
							<td width="25%">&nbsp;
								<input name="ourshare" id="ourshare" <%if(partnerType.equalsIgnoreCase("dsa")){%>
								type="hidden" <%} else { %> type="text" <%} %> size="20" value="<%=our_share%>" />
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
								<html:button styleClass="btn btn-primary"
									property="update" value="Update"
									onclick="javascript:submitAction()" />
							</td>
							<td>
								<html:button styleClass="btn btn-primary"
									value="Back" property="back"
									onclick="javascript:history.go(-1)" />
							</td>
						</tr>
					</table>
				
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