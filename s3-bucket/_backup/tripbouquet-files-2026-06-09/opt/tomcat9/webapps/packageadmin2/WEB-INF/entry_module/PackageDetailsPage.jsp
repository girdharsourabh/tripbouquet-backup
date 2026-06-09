<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%@ page import="java.util.*,java.text.*,com.dev.category.packages.dto.*,com.dev.admin.actions.*" errorPage="" %>
<%
try
{
	String w_option = "home";
	if (request.getAttribute("requestParam")!=null)
		w_option = request.getAttribute("requestParam").toString();
	String indexPage = "";
	String w_url_Hotel=request.getRequestURL().toString();
	String newurl=w_url_Hotel.substring(7,w_url_Hotel.length());
	int length=newurl.indexOf("/");
	String w_url=Common.getKeyValue("Globals.siteurl")+Common.getKeyValue("Globals.URLRewriting.URL") ;
	
	
	//String w_url2="http://172.16.100.104:8080/TravlogyPackageEntry/ImageReaderArticle?";
	String w_url2=request.getRequestURL().toString();
	newurl=w_url2.substring(7,w_url.length());
	length=newurl.lastIndexOf("/");
	w_url2=w_url+"/ImageReaderArticle?";
	String browserType=(String)request.getHeader("User-Agent");
	String isChrome="false";
	if(browserType.indexOf("Chrome") > 0)
	{
		isChrome="true";
	}
	request.setAttribute("categoryId",request.getAttribute("categoryId"));
	request.setAttribute("categoryType",request.getAttribute("categoryType"));
	request.setAttribute("packageType",request.getAttribute("packageType"));
	request.setAttribute("dealId", request.getAttribute("dealId"));
	request.setAttribute("packageName", request.getAttribute("packageName"));

	String yearLimit = "";
	if(session.getAttribute("yearLimit")!=null)
		yearLimit = session.getAttribute("yearLimit").toString();
	
	String site_title = "";
	if(session.getAttribute("site_title")!=null)
		site_title  = session.getAttribute("site_title").toString();
	
	String optType="-1";
	if(request.getAttribute("selectedCategory")!=null)
	{
		optType = request.getAttribute("selectedCategory").toString();
	}
	String packageTitle="";
	String metaDescription="";
	String metaKeyword="";
	String other1_name="";
	String other1_description="";
	String other2_name="";
	String other2_description="";
	String sDays="";
	String sNights="";
	String sdayheading="";
	String sheading="";
	String sparagraph="";
	PackageDTO pkgreps=null;
	CategoryDTO category=null;
	
	if(request.getAttribute("packageTitle")!=null)
		packageTitle=request.getAttribute("packageTitle").toString();
	if(request.getAttribute("metaDescription")!=null)
		metaDescription=request.getAttribute("metaDescription").toString();
	if(request.getAttribute("metaKeyword")!=null)
		metaKeyword=request.getAttribute("metaKeyword").toString();
	if(request.getAttribute("other1_name")!=null)
		other1_name=request.getAttribute("other1_name").toString().trim();
	if(request.getAttribute("other2_name")!=null)
		other2_name=request.getAttribute("other2_name").toString().trim();
	if(request.getAttribute("other1_description")!=null)
		other1_description=request.getAttribute("other1_description").toString().trim();
	if(request.getAttribute("other2_description")!=null)
		other2_description=request.getAttribute("other2_description").toString().trim();

	if(request.getAttribute("sPackagename")!=null)
	{
		sNights=request.getAttribute("sNights").toString();
		sDays=request.getAttribute("sDays").toString();
		sdayheading=request.getAttribute("sdayheading").toString();
		sheading=request.getAttribute("sheading").toString();
		sparagraph=request.getAttribute("sparagraph").toString();
	}
	if(request.getAttribute("Pkgrespdto")!=null)
	{
		pkgreps = (PackageDTO)request.getAttribute("Pkgrespdto");
	}
	if(request.getAttribute("categrydto")!=null)
	{
		category = (CategoryDTO)request.getAttribute("categrydto");
	}
	//System.out.println("optType "+optType);
	String url=request.getRequestURL().toString();
	int length1=url.lastIndexOf("/");
	String w_url1 = Common.getKeyValue("Globals.siteurl") +Common.getKeyValue("Globals.URLRewriting.URL");
	
	
	w_url1 = w_url1 + "/ImageReaderArticle?";//AppConfigurationFinder.getInstance().getConfigValue("ImageReader.httplink");
	String tabIndex = "0";
	if(optType.equalsIgnoreCase("-1"))
		tabIndex="0";
	else
		tabIndex = "4";
%>
<%@page import="com.dev.admin.actions.Common"%>
<%@page import="javax.sound.midi.SysexMessage"%>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta charset="UTF-8" name="keywords" content="<%=metaKeyword %>"/>
	<meta charset="UTF-8" name="Description" content="<%=metaDescription %>"/>
	<title><%=packageTitle %></title>
	<%indexPage = "Home";%>
	<meta http-equiv="Content-Type" content="text/html" charset=UTF-8" />
	<!-- style -->
	<link href="<%=w_url %>/styles/style.css" rel="stylesheet" type="text/css" />
	<link href="<%=w_url %>/styles/custom-theme/jquery-ui-1.10.3.custom.min.css" rel="stylesheet" type="text/css" />
	<link href="<%=w_url %>/styles/style-main.css" rel="stylesheet" type="text/css" />
	<link href="<%=w_url %>/styles/jquery.ui.slider.css" rel="stylesheet" type="text/css" />
	<script type="text/javascript" src="<%=w_url %>/scripts/jquery-1.10.2.min.js"></script>
	<script type="text/javascript" src="<%=w_url %>/scripts/jquery-ui-1.10.3.custom.min.js"></script>
	<link href="<%=w_url %>/styles/style_new.css" rel="stylesheet" type="text/css" />
	<script type="text/javascript" src="<%=w_url %>/scripts/jquery.bpopup.min.js"></script>
	<script type="text/javascript" src="<%=w_url %>/scripts/tooltop.js"></script>
	<script type="text/javascript" src="<%=w_url %>/scripts/script.js"></script>
	<link href="<%=w_url %>/styles/calendar-tas.css" rel="stylesheet" type="text/css" />
	<script type="text/javascript" src="./scripts/autosuggest.js"></script>
	<script type="text/javascript" src="./scripts/index.js"></script>
	<script type="text/javascript" src="./scripts/jquery.lwtCountdown-1.0.js"></script>
	<script>
		function closeChromeAppBox()
		{
			document.getElementById("ChromeAppBox").className = "chrome_message display_none";
		}
		function showChromeAppBox()
		{
			document.getElementById("ChromeAppBox").className = "chrome_message display";
		}
		function GetMonthYear(id)
		{
	    	alert("function GetMonthYear called:"+id);
	    	alert("airFareMonth:"+document.getElementById("airFareMonth").value);
	    	alert("airFareYear:"+document.getElementById("airFareYear").value);
	    }
	    function swepTabs(args)
	    {
	    	if(args == "0")
	    	{
	    		document.getElementById("tab1").className="dsel";
	    		document.getElementById("tab0").className="sel";
	    		document.getElementById("dom_flights").className="search_box disp_block";
	    		document.getElementById("intl_flights").className="search_box disp_none";
	    		document.getElementById("journey_type").className="booking_type float_left disp_block";
	    		document.getElementById("journey_type_int").className="booking_type float_left disp_none";
	    	}
	    	else
	    	{
	    		document.getElementById("tab0").className="dsel";
	    		document.getElementById("tab1").className="sel";
	    		document.getElementById("dom_flights").className="search_box disp_none";
	    		document.getElementById("intl_flights").className="search_box disp_block";
	    		document.getElementById("journey_type").className="booking_type float_left disp_none";
	    		document.getElementById("journey_type_int").className="booking_type float_left disp_block";
	    	}
	    }
	  	function swepService(args)
		{		    	
	    	$('#Days').val(countt);
	    		for (var dayCount=0; dayCount < countt;dayCount++)
		    	{
					$('#daysTab a').eq(dayCount).show();
		    	}
	    	}		   
	  	 	function Action(dealid,caregoryid)
	    {
	    	document.submitForm.dealId.value = dealid;
	    	document.submitForm.action="Categoryhome.do";
			document.submitForm.submit();
			//return true;
	    }
	</script>		
	<link href="./styles/package-admin-styles.css" rel="stylesheet" type="text/css" />
	<!-- <style>
		/*this is for farerule and fare details tool tip */
		#dhtmltooltip{position:absolute;float:left;visibility:hidden;z-index:100;max-width:400px;}
		/*---------------Fare Calender ----*/
		#backgroundPopup{display:none;position:fixed;_position:absolute; /* hack for internet explorer 6*/height:100%;width:100%;top:0;left:0;background:#000000;border:1px solid #cecece;z-index:1;}
		#popupContact{display:none;position:fixed;_position:absolute; /* hack for internet explorer 6*/height:100px;width:408px;background:#FFFFFF;border:2px solid #cecece;z-index:2;padding:12px;font-size:13px;}
		#popupContact h3{text-align:left;color:#6FA5FD;font-size:22px;font-weight:700;border-bottom:1px dotted #D3D3D3;padding-bottom:2px;margin-bottom:20px;}
		#popupContactClose{font-size:14px;line-height:14px;right:6px;top:4px;position:absolute;color:#6fa5fd;font-weight:700;display:block;}
		/*chrome_message*/
		.chrome_message{border:1px solid #e0af6c;line-height:25px;background:#ffeed7;width:1003px;margin:-10px 0 5px 0;text-align:center;font-size:13px;}
		.close_appmsg{background:url(images/circlearow_black_remove.png) 7px 5px no-repeat;cursor:pointer;float:right;width:30px;}
		.chrome_message a{color:#000000;font-weight:bold;}
		.chrome_message a:hover{color:#a80800;}
		/*chrome_message*/
		
		#itinerary {padding-left:10px;padding-top:10px;}
		input[type=button] {min-width:25px;}
		.includes {width:600px;}
		.impNotes{width:600px;}
		.excludes {width:600px;}
		.other1Desc {width:599px;}
		.other2Desc {width:599px;}
		#paraGraph {width:620px;}
		#subHeading {width:620px;}
		#dayHeading {width:620px;}
		img#pkg_img{width:275px;height:206px}
		.TandC {width:600px;}
		.package_submit {padding:10px;background-color:#C8BCE7;}
		.packDays{border:2px solid #e1e1e1;margin:2px 0;padding:5px;}
		.packDays div.daysCount {text-align:center;}
		.packDays div strong.count {display:inline-block;font-weight:normal;border:1px solid #bebebe;;border-radius:50px;line-height:22px;font-size:12px;background-color:#ffffff;min-width:50px;padding:0 5px;text-align:center;}
		#daysTab {padding:5px 5px 0 5px;}
		#daysTab a{margin-bottom:5px;min-width:45px;text-align:center;font-size:12px;line-height:22px;}
		.addDayItn {text-decoration:underline;color:#861743;display:inline-block;padding:2px;margin-right:10px;cursor:pointer;border-radius:5px;;border:1px solid #861743;}
		.addDayItn:hover {text-decoration:underline;color:#861743;display:inline-block;padding:2px;margin-right:10px;cursor:pointer;border-radius:5px;;border:1px solid #861743;}
		.show_count{font-size:14px;font-weight:bold;display:inline-block;border:1px dotted #bebebe;background:#ffffff;line-height:20px;text-align:center;min-width:20px;border-radius:50px;}
		.remove_img{text-align:center;background:#9f0000;display:inline-block;width:15px;line-height:15px;color:#ffffff;border-radius:50px;cursor:pointer;font-size:10px;font-style:normal;}
        .table_holder input[type=button]{width:auto;display:inline-block;border:1px solid #423593;border-radius:50px;background:#61489F;color:#ffffff;font-size:14px;line-height:30px;padding:0 10px;margin:0;vertical-align:middle;margin:5px;}
        .table_holder input[type=button]:hover{background:#F04D57;cursor:pointer;}
        .table_holder input[type=button]:disabled{border:1px solid #e1e1e1;background:#f1f1f1;color:#bebebe;}
        .table_holder input[type=text]{line-height:30px;padding:0 5px;margin:5px 0;width:110px;}
        .table_holder input[type=text].small {width:90px;}
        .table_holder input[type=text].medium {width:350px;}
        .table_holder {padding:10px;}
        .table_holder h5{font-size:16px;line-height:40px;margin:5px 0;padding:0 5px;border-bottom:1px solid #bebebe;}
        #create_table {margin-top:10px;overflow:auto;}
        #create_table table{background-color:#cccccc;}
        #create_table table tr{background-color:#ffffff;}
        #create_table h5 em{float:right;background:#9f0000;display:inline-block;width:15px;line-height:15px;color:#ffffff;border-radius:50px;cursor:pointer;font-size:10px;font-style:normal;padding:0px;margin:18px 0 0 0;text-align:center;z-index:0;}
    	.itnary{margin-top:10px;}
    	.itnary strong{margin-top:10px;}
    </style>-->
    <script>
		$(document).ready(function(){
			var unsplitstr = $('#includesStr').val(); 
	    	var splitstr = unsplitstr.split('~#~');
	    	var strCount = splitstr.length;
    		for (var splitCount=0; splitCount<strCount; splitCount++)
	    	{
				$('ul.clonedIncludes').append('<li>' + splitstr[splitCount] + '</li>');
	    	}
			var unsplitstr_A = $('#excludesStr').val(); 
	    	var splitstr_A = unsplitstr_A.split('~#~');
	    	var strCount_A = splitstr_A.length;
    		for (var splitCount_A=0; splitCount_A<strCount_A; splitCount_A++)
	    	{
				$('ul.clonedExcludes').append('<li>' + splitstr_A[splitCount_A] + '</li>');
	    	}
	    	var unsplitstr_B = $('#tncStr').val(); 
	    	var splitstr_B = unsplitstr_B.split('~#~');
	    	var strCount_B = splitstr_B.length;
    		for (var splitCount_B=0; splitCount_B<strCount_B; splitCount_B++)
	    	{
				$('ul.clonedTandC').append('<li>' + splitstr_B[splitCount_B] + '</li>');
	    	}
	    	var unsplitstr_C = $('#impNotesStr').val(); 
	    	var splitstr_C = unsplitstr_C.split('~#~');
	    	var strCount_C = splitstr_C.length;
    		for (var splitCount_C=0; splitCount_C<strCount_C; splitCount_C++)
	    	{
				$('ul.clonedImpNotes').append('<li>' + splitstr_C[splitCount_C] + '</li>');
	    	}
	    	var unsplitstr_D = $('#other1_description').val(); 
	    	var splitstr_D = unsplitstr_D.split('~#~');
	    	var strCount_D = splitstr_D.length;
    		for (var splitCount_D=0; splitCount_D<strCount_D; splitCount_D++)
	    	{
				$('ul.clonedOther1_description').append('<li>' + splitstr_D[splitCount_D] + '</li>');
	    	}
	    	var unsplitstr_E = $('#other2_description').val(); 
	    	var splitstr_E = unsplitstr_E.split('~#~');
	    	var strCount_E = splitstr_E.length;
    		for (var splitCount_E=0; splitCount_E<strCount_E; splitCount_E++)
	    	{
				$('ul.clonedOther2_description').append('<li>' + splitstr_E[splitCount_E] + '</li>');
	    	}
    	});
	</script>
</head>
	<jsp:useBean id="clock" class="java.util.Date" />
	<bean:define id="a" name="clock" property="date" />
	<bean:define id="b" name="clock" property="month" />
	<bean:define id="c" name="clock" property="year" />
	<bean:define id="d" name="clock" property="hours" />
	<bean:define id="e" name="clock" property="minutes" />
	<%
		String paramerter = "home";
		String opt1="";
		paramerter = "home";
		opt1="class=\"nav_sel\"";
		if(session.getAttribute("requestParam")!=null)
			session.removeAttribute("requestParam");

		session.setAttribute("requestParam",paramerter);
		opt1="class=\"nav_sel\"";
		//w_url += "/travlogy_hotel";
		//String w_url = com.dev.dbutil.Common.getKeyValue("Globals.redirect.hotel.module.url").toString();
		String w_ret_date="";
		if( session.getAttribute("next_date")!=null)
			w_ret_date = session.getAttribute("next_date").toString();
		
		String w_ret_int_date ="";
		if( session.getAttribute("next_week_date")!=null)
			w_ret_int_date = session.getAttribute("next_week_date").toString();
	
		String userid = "0";
		if(session.getAttribute("session_user_id") !=null){
			userid = session.getAttribute("session_user_id").toString() ;
		}
		%>
<body onload="swepService();">
	<form styleId="request">
		<div id="dhtmltooltip"></div>
		<input type="hidden" id="includesStr" value="<%= pkgreps.getCostInclude()%>" />
		<input type="hidden" id="excludesStr" value="<%= pkgreps.getCostExclude()%>" />
		<input type="hidden" id="impNotesStr" value="<%= pkgreps.getImpNotes()%>" />
		<input type="hidden" id="other1_description" value="<%=other1_description%>" />
		<input type="hidden" id="other2_description" value="<%=other2_description%>" />
		<input type="hidden" id="tncStr" value="<%= pkgreps.getTandc()%>" />
		<input type="hidden" name="PartnerID" id="PartnerID" value="<%=request.getAttribute("PartnerID")%>" />
		<input type="hidden" name="packageName" id="packageName" value ="<%=request.getAttribute("packageName")%>" />
		<input type="hidden" name="categoryId" id="categoryId" value ="<%=request.getAttribute("categoryId")%>" />
		<input type="hidden" name="packageType" id="packageType" value ="<%=request.getAttribute("packageType")%>" />
		<input type="hidden" name="categoryType" id="categoryType" value ="<%=request.getAttribute("categoryType")%>" />
		<input type="hidden" name="dealId" id="dealId" value ="<%=request.getAttribute("dealId")%>" />
		<script type="text/javascript">
			var offsetxpoint=1 
			var offsetypoint=1 
			var ie=document.all
			var ns6=document.getElementById && !document.all
			var enabletip=false

			if (ie||ns6)
				var tipobj=document.all? document.all["dhtmltooltip"] : document.getElementById? document.getElementById("dhtmltooltip") : ""
			function ietruebody()
			{
				return (document.compatMode && document.compatMode!="BackCompat")? document.documentElement : document.body
			}
			
			function ddrivetip(thetext, thecolor, thewidth)
			{
				if (ns6||ie)
				{
					var fare_new="<div class='az_comn_hovr_box'>";
					fare_new +="<div class='az_comn_hovr_cont'>";
					fare_new +="<strong>About these fares</strong>";
					fare_new +="<div class='az_comn_hovr_bdr' align='center'>";
					fare_new +="<table width='150px' height='70px;' border='0' cellspacing='0' cellpadding='0'>";
					fare_new = fare_new +"<tr><td style='padding-right:5px;color:#000000;font-size:10px;'>Note: This calendar displays the best fares found by other Travlogy users over the past 48 hours. Due to rapidly changing airline prices & seat availability, these fares may no longer be available. </td></tr>";
					fare_new = fare_new +"</table></div></div></div>";
					
					tipobj.innerHTML=fare_new;
					enabletip=true
					return false
				}
			}
			
			function positiontip(e)
			{
				if (enabletip)
				{
					var curX=(ns6)?e.pageX : event.clientX+ietruebody().scrollLeft;
					var curY=(ns6)?e.pageY : event.clientY+ietruebody().scrollTop;
					//Find out how close the mouse is to the corner of the window
					var rightedge=ie&&!window.opera? ietruebody().clientWidth-event.clientX-offsetxpoint : window.innerWidth-e.clientX-offsetxpoint-20
					var bottomedge=ie&&!window.opera? ietruebody().clientHeight-event.clientY-offsetypoint : window.innerHeight-e.clientY-offsetypoint-20
					var leftedge=(offsetxpoint<0)? offsetxpoint*(-1) : -1000
					//if the horizontal distance isn't enough to accomodate the width of the context menu
					if (rightedge<tipobj.offsetWidth)
						//move the horizontal position of the menu to the left by it's width
						tipobj.style.left=ie? ietruebody().scrollLeft+event.clientX-tipobj.offsetWidth+"px" : window.pageXOffset+e.clientX-tipobj.offsetWidth+"px"
					else if (curX<leftedge)
						tipobj.style.left="5px"
					else
						//position the horizontal position of the menu where the mouse is positioned
						tipobj.style.left=curX+offsetxpoint+"px"
						//same concept with the vertical position
					if (bottomedge<tipobj.offsetHeight)
						tipobj.style.top=ie? ietruebody().scrollTop+event.clientY-tipobj.offsetHeight-offsetypoint+"px" : window.pageYOffset+e.clientY-tipobj.offsetHeight-offsetypoint+"px"
					else
						tipobj.style.top=curY+offsetypoint+"px"
					tipobj.style.visibility="visible"
				}
			}

			function hideddrivetip()
			{
				if (ns6||ie)
				{
					enabletip=false
					tipobj.style.visibility="hidden"
					tipobj.style.left="-1000px"
					tipobj.style.backgroundColor=''
					tipobj.style.width=''
				}
			}
			document.onmousemove=positiontip;
		</script>
		<%
			if(session.getAttribute("Current_date")!=null)
				session.getAttribute("Current_date").toString(); 
		%>
		<input type="hidden" name="servdat" id="servdat" value="" />
		<%if(session.getAttribute("session_user_id") !=null){ %>
			<input type=hidden name="corporate_user_id" value="<%=session.getAttribute("session_user_id").toString() %>" id="corporate_user_id"/>
			<input type=hidden name="prtnr_user_id" value="<%=session.getAttribute("session_user_id").toString() %>" id="prtnr_user_id"/>
		<%}%>
		<input type="hidden" name="chromeBrowser" id="chromeBrowser" value="<%= isChrome %>" />
		<div class="main_wrapper">
			<%if(browserType.indexOf("Chrome") > 0){%>
			<div class="chrome_message display_none" id="ChromeAppBox">
				We see you are using Google Chrome. Try out Travlogy.com's Chrome App
				<a href="https://chrome.google.com/webstore/detail/bfbadhakjlaccdjnldljpamajdoommoo">Show me</a>
				<span class="close_appmsg" onclick="javascript:closeChromeAppBox();">&nbsp;</span>
				<span class="clear"></span>
			</div>
			<%}%>
			<jsp:include page="/WEB-INF/package_header.jsp"></jsp:include>
			<div class="content_wrapper">
				<div class="wrapper search_form">
				<div class="package_detail_left">
					<table width="100%" border="0" cellspacing="0" cellpadding="10">
		              <tr>
		                <td colspan="2" align="center"><h1><%= pkgreps.getPackagename() %></h1></td>
		              </tr>
		              <tr>
		                <td colspan="2" align="center">
			                <% ArrayList<CategoryDTO> DCountlist = (ArrayList<CategoryDTO>) request.getAttribute("CategorydtoList");
				                for(int i=0; i< DCountlist.size() ;i++)
								{
									ArrayList<PackageDTO> PcountList = DCountlist.get(i).getPackageMaster();
			                %>
			                	<img id="pkg_img" src="<%= w_url2 %>path=/<%=DCountlist.get(i).getDom_int()%>/<%=DCountlist.get(i).getCategoryId()%>/<%=pkgreps.getDealid()%>/<%=pkgreps.getImagename()%>" width="280" />
			                <%}%>
		                </td>
		              </tr>
		              <tr>
		                <td>Start from</td>
		                <td align="right" width="50%"><strong><%= pkgreps.getStartFrom()%></strong></td>
		              </tr>
		              <tr>
		                <td>Ends at</td>
		                <td align="right"><strong><%= pkgreps.getEndAt()%></strong></td>
		              </tr>
		              <tr>
		                <td>Valid from</td>
		                <td align="right"><strong><%= pkgreps.getValidFrom()%></strong></td>
		              </tr>
		              <tr>
		                <td>Valid till</td>
		                <td align="right"><strong><%= pkgreps.getValidTill()%></strong></td>
		              </tr>
		              <tr>
		                <td>Duration</td>
		                <td align="right"><strong><%= pkgreps.getDays()%> Days/ <%=Integer.parseInt(pkgreps.getDays())-1%> Nights</strong></td>
		              </tr>
		              <tr>
		                <td>Price Onwards2</td>
		                <td align="right"><strong><span class="webrupee">Rs.</span> <%= pkgreps.getPriceOnwards()%></strong></td>
		              </tr>
		              
		              <tr>
		                <td align="right"><button onclick="history.go(-1); return false;" class="btn btn-opa-dark">Back to entry module</button></td>
		                <td align="left"></td>
		              </tr>
		            </table>
				</div>
				<div class="package_detail_right">
					<script type="text/javascript">
						$(document).ready(function(){
							var serverDate = $('#curDT').val();
							$('#hcheck-in').datepicker({
							    minDate: serverDate,
								changeMonth: true,
								numberOfMonths: 2,
								dateFormat: "d-M-yy",
								startDate: '-0m',
								maxDate: "+1y",
								defaultDate: new Date(),
								onSelect: function( selectedDate ) {
									$( "#hcheck-out" ).datepicker("option", "minDate", selectedDate );
								},
					        	onClose : function(){
					        		if($("#Imode").val() == "R")
					        			$( "#hcheck-out" ).focus();
					        	}
							});
							$('#hcheck-out').datepicker({
								minDate: serverDate,
								changeMonth: true,
								numberOfMonths: 2,
								dateFormat: "d-M-yy",
								startDate: '-0m',
								maxDate: "+1y",
								setDate :new Date(),
								onSelect: function( selectedDate ) {
									$( "#hcheck-out" ).datepicker("option", "maxDate", selectedDate );
								}
							});
							$('.package_info>div:not(:first)').hide();
							$('.package_info_menu span').click(function(){
								var j = $(this).index();
								$('.package_info_menu span').removeClass();
								$(this).addClass('sel');
								$('.package_info>div').hide();
								$('.package_info>div').eq(j).show();
							});
							$('#request_frm').click(function(){
								$('.package_info_menu span').removeClass();
								$('.package_info_menu span').eq(3).addClass('sel');
								$('.package_info>div').hide();
								$('.package_info>div').eq(3).show();
							});
							$('div.packDays:not(:first)').hide();
							$('#daysTab a:first').removeClass().addClass('button-dark');
							$('#daysTab a:not(:first)').hide();
							$('#daysTab a').click(function(){
								$('#daysTab a').removeClass().addClass('button-white');
								$(this).removeClass().addClass('button-dark');
								var j = $(this).index();
								$('div.packDays:visible').hide();
								$('div.packDays').eq(j).show();
							});
							var c = 0;
							$('#submitData').click(function(){
								$('div.packDays:visible').hide();
								$('div.packDays').eq(c+1).show();
								$('#daysTab a').eq(c+1).show();
								c++;
								if(c>19)
								{
									c=19;
									$('div.packDays').eq(c).show();
									alert('Maximum 20 days can be added');
								}
							});
							$('#removeDay').click(function(){
								if (c==0)
								{
									alert('Minimum 1 days is required');
								}
								else if(c>0)
								{
									var k = $('#daysTab a:visible').length;
									$('div.packDays').eq(k-2).show();
									$('#daysTab a').eq(c).hide();
									c--;
								}
								else{
									c=0;
									alert('Minimum 1 days is required');
								}
							})
		              	});
						$(document).ready(function() {
							$("#validfrom").datepicker({
								dateFormat:"dd-mm-yy",
								defaultDate:"+1w",
								numberOfMonths:1,
								onClose:function(selectedDate){
									$("#validtill").datepicker("option","minDate",selectedDate);
								}
							});
							$("#validtill").datepicker({
								dateFormat:"dd-mm-yy",
								numberOfMonths:1,
								onClose:function(selectedDate){
									$("#validtill").datepicker("option","minDate",selectedDate);
								}
							});
						});
					</script>
					<div class="package_info_menu">
		            	<span class="sel">Tour Highlights</span><span>Hotel & prices info</span><span>Itinerary</span><span>Terms & Conditions</span>
					</div>
	           		<div class="package_info">
		           		<div>
							<table width="100%" border="0" cellspacing="0" cellpadding="0">
				              <tr>
				                <td bgcolor="#f1f1f1">
				                    <h4>Highlights of the tour</h4>
				                    <p><%= pkgreps.getHighlightsofthetour()%></p>
				                </td>
				              </tr>
				              <tr>
				                <td>
				                	<h4>Cost Includes:</h4>
									<ul class="clonedIncludes"></ul>
									<br /><hr />
				                	<h4>Cost Excludes:</h4>
									<ul class="clonedExcludes"></ul>
									<br /><hr />
									<h4>Important Notes</h4>
				                    <ul class="clonedImpNotes"></ul>
				                    <br /><hr />
									
									<%if(other1_name!=null && !other1_name.equalsIgnoreCase("")){%>
										<h4><%=other1_name%></h4>
									<%}%>		
									
									<%if(other1_description!=null && !other1_description.equalsIgnoreCase("")){%>
										<ul class="clonedOther1_description"></ul>
									<%}%>	

				                	<%if(other2_name!=null && !other2_name.equalsIgnoreCase("")){%>
										<br /><hr />
										<h4><%=other2_name%></h4>
									<%}%>
									
									<%if(other2_description!=null && !other2_description.equalsIgnoreCase("")){%>
										<ul class="clonedOther2_description"></ul>
									<%}%>	
									<br />
				                </td>
				              </tr>
				            </table>
			            	<br />
			            </div>
						<div class="table_holder" align="center">
					        <div id="create_table" align="left">
					            <%ArrayList<HotelinfoDTO> Hotelinfo = (ArrayList<HotelinfoDTO>) request.getAttribute("HotelinfodtoList");
								for(int H=0;H<Hotelinfo.size();H++)
								{
									ArrayList<HotelinfodetailDTO> HotelinfodetailList = Hotelinfo.get(H).getHotelinfodetail();
									int i=0;
									%>
									<h5><%=Hotelinfo.get(H).getHotelHeading()%></h5> 
									<table width="100%" cellspacing="1" cellpadding="9" border="0">
										<%
										int TrCount= Integer.parseInt(Hotelinfo.get(H).getH_row());
										for(int TR=0;TR<TrCount ;TR++){%>
											<tr>
											<%
											int TdCount= Integer.parseInt(Hotelinfo.get(H).getH_coloum());
												for(int TD=0;TD<TdCount;TD++){%>
												<td>
													<%=HotelinfodetailList.get(i++).getTextboxvalue() %>
												</td>
											<%}%>
											</tr>
										<%}%>
									</table>
								<%}%>
					        </div>
					        <input type="hidden" id="NUMTBL" name="NUMTBL" value="" />
			            </div>
		           		<div>
			           		<table width="100%" border="0" cellspacing="0" cellpadding="0">
				              <tr>
				                <td>
									<%
										pkgreps.getDays();
										ArrayList<dayMasterDTO> dayTitle = pkgreps.getDayMaster();
			                    		for(int n=0;n<dayTitle.size();n++){
									%>
				                    <h4><%=dayTitle.get(n).getDayheading() %></h4>
				                    <p class="itnary">
			                    		<%
					                    	ArrayList<subHeadingDTO> subTitle = dayTitle.get(n).getSubHeading();
					                    	for(int m=0;m<subTitle.size();m++){
						                    	String string_para = subTitle.get(m).getDescription();
						                    	String string_subhead = subTitle.get(m).getHeading();
						                    	String[] Para_parts = string_para.split("~#~");
						                    	String[] subhead_parts = string_subhead.split("~#~");
						                    	
						                    	String string_images = subTitle.get(m).getImage();
												String[] Image_parts = string_images.split("~#~");
						                    	for (int l=0; l < Para_parts.length; l++)
					                    		{
						                    		if(!subTitle.get(m).getHeading().isEmpty())
						                        	{
							                    		if(l<1)
							                    		{%>
							                    			<strong><%=subhead_parts[l]%></strong><br />
							                    			<img src="../travlogy_ws/api/v1/agency/view-file?fileName=<%=Image_parts[l]%>&type=PROFILE_PHOTO" />
							                    		<%}
							                    		else
							                    		{%>
							                    			<br/><br/>
							                    			<strong><%=subhead_parts[l]%></strong><br />
							                    			<img src="../travlogy_ws/api/v1/agency/view-file?fileName=<%=Image_parts[l]%>&type=PROFILE_PHOTO" />
							                    		<%}
						                        	}%>
						                        	<span><%=Para_parts[l]%></span>
					                            <%}
					                    	}%>
					                    </p>
				                    <%} %>
				                </td>
				              </tr>
				            </table>
						</div>
		           		<div>
							<table width="100%" border="0" cellspacing="0" cellpadding="0">
				              <tr>
				                <td>
				                	<h4>Terms & Conditions : (Show General Terms & Conditions)</h4>
									<ul class="clonedTandC"></ul>
									<br/>
									<%if(request.getAttribute("categoryType").toString().equalsIgnoreCase("I")){%>
										<!-- <strong>NOTE : </strong><a href="<%=w_url%>/general/visa.jsp?dealId=<%=request.getAttribute("dealId").toString()%>"><strong>Click Here for the VISA INFORMATION</strong></a> -->
										<strong>NOTE : </strong><a target="_blank" href="<%=w_url%>/general/visa.jsp"><strong>Click Here for the VISA INFORMATION</strong></a>
									<%}%>
				                </td>
				              </tr>
				            </table>
						</div>
					</div>
				</div>
			</div>
		</div>
		<jsp:include page="/WEB-INF/footer.jsp"></jsp:include>
		</div>
	</form>
</body>
<map id="Map3" name="Map3">
	<area shape="rect" coords="417,255,496,290" target="_blank" href="http://www.travlogy.com/FB_T_&_C.jsp" />
   	<area shape="poly" coords="406,286,407,249,493,242,493,243,495,4,2,3,5,286" target="_blank" href="http://www.facebook.com/travlogytravels" />
</map>
<script>
	onBodyLoad("flight");
	if(document.getElementById("chromeBrowser").value== "true")
		showChromeAppBox();
</script>
</html>
<%
}
catch(Exception tt)
{
	tt.printStackTrace();
}
%>