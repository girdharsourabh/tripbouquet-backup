<!--Coded by : Mahendra Prajapati -->
<%@page import="java.util.*" %>
<html>
<head>
<script>
<%
String stParam_value="";
if(request.getAttribute("stParam_value")!=null)
	stParam_value = request.getAttribute("stParam_value").toString();
%>
function showalert(stParam_value)
{
	//window.location="http://172.16.100.104:8080/TravlogyFareAdmin_TDS_CC/CustomerSearch?"+stParam_value+"#";
	window.location=stParam_value+"#";
} 
</script>
</head>
<body onload="showalert('<%=stParam_value%>')">
</body>
</html>