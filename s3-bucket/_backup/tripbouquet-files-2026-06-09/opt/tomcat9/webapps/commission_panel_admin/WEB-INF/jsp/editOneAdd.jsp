<%@page import="com.dev.dbutil.Common"%>
<%@ page import="java.util.Date,java.text.*"%>
<%@ page import="java.util.ArrayList,com.dev.action.DsaBO"%>

<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>

<%
try
{
	//System.out.println("carrier " + request.getParameter("carrier"));
			///ArrayList carrier = new ArrayList();
			//ArrayList airport = new ArrayList();
			DsaBO dsaBO = new DsaBO();
			//carrier = dsaBO.getCarriers();
			//airport = dsaBO.getAirport();
			//System.out.println(carrier);
			//System.out.println(airport);
			String partnerID = request.getParameter("partnerID") != null ? request.getParameter("partnerID").toString() : "";
			//System.out.println("partnerID = "+partnerID);
			String function = request.getParameter("function") != null ? request.getParameter("function").toString() : "";
			String partnerType = request.getParameter("partnerType").toString() != null ? request.getParameter("partnerType").toString() : "";
			String carrierParam = request.getParameter("carrierParam") != null ? request.getParameter("carrierParam")
			.toString() : "all";
			
			String commissiontype="V";
			String dsa_share="100";
			String our_share="0";
			
			
			
			if(session.getAttribute("ourShare")!=null)
				our_share = session.getAttribute("ourShare").toString();
			
			//System.out.println("our_share " + our_share);
%>

<!doctype html>
<html>
<head>
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<title>OariHolidays</title>
	<script type="text/javascript">
	function submitAction(){
	//alert(document.forms[0].partnerID[document.forms[0].partnerID.selectedIndex].value);
		//if(document.forms[0].partnerID[document.forms[0].partnerID.selectedIndex].value =='all'||document.forms[0].partnerID[document.forms[0].partnerID.selectedIndex].value ==null){
		//	alert('Kindly select Partner Name');
		//	document.getElementById('partnerID').focus();
		//	return false;
		//}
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
		var CommOrDisc = '<%=function%>';
		//alert(CommOrDisc);
		if(document.getElementById("percent").value ==''||document.getElementById("percent").value ==null){
			alert('value is null');
			document.getElementById("percent").value =0;
		}
		if(document.getElementById("discountOn").value ==''||document.getElementById("discountOn").value ==null){
			alert('value is null');
			document.getElementById("discountOn").value =0;
		}
		if(document.getElementById("actual").value ==''||document.getElementById("actual").value ==null){
			document.getElementById("actual").value =0;
		}
		if(document.getElementById("amount").value ==''||document.getElementById("amount").value ==null){
			document.getElementById("amount").value =0;
		}
		if(document.getElementById("commOnTransCharge").value ==''||document.getElementById("commOnTransCharge").value ==null){
			//alert('commOnTransCharge value is null');
			document.getElementById("commOnTransCharge").value =100;
		}
		if(parseFloat(document.getElementById("discountOn").value) >50){
			alert('Percentage Discount On Gross Should not be greater than 50%');
			document.getElementById('discountOn').focus();
			return false;
		}
		else if( !(CommOrDisc == 'commDetails')&& !( parseFloat(document.getElementById("discountOn").value) >=0.1 || parseFloat(document.getElementById("discountOn").value) == 0) ){
			alert('Percentage Discount On Gross Should be greater than or equal to 1%');
			document.getElementById('discountOn').focus();
			return false;
		}
		else if(parseFloat(document.getElementById("percent").value) >50){
			alert('Percentage Discount On Basic Should not be greater than 50%');
			document.getElementById('percent').focus();
			return false;
		}
		else if( !(CommOrDisc == 'commDetails') && !( parseFloat(document.getElementById("percent").value) >=0.1 || parseFloat(document.getElementById("percent").value) == 0) ){
			alert('Percentage Discount On Basic Should be greater than or equal to 1%');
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
		}
		else if(parseFloat(document.getElementById("commOnTransCharge").value) >100){
			alert('Commission On Transaction Charge Should not be greater than 100 %');
			document.getElementById('commOnTransCharge').focus();
			return false;
		}
		else if(document.getElementById("flightNum").value ==''){
			alert('flight No. Should not be blank');
			document.getElementById('flightNum').focus();
			return false;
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
		if(!anum.test(document.getElementById("commOnTransCharge").value)){
			alert('Commission On Transaction Charge Should be Proper');
			return false; //returns true or false depending on userinput
		}
		document.getElementById("search-from-date").value = document.getElementById("search-from-date").value+" "+document.getElementById("validfromHH").value+":"+document.getElementById("validfromMM").value+":"+document.getElementById("validfromSS").value;
		document.getElementById("search-to-date").value = document.getElementById("search-to-date").value+" "+document.getElementById("validtoHH").value+":"+document.getElementById("validtoMM").value+":"+document.getElementById("validtoSS").value;
		//alert("mestartDateHH"+document.getElementById("startDateHH").value+"u");
		//if(document.getElementById("startDateHH").value==""||document.getElementById("startDateHH").value==null){
		//	document.getElementById("startDateHH").value = '00';
		//	document.getElementById("startDateMM").value = '00';
		//	document.getElementById("startDateSS").value = '00';
		//}
		//if(document.getElementById("endDateHH").value==""||document.getElementById("endDateHH").value==null){
		//	document.getElementById("endDateHH").value = '23';
		//	document.getElementById("endDateMM").value = '59';
		//	document.getElementById("endDateSS").value = '59';
		//}
		if(document.getElementById("from-date").value!=""){
			//alert("me"+document.getElementById("from-date").value+"u");
			if(document.getElementById("startDateHH").value==""||document.getElementById("startDateHH").value==null){
				document.getElementById("startDateHH").value = '00';
			}
			if(document.getElementById("startDateMM").value==""||document.getElementById("startDateMM").value==null){
				document.getElementById("startDateMM").value = '00';
			}
			if(document.getElementById("startDateSS").value==""||document.getElementById("startDateSS").value==null){
				document.getElementById("startDateSS").value = '00';
			}
			document.getElementById("from-date").value = document.getElementById("from-date").value;
			document.getElementById("startTime").value = document.getElementById("startDateHH").value+":"+document.getElementById("startDateMM").value+":"+document.getElementById("startDateSS").value;
			//alert("me2"+document.getElementById("from-date").value+"u");
		}	
		else{
			document.getElementById("from-date").value = '';
			document.getElementById("startTime").value = '';
		}
		if(document.getElementById("to-date").value!=""){
			if(document.getElementById("endDateHH").value==""||document.getElementById("endDateHH").value==null){
				document.getElementById("endDateHH").value = '23';
			}
			if(document.getElementById("endDateMM").value==""||document.getElementById("endDateMM").value==null){
				document.getElementById("endDateMM").value = '59';
			}
			if(document.getElementById("endDateSS").value==""||document.getElementById("endDateSS").value==null){
				document.getElementById("endDateSS").value = '59';
			}
			document.getElementById("to-date").value = document.getElementById("to-date").value;
			document.getElementById("endTime").value =document.getElementById("endDateHH").value+":"+document.getElementById("endDateMM").value+":"+document.getElementById("endDateSS").value;
		}	
		else{
			document.getElementById("to-date").value = '';
			document.getElementById("endTime").value ='';
		}
		//alert(document.getElementById("search-from-date").value);
		//alert(document.getElementById("startTime").value);
		window.document.forms[0].action="editOneAdd.do";	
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
	function onload1(){
		//alert(partnerID);
		//alert(document.forms[0].partnerID[document.forms[0].partnerID.selectedIndex].value);
		//document.forms[0].partnerID[document.forms[0].partnerID.selectedIndex].value = partnerID;
		//alert(document.forms[0].partnerID[document.forms[0].partnerID.selectedIndex].value);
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
	function amountCheckFormat(amount){
		var anum=/(^\d+$)|(^\d+\.\d+$)/
		if(!anum.test(amount)){
			alert("Kindly Enter valid amount");
		}
		//return anum.test(amount) //returns true or false depending on userinput
	}
</script>

<!-- 	<style type="text/css" media="screen">@import "scripts/calendar-tas.css";</style>
	<script language="javascript" src="scripts/zapatec.js"></script>
	<script language="javascript" src="scripts/calendarDateInput.js"></script>
	<script language="javascript" src="scripts/calendar.js"></script>
	<script language="javascript" src="scripts/calendar-en.js"></script> -->
	
</head>
<body onload="onload1()">
<div class="container">
	<header>
		<jsp:include page="/WEB-INF/include-styles.jsp"/>
		<jsp:include page="/WEB-INF/header.jsp"/>
	</header>
</div>
<main>
	<div class="container">
		<%
		Common com = new Common();
		String servdatnew = com.getCurrentDate("yyyy-MM-dd");
		String DiscType = "";
		if(request.getParameter("discountType") != null && function.equalsIgnoreCase("discDetails"))
		{
			DiscType = request.getParameter("discountType");
			DiscType = " - "+DiscType;
		}
		
		String domInter = "D";
		if(request.getParameter("domInter") != null)
			domInter = request.getParameter("domInter");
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
  		
		<html:form action="/editOneAdd" focus="carrier">
			<input type="hidden" name="id" id="id" value="<%=request.getParameter("id")%>" />
			<input type="hidden" name="partnerID" id="partnerID" value="<%=request.getParameter("partnerID")%>" />
			<input type="hidden" name="domInter" id="domInter" value="<%=request.getParameter("domInter")%>" />
			<input type="hidden" name="function" id="function" value="<%=request.getParameter("function")%>" />
			<input type="hidden" name="discountType" id="discountType" value="<%=request.getParameter("discountType")%>" />
			<input type="hidden" name="from" id="from" value="<%=request.getParameter("from")%>" />
			<input type="hidden" name="to" id="to" value="<%=request.getParameter("to")%>" />
			<input type="hidden" name="activateStatus" id="activateStatus" value="<%=request.getParameter("activateStatus")%>" />
			<input type="hidden" name="partnerType" id="partnerType" value="<%=partnerType%>" />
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
					<table class="datatable table table-bordered table-striped">
						<tr>
							<td width="24%">Carrier</td>
							<td width="1%">:</td>
							<td width="25%">
								<select name="carrier" id="carrier">
									<% if(request.getParameter("domInter").equalsIgnoreCase("D")){%>
										<option value="I5" >Air Asia India</option>
										<option value="LB" >Air Costa</option>
										<option value="AI" >Air India</option>
										<option value="IX" >Air India Express</option>
										<option value="G8" >GoAir</option>
										<option value="6E" >Indigo</option>
										<option value="SG" >SpiceJet</option>
										<option value="2T" >Truejet</option>
										<option value="UK" >Vistara</option>
									<% } else{%>
										<option value="SU" >Aeroflot</option>
										<option value="G9" >Air Arabia</option>
										<option value="AK" >Air Asia</option>
										<option value="I5" >Air Asia India</option>
										<option value="AB" >Air Berlin</option>
										<option value="AC" >Air Canada</option>
										<option value="CA" >Air China Limited</option>
										<option value="LB" >Air Costa</option>
										<option value="AF" >Air France</option>
										<option value="AI" >Air India</option>
										<option value="IX" >Air India Express</option>
										<option value="JS" >Air Koryo</option>
										<option value="MK" >Air Mauritius</option>
										<option value="SW" >Air Namibia</option>
										<option value="NZ" >Air New Zealand</option>
										<option value="FJ" >Air Pacific</option>
										<option value="OP" >Air Pegasus</option>
										<option value="HM" >Air Seychelles</option>
										<option value="AS" >Alaska Airlines</option>
										<option value="AZ" >AlItalia</option>
										<option value="AA" >American Airlines</option>
										<option value="OZ" >Asiana</option>
										<option value="OS" >Austrian</option>
										<option value="BG" >Biman</option>
										<option value="BA" >British Airways</option>
										<option value="BD" >British Midland</option>
										<option value="SN" >Brussels Airlines</option>
										<option value="CX" >Cathay Pacific</option>
										<option value="CI" >China Airlines</option>
										<option value="MU" >China Eastern</option>
										<option value="CZ" >China Southern Airlines</option>
										<option value="CO" >Continental Airlines</option>
										<option value="OU" >Croatia Airlines</option>
										<option value="CY" >Cyprus Airways</option>
										<option value="DL" >Delta Air Lines</option>
										<option value="MS" >EgyptAir</option>
										<option value="EK" >Emirates</option>
										<option value="ET" >Ethiopian Airlines</option>
										<option value="EY" >Etihad Airways</option>
										<option value="AY" >Finnair</option>
										<option value="FZ" >Fly Dubai</option>
										<option value="TZ" >Fly Scoot Air</option>
										<option value="G8" >GoAir</option>
										<option value="GF" >Gulf Air</option>
										<option value="HR" >Hahn Air</option>
										<option value="6E" >Indigo</option>
										<option value="IR" >Iran Air</option>
										<option value="EP" >Iran Aseman Airlines</option>
										<option value="JL" >Japan Airlines</option>
										<option value="R5" >Jordan Aviation</option>
										<option value="KQ" >Kenya Airways</option>
										<option value="KL" >KLM</option>
										<option value="KE" >Korean Air</option>
										<option value="KU" >Kuwait Airways</option>
										<option value="LH" >Lufthansa</option>
										<option value="W5" >Mahan Air</option>
										<option value="MH" >Malaysia Airlines</option>
										<option value="OD" >Malindo Air</option>
										<option value="MJ" >Mihin Lanka Airline</option>
										<option value="NP" >Nepal Airlines</option>
										<option value="NW" >Northwest Airlines</option>
										<option value="WY" >Oman Air</option>
										<option value="H9" >Pegasus Airlines</option>
										<option value="PK" >PIA</option>
										<option value="QF" >Qantas</option>
										<option value="QR" >Qatar Airways</option>
										<option value="BI" >Royal Brunei</option>
										<option value="RJ" >Royal Jordanian</option>
										<option value="RA" >Royal Nepal Airlines</option>
										<option value="SV" >Saudi Arabian Airlines</option>
										<option value="FM" >Shanghai Airlines</option>
										<option value="S7" >Siberia Airlines</option>
										<option value="SQ" >Singapore Airlines</option>
										<option value="SA" >South African Airlines</option>
										<option value="JK" >Spanair</option>
										<option value="SG" >SpiceJet</option>
										<option value="UL" >SriLankan</option>
										<option value="SD" >Sudan Airways</option>
										<option value="PY" >Surinam Airways</option>
										<option value="LX" >SWISS</option>
										<option value="RB" >SyrianAir</option>
										<option value="TG" >Thai Airways</option>
										<option value="TR" >Tiger Airways</option>
										<option value="GE" >TransAsia Airways</option>
										<option value="2T" >Truejet</option>
										<option value="TK" >Turkish Airlines</option>
										<option value="PS" >Ukraine International Airlines</option>
										<option value="UA" >United Airlines</option>
										<option value="US" >US Airways</option>
										<option value="VA" >Ventura Air</option>
										<option value="VN" >Vietnam Airlines</option>
										<option value="VS" >Virgin Atlantic</option>
										<option value="DJ" >Virgin Blue</option>
										<option value="VK" >Virgin Nigeria</option>
										<option value="UK" >Vistara</option>
									<%} %>
									<option value="Rest" selected="selected" >Rest Of Airlines</option>
								</select>
							</td>
							<td width="24%">Commission Type</td>
							<td width="1%">:</td>
							<td width="25%">
							
								
								<select name="commission_type" id="commission_type" onchange="sweptables()" >
									<option selected value="V">Variable</option>
									<option  value="P">Fixed Percentage</option>
								</select>
							</td>
						</tr>
						<tr style="display:none"> 
							<td>Origin</td>
							<td>:</td>
							<td>
								<input name="origin" id="origin" type="text" size="20" value="<%=request.getParameter("origin").toString()%>" />
							</td>
							<td>Destination</td>
							<td>:</td>
							<td>
								<input name="destination" id="destination" type="text" size="20" value="<%=request.getParameter("destination").toString()%>" />
							</td>
						</tr>
						<tr>
							<td>Valid From</td>
							<td>:</td>
							<td nowrap="nowrap">
								<input type="text" size="8" name="validfrom" id="search-from-date" value="<%=servdatnew%>"   data-date-format="yyyy-MM-dd"/>
								
								<select name="validfromHH" id="validfromHH">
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
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								<br>
								<span>YYYY-MM-DD HH:MM:SS</span>
							</td>
							<td>Valid Till</td>
							<td>:</td>
							<td nowrap="nowrap">
								<input type="text" size="8" name="validto" id="search-to-date" value="<%=servdatnew%>" data-date-format="yyyy-mm-dd" />
								
								<select name="validtoHH" id="validtoHH">
									<%for (int i = 0; i <= 22; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
									<option value="23" selected="selected">23</option>
								</select>
								:
								<select name="validtoMM" id="validtoMM">
									<%for (int i = 0; i <= 58; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
									<option value="59" selected="selected">59</option>
								</select>
								:
								<select name="validtoSS" id="validtoSS">
									<%for (int i = 0; i <= 58; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
									<option value="59" selected="selected">59</option>
								</select>
								<br>
								<span>YYYY-MM-DD HH:MM:SS</span>
							</td>
						</tr>
						<tr style="display:none">
							<td>Start Date <a href="#" onclick="document.getElementById('startDate').value='';document.getElementById('startDateHH').value='';document.getElementById('startDateMM').value='';">(Reset)</a></td>
							<td>:</td>
							<td nowrap="nowrap">
								<input type="text" class="ft02" name="startDate" id="from-date" value="" data-date-format="yyyy-mm-dd" />
								
								<br>
								<span>YYYY-MM-DD HH:MM</span>
							</td>
							<td>End Date <a href="#" onclick="document.getElementById('endDate').value='';document.getElementById('endDateHH').value='';document.getElementById('endDateMM').value='';">( Reset)</a></td>
							<td>:</td>
							<td nowrap="nowrap">
								<input type="text" name="endDate" id="to-date" value="" data-date-format="yyyy-mm-dd"/>
								
								
								<br>
								<span>YYYY-MM-DD</span>
							</td>
						</tr>
						<tr style="display:none">
							<td>Start Time</td>
							<td>:</td>
							<td>
								<input name="startTime" id="startTime" type="hidden" size="20" value="" />
								<select name="startDateHH" id="startDateHH">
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
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
								</select>
								<br>
								<span>HH : MM : SS</span>
							</td>
							<td>End Time</td>
							<td>:</td>
							<td>
								<input name="endTime" id="endTime" type="hidden" size="20" value="" />
								<select name="endDateHH" id="endDateHH">
									<option value="" selected="selected" />
									<%for (int i = 0; i <= 23; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
									<option value="23" selected="selected">23</option>
								</select>
								:
								<select name="endDateMM" id="endDateMM">
									<option value="" selected="selected" />
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
									<option value="59" selected="selected">59</option>
								</select>
								:
								<select name="endDateSS" id="endDateSS">
									<option value="" selected="selected" />
									<%for (int i = 0; i <= 59; i++) {
										String j = "" + i;
										if (i < 10)
											j = "0" + j;
										%>
										<option value="<%=j%>"><%=j%></option>
									<%}%>
									<option value="59" selected="selected">59</option>
								</select>
								<br>
								<span>HH : MM : SS</span>
							</td>
						</tr>
					</table>
					
					<table class="datatable table table-bordered table-striped" id="fixpercentage">
						<tr>
							<td width="24%">On Gross</td>
							<td width="1%">:</td>
							<td width="25%">
								<input name="discountOn" id="discountOn" size="20" value="0"/>
								<span>%</span>
							</td>
							<td width="24%">On Basic</td>
							<td width="1%">:</td>
							<td width="25%">
								<input name="percent" id="percent" size="20" value="0" />
								<span>%</span>
							</td>
						</tr>
						<tr>
							<td>Actual Discount</td>
							<td>:</td>
							<td>
								<input name="actual" id="actual" type="text" size="20" value="0" />
								<span>Rs</span>
							</td>
							<td></td>
							<td></td>
							<td>
								<input name="amount" id="amount" type="hidden" size="20" value="0" />
							</td>
						</tr>
						<tr>
							<td>Flight No.</td>
							<td>:</td>
							<td>
								<input name="flightNum" id="flightNum" type="text" size="20" value="0" />
							</td>
							<td>Comm on Trans</td>
							<td>:</td>
							<td>
								<input name="commOnTransCharge" id="commOnTransCharge" type="text" size="20" value="0" />
								<span>%</span>
							</td>
						</tr>
						<tr>
							<td>Flight No. From</td>
							<td>:</td>
							<td>
								<input name="flightNumFrom" id="flightNumFrom" type="text" size="20" value="0" />
							</td>
							<td>Flight No. To</td>
							<td>:</td>
							<td>
								<input name="flightNumTo" id="flightNumTo" type="text" size="20" value="0" />
							</td>
						</tr>
						<tr>
							<td>Class</td>
							<td>:</td>
							<td>
								<input name="classType" id="classType" type="text" size="20" value="" />
							</td>
							<td>Class Exception</td>
							<td>:</td>
							<td>
								<input name="classException" id="classException" type="text" size="20" value="" />
							</td>
						</tr>
						<tr>
							<td>Origin Exception</td>
							<td>:</td>
							<td>
								<input name="originException" id="originException" type="text" size="20" value="" />
							</td>
							<td>Destination Exception</td>
							<td>:</td>
							<td>
								<input name="destinationException" id="destinationException" type="text" size="20" value="" />
							</td>
						</tr>
					</table>
					
					<table class="datatable table table-bordered table-striped" id="variablecommission">	
						<tr>
							<td width="24%"></td>
							<td width="1%"></td>
							<td width="25%">
								<input name="dsashare" id="dsashare" type="hidden" size="20" value="<%= dsa_share%>"  readonly style="background: #eee; border: 0"/>
							</td>
							<td width="24%">Company Share(%)</td>
							<td width="1%"></td>
							<td width="25%">
								<input name="ourshare" id="ourshare" type="text" size="20" value="<%= our_share%>" />
							</td>
						</tr>
					</table>
				</div>
	  		</div>
			<div class="row">
				<div class="col-md-4">&nbsp;</div>
				<div class="col-md-4">
					<table class="datatable table table-bordered table-striped">							
						<tr>
							<td>
								<html:button styleClass="btn btn-primary" value="Add" onclick="javascript:submitAction()" property="add" />
							</td>
							<td></td>
							<td>
								<html:button styleClass="btn btn-primary" value="Back" property="back" onclick="javascript:history.go(-1)" />
							</td>
						</tr>
					</table>
				
				</div>
				
				<div class="col-md-4">&nbsp;</div>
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