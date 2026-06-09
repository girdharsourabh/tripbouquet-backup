
<%@page import="com.dev.dbutil.Common"%>
<%@page import="org.apache.log4j.Logger"%>
<%@ page import="java.util.Date,java.text.*"%>
<%@ page import="java.util.ArrayList,com.dev.action.DsaBO"%>

<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>


	<%
	
	Logger logger = Common.getLog("/log4j.xml", "DSAnWhiteLable");
	
	ArrayList commForDiscount = new ArrayList();
	DsaBO dsaBO = new DsaBO();
	String domInter = "D";
	if(request.getParameter("domInter") != null)
		domInter = request.getParameter("domInter");
	String activateStatus = request.getParameter("activateStatus").toString() != null ? request.getParameter("activateStatus").toString() : "All";
	commForDiscount = dsaBO.getCommForDiscount(request.getParameter("correspondingId"),domInter,logger);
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
	
	String percentCommOnBasic = "0";
	String percentCommOnGross = "0";
	String actualComm = "0";
	String amountComm = "0";
	String dsa_share_admin="0";
	
	String commissiontype=request.getParameter("commissiontype");
	String dsa_share=request.getParameter("dsa_share");
	String our_share=request.getParameter("our_share");
	
	
	if (commForDiscount.size() > 0) {
		percentCommOnBasic = commForDiscount.get(0).toString();
		percentCommOnGross = commForDiscount.get(1).toString();
		actualComm = commForDiscount.get(2).toString();
		amountComm = commForDiscount.get(3).toString();
		dsa_share_admin=commForDiscount.get(4).toString();
	}
	String validFrom = request.getParameter("validfrom").toString();
	String validFromSplit[] = validFrom.split(" ");
	validFrom = validFromSplit[0];
	String dateSplit[];
	if (validFromSplit[1].split(":").length < 3) {
		validFromSplit[1] = validFromSplit[1] + ":00";
		dateSplit = validFromSplit[1].split(":");
	} else {
		dateSplit = validFromSplit[1].split(":");
	}
	String validTo = request.getParameter("validto").toString();
	String validToSplit[] = validTo.split(" ");
	validTo = validToSplit[0];
	String dateSplitTo[] = validToSplit[1].split(":");
	String start = request.getParameter("startDate").toString().trim();
	String startTime = request.getParameter("startTime").toString().trim();
	String startSplit[] = new String[2];
	String dateSplitstart[] = new String[3];
	try{
		if (!start.equals("") && start != null) {
			if(startTime.length()<7){
				dateSplitstart[0] = "00";
				dateSplitstart[1] = "00";
				dateSplitstart[2] = "00";
			}else{
				startSplit = start.split(" ");
				start = startSplit[0];
				dateSplitstart = startTime.split(":");
			}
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
			}
			function onload1(carrier,origin,destination,discountOn){
				document.getElementById("carrier").value =carrier ;
				if(origin==''){
					document.getElementById("origin").value =origin ;
				}
				else
					document.getElementById("origin").value =origin ;
				if(destination=='')	{
					document.getElementById("destination").value =destination;
				}
				else
					document.getElementById("destination").value =destination ;
					document.getElementById("discountOn").value =discountOn ;
					document.getElementById("carrier").disabled='disabled';
					document.getElementById("origin").disabled='disabled';
					document.getElementById("destination").disabled='disabled';
					document.getElementById("validfrom").disabled='disabled';
					document.getElementById("validto").disabled='disabled';
					document.getElementById("startDate").disabled='disabled';
					document.getElementById("endDate").disabled='disabled';
					document.getElementById("startTime").disabled='disabled';
					document.getElementById("endTime").disabled='disabled';
					document.getElementById("flightNum").disabled='disabled';
					document.getElementById("flightNumFrom").disabled='disabled';
					document.getElementById("flightNumTo").disabled='disabled';
					document.getElementById("classType").disabled='disabled';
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
					document.getElementById("commission_type").disabled='disabled';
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
				
				
				var disc_basic = document.getElementById("percentCommOnBasic").value;
				var disc_gross = document.getElementById("percentCommOnGross").value;
				var disc_act = document.getElementById("actualComm1").value;
				
				
				if(parseFloat(document.getElementById("discountOn").value) >50){
					alert('Percentage Discount On Gross Should not be greater than 50%');
					document.getElementById('discountOn').focus();
					return false;
				}
				else if(parseFloat(document.getElementById("percent").value) >50){
					alert('Percentage Discount On Basic Should not be greater than 50%');
					document.getElementById('percent').focus();
					return false;
				}
				else if(parseFloat(document.getElementById("actual").value) >500){
					alert('Actual Discount Should not be greater than 500 Rs');
					document.getElementById('actual').focus();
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
				document.getElementById("validfrom").value = document.getElementById("validfrom").value+" "+document.getElementById("validfromHH").value+":"+document.getElementById("validfromMM").value+":"+document.getElementById("validfromSS").value;
				document.getElementById("validto").value = document.getElementById("validto").value+" "+document.getElementById("validtoHH").value+":"+document.getElementById("validtoMM").value+":"+document.getElementById("validtoSS").value;
				if(document.getElementById("startDate").value!=""&&document.getElementById("startDate").value!=null){
					document.getElementById("startDate").value = document.getElementById("startDate").value+" "+document.getElementById("startDateHH").value+":"+document.getElementById("startDateMM").value+":"+document.getElementById("startDateSS").value;
				}	
				if(document.getElementById("endDate").value!=""&&document.getElementById("endDate").value!=null)
					document.getElementById("endDate").value = document.getElementById("endDate").value+" "+document.getElementById("endDateHH").value+":"+document.getElementById("endDateMM").value+":"+document.getElementById("endDateSS").value;
				window.document.forms[0].action="editOne.do";	
				window.document.forms[0].submit();
			} 
		
			function sweptables()
			{
				var comtype = document.getElementById("commission_type").value;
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
		
	</head>
	<body onload="onload1('<%=request.getParameter("carrier")%>','<%=request.getParameter("origin")%>','<%=request.getParameter("destination")%>','<%=request.getParameter("discountOn")%>');">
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
					<input type="hidden" name="partnerID" id="partnerID" value="<%=session.getAttribute("partnerID")%>" />
					<input type="hidden" name="domInter" id="domInter" value="<%=request.getParameter("domInter")%>" />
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
					<input type="hidden" name="comtype" id="comtype" value="<%=commissiontype%>" />
					<input type="hidden" name="correspondingId" id="correspondingId" value="<%=request.getParameter("correspondingId")%>" />
					<input name="origin" id="origin" type="hidden" size="20" onfocus="this.blur()" value="<%=request.getParameter("origin").toString()%>"/>
					<input name="destination" id="destination" type="hidden" size="20" onfocus="this.blur()" value="<%=request.getParameter("destination").toString()%>"/>
					<input name="flightNum" id="flightNum" type="hidden" size="20" onfocus="this.blur()" value="<%=request.getParameter("flightNum").toString()%>" />
					<input name="flightNumFrom" id="flightNumFrom" type="hidden" onfocus="this.blur()" size="20" value="<%=request.getParameter("flightNumFrom").toString()%>" />
					<input name="flightNumTo" id="flightNumTo" type="hidden" size="20" onfocus="this.blur()" value="<%=request.getParameter("flightNumTo").toString()%>" />
					<input name="classType" id="classType" type="hidden" size="20" onfocus="this.blur()" value="<%=request.getParameter("classType").toString()%>" />
					<input name="classException" id="classException" type="hidden" onfocus="this.blur()" size="20" value="<%=request.getParameter("classException").toString()%>" />
					<input name="originException" id="originException" type="hidden" onfocus="this.blur()" size="20" value="<%=request.getParameter("originException").toString()%>" />
					<input name="destinationException" id="destinationException" onfocus="this.blur()" type="hidden" size="20" value="<%=request.getParameter("destinationException").toString()%>" />	
					<input type="hidden" size="8" class="ft02" onfocus="this.blur()" name="startDate" id="startDate" value="<%=start%>" />
					<input type="hidden" size="8" class="ft02" onfocus="this.blur()" name="startDateHH" id="startDateHH" value="<%=dateSplitstart[0]%>" />
					<input type="hidden" size="8" class="ft02" onfocus="this.blur()" name="startDateMM" id="startDateMM" value="<%=dateSplitstart[1]%>" />
					<input type="hidden" size="8" class="ft02" onfocus="this.blur()" name="startDateSS" id="startDateSS" value="<%=dateSplitstart[2]%>" />
					<input type="hidden" size="8" onfocus="this.blur()" name="endDate" id="endDate" value="<%=end%>" />
					<input type="hidden" size="8" onfocus="this.blur()" name="endDateHH" id="endDateHH" value="<%=dateSplitend[0]%>" />
					<input type="hidden" size="8" onfocus="this.blur()" name="endDateMM" id="endDateMM" value="<%=dateSplitend[1]%>" />
					<input type="hidden" size="8" onfocus="this.blur()" name="endDateSS" id="endDateSS" value="<%=dateSplitend[2]%>" />
					<input name="startTime" id="startTime" type="hidden" size="20" onfocus="this.blur()" value="<%=request.getParameter("startTime").toString()%>" />
					<input name="endTime" id="endTime" type="hidden" size="20" onfocus="this.blur()" value="<%=request.getParameter("endTime").toString()%>" />
			  		<div class="row">
			  			<h4><%=session.getAttribute("partnerName").toString()%> - <%=DomInterFlag%></h4>
			  			<div class="col-md-12">
			  				<table class="datatable table table-bordered table-striped">
			  					<tr>
									<td colspan="6"><%=session.getAttribute("partnerName").toString()%> - <%=DomInterFlag%></td>
								</tr>
								<tr>
									<td width="24%">Carrier</td>
									<td width="1%">:</td>
									<td width="25%">
										<input name="carrier" id="carrier" type="text" size="20" onfocus="this.blur()" value="<%=request.getParameter("carrier").toString()%>" 
										<%if(request.getParameter("status").toString().equalsIgnoreCase("C")){%>
											readonly="readonly" <%} %> />
									</td>
									<td width="24%">Commission Type</td>
									<td width="1%">:</td>
									<td width="25%">
										<select name="commission_type" id="commission_type" onchange="sweptables()">
											<option <%=(commissiontype.equalsIgnoreCase("P")?"selected":"") %> value="P">Fixed Percentage</option>
											<option <%=(commissiontype.equalsIgnoreCase("V")?"selected":"") %> value="V">Variable</option>
										</select>
									</td>
								</tr>
								<tr>
									<td>Valid From</td>
									<td>:</td>
									<td nowrap="nowrap">
										<input type="text" size="8" onfocus="this.blur()" name="validfrom" id="validfrom" value="<%=validFrom%>" />
										<select name="validfromHH" id="validfromHH" onfocus="this.blur()">
											<option value="<%=dateSplit[0]%>">
												<b><%=dateSplit[0]%></b>
											</option>
										</select>
										:
										<select name="validfromMM" id="validfromMM" onfocus="this.blur()">
											<option value="<%=dateSplit[1]%>">
												<b><%=dateSplit[1]%></b>
											</option>
										</select>
										:
										<select name="validfromSS" id="validfromSS" onfocus="this.blur()">
											<option value="<%=dateSplit[2]%>">
												<b><%=dateSplit[2]%></b>
											</option>
										</select>
										<br>
										<span class="ft10">YYYY-MM-DD HH:MM:SS</span>
									</td>
									<td>Valid Till</td>
									<td>:</td>
									<td nowrap="nowrap">
										<input type="text" size="8" onfocus="this.blur()" name="validto" id="validto" value="<%=validTo%>" />
										<select name="validtoHH" id="validtoHH" onfocus="this.blur()">
											<option value="<%=dateSplitTo[0]%>">
												<b><%=dateSplitTo[0]%></b>
											</option>
										</select>
										:
										<select name="validtoMM" id="validtoMM" onfocus="this.blur()">
											<option value="<%=dateSplitTo[1]%>">
												<b><%=dateSplitTo[1]%></b>
											</option>
										
										</select>
										:
										<select name="validtoSS" id="validtoSS" onfocus="this.blur()">
											<option value="<%=dateSplitTo[2]%>">
												<b><%=dateSplitTo[2]%></b>
											</option>
											
										</select>
										<br>
										<span class="ft10">YYYY-MM-DD HH:MM:SS</span>
									</td>
								</tr>
							</table>
					
							<table class="datatable table table-bordered table-striped" id="fixpercentage">	
								<tr>
									<td width="24%">On Gross (%)</td>
									<td width="1%">:</td>
									<td width="25%">
										<input name="discountOn" id="discountOn" size="20" value="<%=request.getParameter("discountOn").toString()%>" /> <span>%</span>
										<br/>
										<small class="arzoo-red">Discount should not greater than <%=percentCommOnGross%> %</small>
									</td>
									<td width="24%">On Basic (%)</td>
									<td width="1%">:</td>
									<td width="25%">
										<input name="percent" id="percent" size="20" value="<%=request.getParameter("percent").toString()%>" /><span>%</span>
										<br>
										<small class="arzoo-red">Discount should not greater than <%=percentCommOnBasic%> %</small>
									</td>
								</tr>
								<tr>
									<td>Actual Discount (Rs.)</td>
									<td>:</td>
									<td>
										<input name="actual" id="actual" type="text" size="20" value="<%=request.getParameter("actual").toString()%>" /> <span>Rs</span>
										<br>
										<small class="arzoo-red">Actual Discount should not greater than <%=actualComm%> INR</small>
									</td>
									<td></td>
									<td></td>
									<td><input name="amount" id="amount" type="hidden" size="20" value="<%=request.getParameter("amount").toString()%>" /></td>
								</tr>
							</table>
					
							<table class="datatable table table-bordered table-striped" id="variablecommission">	
								<tr>
									<td width="24%">Agent Share</td>
									<td width="1%">:</td>
									<td width="25%">
										<input name="dsashare" id="dsashare" type="text" size="20"value="<%=dsa_share%>" />
										<br>
										<small class="arzoo-red">Share should not greater than <%=dsa_share_admin%> %</small>
									</td>
									<td width="24%">&nbsp;</td>
									<td width="1%"></td>
									<td width="25%">
										<input name="ourshare" id="ourshare" type="hidden" size="20" value="<%=our_share%>" />
									</td>
								</tr>
							</table>
					
			  			
			  			</div>
			  			
			  			<div class="row">
			  				<div class="col-md-4"></div>
			  				<div class="col-md-4" align="center">
				  				<span class="btn btn-primary" onclick="javascript:submitAction()">Update</span>
								 <span class="btn btn-primary" onclick="javascript:history.go(-1)">Back</span>
			  				</div>
			  				<div class="col-md-4"></div>
			  				
			  			</div>
			  		</div>
			  	</html:form>
			</div>
		</main>
		<div class="container">
			<footer class="footer-box">
				<jsp:include page="/WEB-INF/footer.jsp"/>
				<jsp:include page="/WEB-INF/include-scripts.jsp"/>
			</footer>
		</div>
	</body>
</html>