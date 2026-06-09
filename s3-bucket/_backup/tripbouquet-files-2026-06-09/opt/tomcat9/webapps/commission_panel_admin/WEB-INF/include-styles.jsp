<%
	String cur_url=request.getRequestURL().toString();
	int length=cur_url.indexOf("/");
	String finalurl=session.getAttribute("HomeURLString").toString();
%>
<%@page import="java.util.ArrayList"%>
<link rel="stylesheet" href="<%= finalurl %>/css/bootstrap.min.css">
<link rel="stylesheet" href="<%= finalurl %>/css/bootstrap-datepicker.css">
<link rel="stylesheet" href="<%= finalurl %>/css/custom-theme/jquery-ui-1.10.3.custom.css" />
<link rel="stylesheet" href="<%= finalurl %>/css/bootstrap-theme.min.css">
<link rel="stylesheet" href="<%= finalurl %>/css/smartmenus.bootstrap.css">
<link rel="stylesheet" href="<%= finalurl %>/css/bootstrap-multiselect.css">
<link rel="stylesheet" href="<%= finalurl %>/css/font-awesome.min.css">
<link rel="stylesheet" href="<%= finalurl %>/css/datatables.min.css" />
<link rel="stylesheet" href="<%= finalurl %>/css/animate.css">
<link rel="stylesheet" href="<%= finalurl %>/css/style-19.css">
