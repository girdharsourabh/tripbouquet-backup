
<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@ taglib uri="/WEB-INF/tlds/struts-bean.tld" prefix="bean"%>
<%@ taglib uri="/WEB-INF/tlds/struts-html.tld" prefix="html"%>

<%
	String PSAModule =  session.getAttribute("psaModule").toString();
	String homeURL = session.getAttribute("HomeURLString").toString();
	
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
			var service = document.getElementById("service").value
			document.getElementById("to").value = document.getElementById("from").value;
			
			if("flight" == service)
			{
				document.forms[0].action = "selectPartnerName.do";
				document.forms[0].submit();
			}
			
		}
			
		</script>
		<style type="text/css" media="screen">@import "scripts/calendar-tas.css";</style>
		<script language="javascript" src="scripts/zapatec.js"></script>
		<script language="javascript" src="scripts/calendarDateInput.js"></script>
		<script language="javascript" src="scripts/calendar.js"></script>
		<script language="javascript" src="scripts/calendar-en.js"></script>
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
				<html:form action="/selectPartnerName" focus="0">
			  		<div class="row">
			  			<div class="col-md-4">&nbsp;</div>
			  			<div class="col-md-4">
			  				<h1 class="login">Login</h1>
			  				<hr/>
							<div class="pr-15">
								<div class="form-group">
							      	<label for="user-name">Services</label><br/>
									<select class="form-control" name="service" id="service">
										<option value="flight">---Flight---</option>
									</select>
								</div>
							    <div class="form-group">
							      	<label for="password">Date</label><br/>
									<input class="form-control " type="hidden" size="15" name="to" id="to" />
										<input class="form-control" size="15" type="text" name="from"
											onFocus="this.blur()" id="from" value="<%= w_date4 %>" />
										
						       </div>
							    <div class="form-group">
							    	<br/>
							    	<input type="hidden" name="activateStatus" id="activateStatus" value="All" />
							    	<button class="btn btn-primary" onclick="submitAction()" type="button" name="Submit">Submit</button> 
						    		<button class="btn btn-primary" onclick="window.close();" type="button" name="Close">Close</button> 
							    </div>
							</div>
			  				
			  			</div>
			  			<div class="col-md-4">&nbsp;</div>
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