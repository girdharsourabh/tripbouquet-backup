<jsp:directive.page import="java.util.ArrayList"/>
<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%@page import="com.dev.packages.dto.PackageDTO" %>
<%@page import="com.dev.packages.dto.dayMasterDTO" %>
<%@page import="com.dev.packages.dto.subHeadingDTO" %>


<%
try{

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

String sDays="";
String sNights="";

PackageDTO pkgreps  = null;

String sdayheading="";
String sheading="";
String sparagraph="";

if(request.getAttribute("sPackagename")!=null)
{
	sNights=request.getAttribute("sNights").toString();
	sDays=request.getAttribute("sDays").toString();
	sdayheading=request.getAttribute("sdayheading").toString();
	sheading=request.getAttribute("sheading").toString();
	sparagraph=request.getAttribute("sparagraph").toString();
	
}
else
{
	System.out.println("MMMMMM");
	
}


if(request.getAttribute("Pkgrespdto")!=null)
{
	pkgreps = (PackageDTO)request.getAttribute("Pkgrespdto");
	
}


else
{
	System.out.println("MMMMMM");
	
}


//System.out.println("optType "+optType);

String tabIndex = "0";

if(optType.equalsIgnoreCase("-1"))
	tabIndex="0";
else
	tabIndex = "4";
//System.out.println("optType "+optType);

%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@page import="java.util.ArrayList"%>
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		<%
        if(!"".equalsIgnoreCase(site_title))
        {
        %>
            <title><%= site_title %></title>
            <input type="hidden" id="dealId" value="<%=session.getAttribute("Dealid").toString()%>" />
        <%
        }
        %>

		<link href="./styles/reset.css" rel="stylesheet" type="text/css" />
		<link href="./styles/style.css" rel="stylesheet" type="text/css" />
		<link href="./styles/custom-theme/jquery-ui-1.10.3.custom.min.css" rel="stylesheet" type="text/css" />
		<script type="text/javascript" src="./scripts/jquery.bpopup.min.js"></script>
		<script type="text/javascript" src="./scripts/tooltop.js"></script>
		
			
		<script type="text/javascript"><!--
			function GetMonthYear(id){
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
		   	function validatePackageParameters(packageType)
		   	{
		   		
		   		var mandatory_msg = "All fields marked with * are mandatory";
				var space = " ";
				var lowercaseLetters = "abcdefghijklmnopqrstuvwxyz";
				var uppercaseLetters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
				var validCallIdChars = lowercaseLetters +  uppercaseLetters + space;
				var phonenumbers = "0123456789";
				
		   		var i = 0;
		   		///alert(packageType);
		   		
		   		/*for (var s=0;s < document.submitForm.cap2.length;s++)
		   		{
		   			alert("s " +s + "," + document.submitForm.cap2[s].value);
		   		}*/
		   		if(packageType == "hotel")
		   		{
		   			i = 0;
		   			var hotelcity = document.getElementById("hotelcity").value;
		   			var checkin = document.getElementById("check-in").value;
		   			var checkout = document.getElementById("check-out").value;
		   			if(hotelcity == "" || hotelcity == "Hotel City")
		   			{
		   				alert("Please enter your Destination City.");
		   				document.submitForm.hotelcity.focus();
		   				return false;
		   			}
		   			
		   			if(checkin == "" || checkin == "DD-MMM-YYYY")
		   			{
		   				alert("Please enter a date.");
		   				document.getElementById("check-in").focus();
		   				return false;
		   			}
		   			
		   			if(checkout == "" || checkout == "DD-MMM-YYYY")
		   			{
		   				alert("Please enter a date.");
		   				document.getElementById("check-out").focus();
		   				return false;
		   			}
		   			
		   		}
		   		if(packageType == "car")
		   		{
		   			i = 1;
		   			var carcity = document.getElementById("carcity").value;
		   			var pickupdate = document.getElementById("car_pickupdate").value;
		   			var dropoffdate = document.getElementById("car_dropoffdate").value;
		   			if(carcity == "" || carcity == "Enter Destination City")
		   			{
		   				alert("Please enter your Destination City.");
		   				document.submitForm.carcity.focus();
		   				return false;
		   			}
		   			
		   			if(pickupdate == "" || pickupdate == "DD-MMM-YYYY")
		   			{
		   				alert("Please enter a date.");
		   				document.getElementById("car_pickupdate").focus();
		   				return false;
		   			}
		   			
		   			if(dropoffdate == "" || dropoffdate == "DD-MMM-YYYY")
		   			{
		   				alert("Please enter a date.");
		   				document.getElementById("car_dropoffdate").focus();
		   				return false;
		   			}
		   		}
		   		else if(packageType == "bus")
		   		{
		   			i = 2;
		   			var busFrom = document.getElementById("bus_from").value;
		   			var busTo = document.getElementById("bus_to").value;
		   			var traveldate = document.getElementById("travel_date").value;
		   			if(busFrom == "" || busFrom == "Enter Source City")
		   			{
		   				alert("Please enter your Source City.");
		   				document.submitForm.carcity.focus();
		   				return false;
		   			}
		   			
		   			if(busTo == "" || busTo == "Enter Destination City")
		   			{
		   				alert("Please enter your Destination City.");
		   				document.getElementById("bus_to").focus();
		   				return false;
		   			}
		   			
		   			if(traveldate == "" || traveldate == "DD-MMM-YYYY")
		   			{
		   				alert("Please enter a date.");
		   				document.getElementById("travel_date").focus();
		   				return false;
		   			}
		   		}
		   		else if(packageType == "holiday")
		   		{
		   			i = 3;
		   			var packagecity = document.getElementById("packagecity").value;
		   			var checkin = document.getElementById("hcheck-in").value;
		   			var checkout = document.getElementById("hcheck-out").value;
		   			if(packagecity == "" || packagecity == "Destination City")
		   			{
		   				alert("Please enter your Destination City.");
		   				document.submitForm.carcity.focus();
		   				return false;
		   			}
		   			
		   			if(checkin == "" || checkin == "DD-MMM-YYYY")
		   			{
		   				alert("Please enter a date.");
		   				document.getElementById("hcheck-in").focus();
		   				return false;
		   			}
		   			
		   			if(checkout == "" || checkout == "DD-MMM-YYYY")
		   			{
		   				alert("Please enter a date.");
		   				document.getElementById("hcheck-out").focus();
		   				return false;
		   			}
		   		}
		   		else if(packageType == "visa")
		   		{
		   			i =4;
		   		}
		   		var name = document.submitForm.traveler_name[i].value;
		   		var sname = document.submitForm.traveler_sname[i].value;
		   		var mobile = document.submitForm.traveler_mobile[i].value;
		   		var email = document.submitForm.traveler_email[i].value;
		   		var nationality = document.submitForm.nationality[i].value;		   	
		   		//alert(name);
		   		//alert(sname);
		   		//alert(mobile);
		   		//alert(email);
		   		//alert(nationality);
		   		
		   		if(nationality=="" || nationality == "Enter Nationality")
				{
					alert("Please enter your nationality.");				
					document.submitForm.nationality[i].focus();
					return false;
				}
		   		
		   		if (name.indexOf(space) == 0)
				{
                   	alert("Please enter valid Name.");
                   	document.submitForm.traveler_name[i].focus();
                	return false;
				}
                else if(name == "" || name == "Enter Name")
                {
                	alert("Please enter your Name.");
               		document.submitForm.traveler_name[i].focus();
					return false;
				}
                var iCharCounter;
                for (iCharCounter=0;iCharCounter<name.length;iCharCounter++)
				{
					var charVal = name.charAt(iCharCounter);
					if ((validCallIdChars.indexOf(charVal) == -1)||(name.indexOf(space) == 0))
					{
						alert("Please enter valid Name.");
						document.submitForm.traveler_name[i].focus();
						return false;
					}
				}
		   		
		   		if (sname.indexOf(space) == 0)
				{
                   	alert("Please enter valid SurName.");
                   	document.submitForm.traveler_sname[i].focus();
                	return false;
				}
                else if(sname == "" || sname == "Enter SurName")
                {
                	alert("Please enter your SurName.");
               		document.submitForm.traveler_sname[i].focus();
					return false;
				}
                var iCharCounter;
                for (iCharCounter=0;iCharCounter<sname.length;iCharCounter++)
				{
					var charVal = sname.charAt(iCharCounter);
					if ((validCallIdChars.indexOf(charVal) == -1)||(sname.indexOf(space) == 0))
						{
						alert("Please enter valid SurName.");
						document.submitForm.traveler_sname[i].focus();
						return false;
					}
				}
		   		if(mobile == "" || mobile == "Enter Contact Number")
				{
                  	alert("Please enter your contact number.");
                  	document.submitForm.traveler_mobile[i].focus();
					return false;
				}
				var iCharCounterPhonePhone;
                for (iCharCounterPhone=0;iCharCounterPhone<mobile.length;iCharCounterPhone++)
				{
					var charValPhone = mobile.charAt(iCharCounterPhone);
					if ((phonenumbers.indexOf(charValPhone) == -1)||(mobile.indexOf(space) == 0))
					{
						alert("Please enter a valid contact number.");
						document.submitForm.traveler_mobile[i].focus();
						return false;
					}
				}
						
				if(email=="" || email == "Enter Email-ID")
				{
					alert("Please enter your Email-ID.");				
					document.submitForm.traveler_email[i].focus();
					return false;
				}
				if((email=="")||(email.indexOf("@") == -1)||(email.indexOf(".")==-1))
				{
					alert("Please enter a valid Email-ID.");				
					document.submitForm.traveler_email[i].focus();
					return false;
				}
				
		   		var c = document.submitForm.j_captcha_response[i].value;  
    
		   		if(c==null||c=="")  
			    {  
			       alert ("Please enter the given captcha.");  
			       document.submitForm.j_captcha_response[i].focus();
			       return false;  
			    }  
			    if(document.submitForm.j_captcha_response[i].value != document.submitForm.cap2[i].value)
			    {
			    	alert ("Please enter valid captcha");  
			    	document.submitForm.j_captcha_response[i].focus();
			        return false; 
			    }
			    
			    return true;
		   	}

			
		   	function INEXcludes()
			{
		   		var unsplitstr = $('#includesStr').val(); 
		    	var splitstr = unsplitstr.split("~#~");
		    	var strCount = splitstr.length;
				
				//alert(splitstr.length);
				
				$('input#Includes').eq(0).val(splitstr[0]);
				$('input#Excludes').eq(0).val(splitstr[0]);

	    		for (var splitCount=1; splitCount<strCount; splitCount++)
		    	{
	    			addRemoveElementonload('addIncludes','delIncludes','clonedIncludes','includes','none');
					$('input#Includes').eq((splitCount)).val(splitstr[(splitCount)]);
		    	}
		    	
		    	var unsplitstr_A = $('#excludesStr').val(); 
		    	var splitstr_A = unsplitstr_A.split("~#~");
		    	var strCount_A = splitstr_A.length;

				$('input#Excludes').eq(0).val(splitstr_A[0]);
				
				//alert(splitstr_A.length);
				
	    		for (var splitCount_A=1; splitCount_A<strCount_A; splitCount_A++)
		    	{
	    			addRemoveElementonload('addExcludes','delExcludes','clonedExcludes','excludes','none');
					$('input#Excludes').eq((splitCount_A)).val(splitstr_A[(splitCount_A)]);
		    	}
		    	
		    	var unsplitstr_B = $('#tncStr').val(); 
		    	var splitstr_B = unsplitstr_B.split("~#~");
		    	var strCount_B = splitstr_B.length;

				$('input#TandC').eq(0).val(splitstr_B[0]);
				
				//alert(splitstr_B.length);
				
	    		for (var splitCount_B=1; splitCount_B<strCount_B; splitCount_B++)
		    	{
	    			addRemoveElementonload('addTandC','delTandC','clonedTandC','TandC','none');
					$('input#TandC').eq((splitCount_B)).val(splitstr_B[(splitCount_B)]);
		    	}
	    	}
	
		  function swepService(args)
			{
		   		//var unsplitstr = "1,2,3,2"; 
		    	//var splitstr = unsplitstr.split(",");
		    	
		    	$('#Days').val(countt);
		    	//alert(countt);
		    		for (var dayCount=0; dayCount < countt;dayCount++)
			    	{
						$('#daysTab a').eq(dayCount).show();
			    	}
		    	}		   
		   	 
		   	 
		   	 function Action()
		    {
    			document.submitForm.action="requestupdate.do";
				document.submitForm.submit();
				return true;
		    
		    }
				
		</script>
		
		<style>
			#itinerary {padding-left:10px;padding-top:10px;}
			input[type=button] {width:25px;}
			.includes {width:540px;}
			.excludes {width:540px;}
			#paraGraph {width:540px;}
			#subHeading {width:540px;}
			#dayHeading {width:540px;}
			.TandC {width:540px;}
			.package_submit {padding:10px;background-color:#C8BCE7;}
			.packDays{border:2px solid #e1e1e1;margin:2px 0;padding:5px;}
			.packDays div.daysCount {text-align:right;}
			.packDays div strong.count {display:inline-block;border-radius:50px;line-height:22px;font-size:12px;background-color:#C8BCE7;min-width:22px;text-align:center;}
			#daysTab {padding:5px 5px 0 5px;}
			#daysTab a{margin-bottom:5px;min-width:45px;text-align:center;font-size:12px;line-height:22px;}
			.addDayItn {text-decoration:underline;color:#861743;display:inline-block;padding:2px;margin-right:10px;cursor:pointer;border-radius:5px;;border:1px solid #861743;}
			.addDayItn:hover {text-decoration:underline;color:#861743;display:inline-block;padding:2px;margin-right:10px;cursor:pointer;border-radius:5px;;border:1px solid #861743;}
		</style>
		
	</head>
	
	
	<body onload="INEXcludes();swepService();">

		<input type="hidden" id="includesStr" value="<%= pkgreps.getCostInclude()%>" />
		<input type="hidden" id="excludesStr" value="<%= pkgreps.getCostExclude()%>" />
		<input type="hidden" id="tncStr" value="<%= pkgreps.getTandc()%>" />
		
		<jsp:include page="/WEB-INF/package_header.jsp"></jsp:include>
		<form  name="submitForm" method="post" enctype="multipart/form-data">
		<input type="hidden" id="dealId" name="dealId" value="<%=request.getParameter("Dealid") %>">
        <input type="hidden" id="categoryId" name="categoryId" value="<%=request.getParameter("caregoryid") %>">
        
		<div class="page-content">
			<div class="wrapper search_form">
				<div class="package_detail_left">
					<table width="100%" border="0" cellspacing="0" cellpadding="8">
		              <tr>
		                <td colspan="2" align="center"><input name="PackageName" id="PackageName" placeholder="Package Title Here" type="text" class="field_m" value="<%= pkgreps.getPackagename() %>" /></td>
		              </tr>
		              <tr>
		                <td colspan="2" align="center"><input name="UserFileName" id="fileChooser" type="file" class="field_m" ></td>
		              </tr>
		              <tr>
		                <td>Start from</td>
		                <td align="right" width="60%"><input name="StartFrom" id="StartFrom"  placeholder="Start City" type="text" class="field_s" value="<%= pkgreps.getStartFrom()%>" /></td>
		              </tr>
		              <tr>
		                <td>Ends at</td>
		                <td align="right"><input name="EndAt" id="EndAt" placeholder="End City" type="text" class="field_s" value="<%= pkgreps.getEndAt()%>"/></td>
		              </tr>
		              <tr>
		                <td>Valid from</td>
		                <td align="right"><input name="ValidFrom" id="validfrom"  placeholder="DD-MMM-YYYY" type="text" class="field_s" value="<%= pkgreps.getValidFrom()%>" /></td>
		              </tr>
		              
		              <tr>
		                <td>Valid till</td>
		                <td align="right"><input name="ValidTill" id="validtill" placeholder="DD-MMM-YYYY" type="text" class="field_s" value="<%= pkgreps.getValidTill()%>" /></td>
		              </tr>
		              
		              <tr>
		                <td>Duration</td>
		                <td align="right">
							<script type="text/javascript">
							$(document).ready(function(){
								$('#Days').change(function(){
									var info = $(this).val();
									$('#Nights').val(info-1);
									//alert($('#Nights').val())
								});
								//$('#btn_submit').attr('disabled','disabled');
								
							});
							  </script>
		                
		                <input name="Days" id="Days" placeholder="xDays" type="text" class="field_s mandatory" value="" />
		                <br /><a class="addDayItn" herf="#">Create Days in Itinerary</a>
		                <input type="hidden" name="hdnDays" id="hdnDays" placeholder="xDays" type="text" value="<%= sDays%>" />
		                <input name="Nights" id="Nights" placeholder="xNights" type="hidden" class="field_s" value="<%= sNights%>" />
		                </td>
		              </tr>
		              <tr>
		                <td>Price Onwardss</td>
		                <td align="right"><strong><span class="webrupee">Rs.</span><input name="PriceOnwards" placeholder="xxxx.xx" type="text" class="field_s" value="<%= pkgreps.getPriceOnwards()%>" /></strong></td>
		              </tr>
		               <tr>
		                <td>B2B Commission</td>
		                <td align="right"><strong><span class="webrupee">Rs.</span><input name="PriceOnwards" placeholder="xxxx.xx" type="text" class="field_s" value="<%= pkgreps.getCommission()%>" /></strong></td>
		              </tr>
		               <tr>
		                <td>B2C Commission</td>
		                <td align="right"><strong><span class="webrupee">Rs.</span><input name="PriceOnwards" placeholder="xxxx.xx" type="text" class="field_s" value="<%= pkgreps.getCommissionB2C()%>" /></strong></td>
		              </tr>
		            </table>
				</div>
				<script>
				 

			function addRemoveElementonload(addButtonId,removeButtonId,inputTobeClonedId,subTitle,paragraph){
				var elementCount = 0;
					$('.'+removeButtonId+':disabled').removeAttr('disabled');
					var c = $('.'+inputTobeClonedId+':first').clone(true);
						++elementCount
						
					$('.'+inputTobeClonedId+':last').after(c);
			}
			
		    function addRemoveElement(addButtonId,removeButtonId,inputTobeClonedId,subTitle,paragraph){
				var elementCount = 0;
				$('#'+addButtonId).click(function() {
					$('.'+removeButtonId+':disabled').removeAttr('disabled');
					var c = $('.'+inputTobeClonedId+':first').clone(true);

						++elementCount
						//c.children('.'+subTitle).attr('name',subTitle+(elementCount) );
						//c.children('.'+paragraph).attr('name',paragraph+(elementCount) );
						
					$('.'+inputTobeClonedId+':last').after(c);
				});
				
				$('.'+removeButtonId).click(function() {
					//if (confirm('continue delete?')) {//When alert is not required comment this 'if'
						--elementCount;
						$(this).closest('.'+inputTobeClonedId).remove();
						$('.'+removeButtonId).attr('disabled',($('.'+inputTobeClonedId).length  < 2));
					//}
				});
				}
					$(document).ready(function(){
						$('.package_info>div:not(:first)').hide();
						$('.package_info_menu span').click(function(){
							var j = $(this).index();
							$('.package_info_menu span').removeClass();
							$(this).addClass('sel');
							//alert(j);
							$('.package_info>div').hide();
							$('.package_info>div').eq(j).show();
						});
						$('.addDayItn').click(function(){
							$('#daysTab a').hide();
								var x=0,
								    addDayItn = $('#Days').val();

							if(addDayItn==0){
								alert("Minimum 1 Days required")
							}
							else if(addDayItn>20){
								$('#daysTab a').eq(0).show();
								alert("Maximum 20 Days ca be added")
								$('.package_info_menu span').removeClass();
								$('.package_info_menu span').eq(2).addClass('sel');
								$('.package_info>div').hide();
								$('.package_info>div').eq(2).show();
							}
							else{
								for(x=0;x<addDayItn;x++){
									$('#daysTab a').eq(x).show();
								}
								$('.package_info_menu span').removeClass();
								$('.package_info_menu span').eq(2).addClass('sel');
								$('.package_info>div').hide();
								$('.package_info>div').eq(2).show();
							}
						});
					});
				</script>
				<div class="package_detail_right">
					<div class="package_info_menu">
		            	<span class="sel">Tour Highlights</span><span>Hotel Info</span><span>Itinerary</span><span>Terms & Conditions</span>
					</div>
	           		<div class="package_info">
		           		<div>
						<table width="100%" border="0" cellspacing="0" cellpadding="0">
			              <tr>
			                <td bgcolor="#f1f1f1">
			                    <h4>Highlights of the tour</h4>
			                    <textarea cols="80" rows="3" id="Highlightsofthetour" name="Highlightsofthetour" value=""><%= pkgreps.getHighlightsofthetour()%></textarea>
			                    
			                </td>
			              </tr>
			              <script>
			              	$(document).ready(function(){
			              		//addRemoveElement(addButtonId,removeButtonId,inputTobeClonedId,subHeading,paragraph)
								addRemoveElement('addIncludes','delIncludes','clonedIncludes','includes','none');
								addRemoveElement('addExcludes','delExcludes','clonedExcludes','excludes','none');
								
							
			              	});
			              </script>
			              <tr>
			                <td>
			                	<h4>Cost Includes:</h4>
								<ul>
									<li class="clonedIncludes"><input id="Includes" name="Includes" type="text" class="includes" value="" onload="costInclude()"/> &nbsp; <input type="button" class="delIncludes" value=" - " disabled="disabled" /></li>
								</ul>
							    <input type="button" id="addIncludes" value="+" />
								<br />
			                	
			                	<h4>Cost Excludes:</h4>
								<ul>
									<li class="clonedExcludes"><input id="Excludes" name="Excludes" type="text" class="excludes" value="" /> &nbsp; <input type="button" class="delExcludes" value=" - " disabled="disabled" /></li>
								</ul><br />
							    <input type="button" id="addExcludes" value="+" />
			                </td>
			              </tr>
			            </table>
			            <br />
			            </div>
	
						<div>
			            <h3>Type of Hotels</h3>
			            <table width="98%" border="0" cellspacing="1" cellpadding="5" bgcolor="#bebebe" align="center">
			              <tr bgcolor="#f1f1f1">
			                <td>Destination</td>
			                <td>No. of Nights</td>
			                <td>Budget Hotels</td>
			                <td>Standard Hotels</td>
			                <td>Deluxe Hotels</td>
			                <td>Luxury Hotels</td>
			              </tr>
			              <tr bgcolor="#ffffff">
			                <td>Srinagar</td>
			                <td>04</td>
			                <td>Hotel City View Resorts / Amanah Resorts / Similar</td>
			                <td>Hotel Lankar Resorts / Nishat Hill Resorts / Grand Osheen / Similar</td>
			              	<td>Hotel Regal Palace / Paradise Gateway / Al Maher / Similar</td>
			              	<td>Hotel Pine Spring / Comrade Inn / Grand Mahal / Similar</td>
			              </tr>
			            </table>
			            
			            <h3>Package Prices Per Person (for Indian Nationals)</h3>
			            <table width="98%" border="0" cellspacing="1" cellpadding="5" bgcolor="#bebebe" align="center">
			              <tr bgcolor="#f1f1f1">
			                <td>Adult in Twin</td>
			                <td>Budget</td>
			                <td>Standard</td>
			                <td>Deluxe</td>
			                <td>Luxury</td>
			                <td>Using Houseboat</td>
			              </tr>
			              <tr bgcolor="#ffffff">
			                <td>02 Pax</td>
							<td><span class="webrupee">Rs.</span> 9,999</td>
							<td><span class="webrupee">Rs.</span> 11,399</td>
							<td><span class="webrupee">Rs.</span> 14,899</td>
							<td><span class="webrupee">Rs.</span> 24,899</td>
							<td><span class="webrupee">Rs.</span> 13,599</td>
			              </tr>
			              <tr bgcolor="#ffffff">
			              	<td>04 Pax</td>
							<td><span class="webrupee">Rs.</span> 7,699</td>
							<td><span class="webrupee">Rs.</span> 8,699</td>
							<td><span class="webrupee">Rs.</span> 12,199</td>
							<td><span class="webrupee">Rs.</span> 22,099</td>
							<td><span class="webrupee">Rs.</span> 11,099</td>
			              </tr>
			              <tr bgcolor="#ffffff">
			              	<td>06 Pax</td>
			              	<td><span class="webrupee">Rs.</span> 6,799</td>
			              	<td><span class="webrupee">Rs.</span> 7,699</td>
			              	<td><span class="webrupee">Rs.</span> 11,499</td>
			              	<td><span class="webrupee">Rs.</span> 21,199</td>
			              	<td><span class="webrupee">Rs.</span> 10,199</td>
			              </tr>
			              <tr bgcolor="#ffffff">
			              	<td>Extra Bed</td>
							<td><span class="webrupee">Rs.</span> 3,699</td>
							<td><span class="webrupee">Rs.</span> 4,399</td>
							<td><span class="webrupee">Rs.</span> 7,599</td>
							<td><span class="webrupee">Rs.</span> 10,999</td>
							<td><span class="webrupee">Rs.</span> 5,899</td>
			              </tr>
			            </table>
			            </div>
						<script>
						$(document).ready(function(){
							addRemoveElement('addTandC','delTandC','clonedTandC','TandC','none');
							$('div.packDays:not(:first)').hide();
							$('#daysTab a:first').removeClass().addClass('button-dark');
							$('#daysTab a:not(:first)').hide();
							
							$('#daysTab a').click(function(){

								$('#daysTab a').removeClass().addClass('button-white');
								$(this).removeClass().addClass('button-dark');

								var j = $(this).index();
								$('div.packDays:visible').hide();
								$('div.packDays').eq(j).show();
//								alert(j)
							});
							
							var c = 0;
							
							$('#submitData').click(function(){
								$('div.packDays:visible').hide();
								$('div.packDays').eq(c+1).show();
								$('#daysTab a').eq(c+1).show();

								c++;
//								alert(c)
								if(c>19)
								{
									c=19;
									$('div.packDays').eq(c).show();
									alert('Maximum 20 days can be added');
								}
								
							});


							$('#removeDay').click(function(){
//								alert(c)
								if (c==0)
								{
									alert('Minimum 1 days is required');
								}
								else if(c>0)
								{
									var k = $('#daysTab a:visible').length;
									//$('div.packDays').hide();
									$('div.packDays').eq(k-2).show();
//									alert(k + "k")
									$('#daysTab a').eq(c).hide();
									c--;

									//c=1;
								    //$('#daysTab a').eq(c-1).show();
								}
								else{
									c=0;
									alert('Minimum 1 days is required');
								}
							})
							
		              	});
						</script>
		           		<div>
		           		<script>
		           		function openItinImageFileChooser(event, inpId) {
							event.preventDefault();
							$('#'+inpId).click();
						}
						
						function doUploadFile(e, id) {
							event.preventDefault();
							
							if(e.target.files.length === 0) {
								$('#btnSelectItinImage'+id).html("Select Image");
								return false;
							}
							
							let imageFile = e.target.files[0];
							let imageUrl = URL.createObjectURL(imageFile);
							
							var preview = $('#preview_itin_image'+id);
							var loadedImg = window.URL.createObjectURL(imageFile);
							preview.attr("src", loadedImg);
							$('#btnSelectItinImage'+id).html(imageFile.name);
							
							let fdata = new FormData();
							fdata.append('files', imageFile);
							fdata.append('type', "PROFILE_PHOTO");// CASH_RECEIPT, PROFILE_PHOTO, PAN_CARD, AADHAR_CARD */
							console.log(fdata);
							
							/* var xmlHttp = GetXmlHttpObject(); */
							
							var url= '../travlogy_ws/api/v1/agency/upload-file';
							// https://www.gostree.com/travlogy_ws/api/v1/aagency/view-file;
							
							let requestOptions = {
								method: "POST",
								body: fdata,
							};
							
							fetch(url, requestOptions)
							.then(response => response.json())
							.then(resp => {
								console.log(JSON.stringify(resp));
								var data = resp.data;
								
								if (data !== null && data !== undefined) {
									var imagename = data.data;
									var imgSrc = "../travlogy_ws/api/v1/agency/view-file?fileName="+imagename+"&type=PROFILE_PHOTO";
									preview.attr("src", imgSrc);	
									$('#image_itin_path_'+id).val(imagename);
								} else {
									alert("Failed to upload");	
								}
								
							}).catch(error => console.log(JSON.stringify(error)));
						}
		           		</script>
		           		<table width="100%" border="0" cellspacing="0" cellpadding="0">
			              <!--tr bgcolor="#f1f1f1" height="60px">
			              	<td align="right" valign="middle"><a href="#" id="submitData" class="button-common">Add a Day</a> <a href="#" id="removeDay" class="button-common">Remove a Day</a><br /></td>
			              </tr-->
			              <tr>
			              	<td class="" id="daysTab">
				              	<% for(int i = 0; i < 20; i+=1) { %>
					              	<a href="#" class="button-white">Day <%=+(i+1)%></a>
				              	<%} %>
			              	</td>
			              </tr>
			              <tr>
			                <td>
			                    
			                    <% for(int i = 0; i < 20; i+=1) { %>
								<div id="packDays<%=+i%>" class="packDays">
									<div class="daysCount"><strong class="count"><%=+(i+1)%></strong></div>
									<script>
									$(document).ready(function(){
										addRemoveElement('addItinerary<%=+i%>','delItinerary<%=+i%>','itinerary<%=+i%>','subHeading<%=+i%>','paraGraph<%=+i%>');
					              	});
									</script>
				                    <h4><input name="dayHeading<%=+i%>" placeholder="Itinerary - Day Title" id="dayHeading" class="dayHeading" type="text" /></h4>
				                    <div id="itinerary" class="itinerary<%=+i%>">
					                    <input placeholder="Itinerary - Sub Title" name="subHeading<%=+i%>" class="subHeading<%=+i%>" id="subHeading" type="text" />
					                    <textarea placeholder="Info Paragraph" id="paraGraph" name="paraGraph<%=+i%>" class="paraGraph<%=+i%>" cols="60" rows="3"></textarea>
					                    <div align="right"><input type="button" class="delItinerary<%=+i%>" id="delItinerary" value=" - " disabled="disabled" /></div>
				                		
				                		<img id="preview_itin_image<%=+i%>" 
												style="width:150px; min-height:100px;"
												class="preview_itin_image<%=+i%>">

										<input accept="image/*" 
												id="itinImageFile<%=+i%>" type="file" 
												onchange="doUploadFile(event, <%=+i%>)" hidden/>
												&nbsp;&nbsp;&nbsp;&nbsp;
										<button class="btn button-dark" onclick="openItinImageFileChooser(event, 'itinImageFile<%=+i%>')"
												id="btnSelectItinImage<%=+i%>">
												Select Image
										</button>
										
										<input name="image_itin_path_<%=+i%>" 
											id="image_itin_path_<%=+i%>"
											class="image_itin_path_<%=+i%>" 
											hidden/>
				                	</div>
				                	<br />
								    <input type="button" id="addItinerary<%=+i%>" value="+" />
								</div>
								<%} %>
			                
			                <%
	                    		ArrayList<dayMasterDTO> dayhead = pkgreps.getDayMaster();
	                    		for(int n=0;n<dayhead.size();n++){
	                    	%>
				                <script>
				                var countt = <%= dayhead.size()%>;
									$(document).ready(function(){
						                alert('<%=n+1%> Day');
										var dayhead = document.getElementsByName("dayHeading"+<%=n%>);
				              			$(dayhead).val("<%=dayhead.get(n).getDayheading()%>");
					              	});
								</script>	                    		
	                    	<%
			                    	ArrayList<subHeadingDTO> subhead = dayhead.get(n).getSubHeading();
			                    	
			                    	for(int m=0;m<subhead.size();m++){
			                    	
			                    	String string_para = subhead.get(m).getDescription();
			                    	String[] Para_parts = string_para.split("~#~");
			                    		
		                    		String string_subhead = subhead.get(m).getHeading();
			                    	String[] subHead_parts = string_subhead.split("~#~");
			                    	
			                    	String string_images = subhead.get(m).getImage();
									String[] Image_parts = string_images.split("~#~");
			                    	
			                    	//System.out.println(subHead_parts[0]);
			                    	//System.out.println(m+1 + "");
			                    	//System.out.println(subhead.size() + " sub head size ye hain");
			                    	
			                    	for (int l=0; l < Para_parts.length; l++)
			                        {
			                    		//System.out.println(subHead_parts[l]);
			                    		System.out.println(l + " No. of para found in " + (n+1) + "Day");
			                            %>
			                            	<script>
												$(document).ready(function(){
													alert('<%=l+1%> Sub head for <%=n+1%> Day');
							              			
							              			if(<%=l%>>0){
								              			alert("<%=n%> - cloned");
														addRemoveElementonload('addItinerary'+<%=n%>,'delItinerary'+<%=n%>,'itinerary'+<%=n%>,'subHeading'+<%=n%>,'paraGraph'+<%=n%>);
								              		}
								              		$('.subHeading<%=n%>').eq(<%=l%>).val('<%=subHead_parts[l]%>');
							              			$('.paraGraph<%=n%>').eq(<%=l%>).val('<%=Para_parts[l]%>');
							              			
							              			$('.preview_itin_image<%=n%>').eq(<%=l%>).attr('src', '../travlogy_ws/api/v1/agency/view-file?fileName=<%=Image_parts[l]%>&type=PROFILE_PHOTO');
													$('.image_itin_path_<%=n%>').eq(<%=l%>).val('<%=Image_parts[l]%>');
								              	});
											</script>
			                            <%
			                        }
			                    	}
	                    		}
							%>
			                </td>
			              </tr>
			            </table>

						</div>
		           		<div>
						<table width="100%" border="0" cellspacing="0" cellpadding="0">
			              <tr>
			                <td>
			                	<h4>Terms & Conditions : (Show General Terms & Conditions)</h4>
								<ul>
									<li class="clonedTandC"><input id="TandC" name="TandC" type="text" class="TandC" value="" /> &nbsp; <input type="button" class="delTandC" value=" - " disabled="disabled" /></li>
								</ul>
							    <input type="button" id="addTandC" value="+" />
			                </td>
			              </tr>
			            </table>
						</div>
						<script type="text/javascript">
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
					</div>
				</div>
				<div class="clear"></div>
				<div class="package_submit" align="center">
					<a href="#" id="btn_submit" onclick="Action()" class="button">Update Package</a>
				</div>
			</div>
		</div>
		</form>
        <jsp:include page="/WEB-INF/footer.jsp" ></jsp:include>
	</body>

</html>
<%
}catch(Exception e){
	e.printStackTrace();
}
%>