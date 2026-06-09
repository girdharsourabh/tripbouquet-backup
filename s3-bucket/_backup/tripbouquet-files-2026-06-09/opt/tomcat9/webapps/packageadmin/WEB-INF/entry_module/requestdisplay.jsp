<jsp:directive.page import="java.util.ArrayList"/>
<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%@page import="com.dev.packages.dto.PackageDTO" %>
<%@page import="com.dev.packages.dto.dayMasterDTO" %>
<%@page import="com.dev.packages.dto.subHeadingDTO" %>
<%@page import="com.dev.packages.dto.HotelinfoDTO" %>
<%@page import="com.dev.packages.dto.HotelinfodetailDTO" %>
<%@page import="com.dev.packages.PackageDealForm" %>
<%@page import="java.util.ArrayList"%>
<%@page import="com.dev.admin.actions.Common"%>
<%@page import="com.dev.packages.PackageDealForm"%>
<%@page import="com.dev.packages.dto.CategoryDTO"%>
<%@page import="com.dev.category.packages.dto.AdditionalTNC" %>
<%@page import="com.dev.category.packages.dto.AtncContent" %>

<%
try
{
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
	String itenary_destinations="";
	String main_includes="";
	
	String other1_name="";
	String other1_description="";
	String other2_name="";
	String other2_description="";
	
	String sites="";
	
	String sDays="";
	String sNights="";
	String sdayheading="";
	String sheading="";
	String sparagraph="";
	String sImagename="";
	PackageDTO pkgreps  = null;
	CategoryDTO category=null;
	
	String fromHours="";
	String fromMinutes="";
	String fromSeconds="";
	String tillHours="";
	String tillMinutes="";
	String tillSeconds="";
	
	
	if(request.getAttribute("fromHours")!=null)
		fromHours=request.getAttribute("fromHours").toString();
	if(request.getAttribute("fromMinutes")!=null)
		fromMinutes=request.getAttribute("fromMinutes").toString();
	if(request.getAttribute("fromSeconds")!=null)
		fromSeconds=request.getAttribute("fromSeconds").toString();
	if(request.getAttribute("tillHours")!=null)
		tillHours=request.getAttribute("tillHours").toString();
	if(request.getAttribute("tillMinutes")!=null)
		tillMinutes=request.getAttribute("tillMinutes").toString();
	if(request.getAttribute("tillSeconds")!=null)
		tillSeconds=request.getAttribute("tillSeconds").toString();
	
	if(request.getAttribute("packageTitle")!=null)
		packageTitle=request.getAttribute("packageTitle").toString();
	if(request.getAttribute("metaDescription")!=null)
		metaDescription=request.getAttribute("metaDescription").toString();
	if(request.getAttribute("metaKeyword")!=null)
		metaKeyword=request.getAttribute("metaKeyword").toString();
	
	if(request.getAttribute("itenary_destinations")!=null)
		itenary_destinations=request.getAttribute("itenary_destinations").toString();
	if(request.getAttribute("main_includes")!=null)
		main_includes=request.getAttribute("main_includes").toString();
	if(request.getAttribute("other1_name")!=null)
		other1_name=request.getAttribute("other1_name").toString();
	if(request.getAttribute("other1_description")!=null)
		other1_description=request.getAttribute("other1_description").toString();
	if(request.getAttribute("other2_name")!=null)
		other2_name=request.getAttribute("other2_name").toString();
	if(request.getAttribute("other2_description")!=null)
		other2_description=request.getAttribute("other2_description").toString();
	
	if(request.getAttribute("sites")!=null)
		sites=request.getAttribute("sites").toString();
	
	
	if(request.getAttribute("sPackagename")!=null)
	{
		sNights=request.getAttribute("sNights").toString();
		sDays=request.getAttribute("sDays").toString();
		sdayheading=request.getAttribute("sdayheading").toString();
		sheading=request.getAttribute("sheading").toString();
		sparagraph=request.getAttribute("sparagraph").toString();
		sImagename=request.getAttribute("sImagename").toString();
	}
	
	if(request.getAttribute("Pkgrespdto")!=null)
	{
		pkgreps = (PackageDTO)request.getAttribute("Pkgrespdto");
	}
	if(request.getAttribute("categrydto")!=null)
	{
		category = (CategoryDTO)request.getAttribute("categrydto");
	}
	
	String w_url=request.getRequestURL().toString();
	String newurl=w_url.substring(7,w_url.length());
	int length=newurl.indexOf("/");
	w_url="http://"+newurl.substring(0,length)+Common.getKeyValue("Globals.URLRewriting.URL") ;
	
	
	w_url = Common.getKeyValue("Globals.siteurl") +Common.getKeyValue("Globals.URLRewriting.URL");
	
	String image_url = w_url+"/ImageReaderArticle?";
	//System.out.println("image_url-----"+image_url);
	
	
	String tabIndex = "0";
	if(optType.equalsIgnoreCase("-1"))
		tabIndex="0";
	else
		tabIndex = "4";
	
	String Latitude="";
	String Longitude="";
	
	if(request.getAttribute("Latitude")!=null)
		Latitude=request.getAttribute("Latitude").toString();
	if(request.getAttribute("Longitude")!=null)
		Longitude=request.getAttribute("Longitude").toString();
	
	String HotDeal="N";
	if(request.getAttribute("HotDeal")!=null)
		HotDeal=request.getAttribute("HotDeal").toString();
	
	String ImageSizeError="";
	if(request.getAttribute("ImageSizeError")!=null && !request.getAttribute("ImageSizeError").toString().equalsIgnoreCase(""))
		ImageSizeError=request.getAttribute("ImageSizeError").toString().trim();

	String ImageTypeError="";
	if(request.getAttribute("ImageTypeError")!=null && !request.getAttribute("ImageTypeError").toString().equalsIgnoreCase(""))
		ImageTypeError=request.getAttribute("ImageTypeError").toString().trim();
	
	ArrayList Featuresdisplay= new ArrayList();
	ArrayList AllFeaturesdisplay= new ArrayList();
	
	if(request.getAttribute("arrDISPLAY")!=null){
		Featuresdisplay=(ArrayList)request.getAttribute("arrDISPLAY");
	}
	
	if(request.getAttribute("AllcheckarrDISPLAY")!=null){
		AllFeaturesdisplay=(ArrayList)request.getAttribute("AllcheckarrDISPLAY");
	}
	
	String domInt = request.getAttribute("domIntType").toString();
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<script type="text/javascript" src="./scripts/jquery-1.10.2.min.js"></script>
		<script type="text/javascript" src="./scripts/jquery-ui-1.10.3.custom.min.js"></script>
		
		<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		<%
        if(!"".equalsIgnoreCase(site_title))
        {
        %>
            <title><%= site_title %></title>
        <%
        }
        %>
		
		<link href="./styles/custom-theme/jquery-ui-1.10.3.custom.min.css" rel="stylesheet" type="text/css" />
		<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" />
		<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css" />
		<link rel="stylesheet" href="styles/jquery-confirm-3.3.2.css" type="text/css"/>
		<link href="./styles/reset.css" rel="stylesheet" type="text/css" />
		<link href="./styles/style.css" rel="stylesheet" type="text/css" />
		<link href="./styles/multiselecthelper.css" rel="stylesheet" type="text/css" />
		<link href="//maxcdn.bootstrapcdn.com/bootstrap/3.3.0/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
		<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-select@1.13.14/dist/css/bootstrap-select.min.css">
		<link href="https://unpkg.com/gijgo@1.9.13/css/gijgo.min.css" rel="stylesheet" type="text/css" />
		<script src="//maxcdn.bootstrapcdn.com/bootstrap/3.3.0/js/bootstrap.min.js"></script>
		<script src="//code.jquery.com/jquery-1.11.1.min.js"></script>

		<script type="text/javascript" src="./scripts/jquery.bpopup.min.js"></script>
		<script type="text/javascript" src="./scripts/tooltop.js"></script>
		<script type="text/javascript" src="./scripts/ReusableAjax.js"></script>
		<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-confirm/3.3.2/jquery-confirm.min.js"></script>
		<script type="text/javascript" src="./scripts/multiselecthelper.js"></script>
		<script src="https://cdn.jsdelivr.net/npm/bootstrap-select@1.13.14/dist/js/bootstrap-select.min.js"></script>
		<script src="https://unpkg.com/gijgo@1.9.13/js/gijgo.min.js" type="text/javascript"></script>
		
		<script type="text/javascript">
			/* $(function() {
			    $('.multiselect-ui').multiselect({
			        includeSelectAllOption: true
			    });
			}); */
			</script>
		<script type="text/javascript">
			function alertBox(altTitle, altContent) {
		        $.alert({
		            title: altTitle,
		            content: altContent,
		            theme: 'modern',
		            animation: 'scale',
		            buttons: {
		                okBtn: {
		                    text: 'close',
		                    btnClass: 'btn-purple'
		                }
		            }
		        });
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
		   	function validatePackageParameters(packageType)
		   	{
		   		var mandatory_msg = "All fields marked with * are mandatory";
				var space = " ";
				var lowercaseLetters = "abcdefghijklmnopqrstuvwxyz";
				var uppercaseLetters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
				var validCallIdChars = lowercaseLetters +  uppercaseLetters + space;
				var phonenumbers = "0123456789";
				
		   		var i = 0;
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
								
				$('input#Includes').eq(0).val(splitstr[0]);
				$('input#Excludes').eq(0).val(splitstr[0]);
				$('input#ImpNotes').eq(0).val(splitstr[0]);
				

	    		for (var splitCount=1; splitCount<strCount; splitCount++)
		    	{
	    			addRemoveElementonload('addIncludes','delIncludes','clonedIncludes','includes','none');
					$('input#Includes').eq((splitCount)).val(splitstr[(splitCount)]);
		    	}
		    	
		    	
		    	var unsplitstr_C = $('#impNotesStr').val(); 
		    	var splitstr_C = unsplitstr_C.split("~#~");
		    	var strCount_C = splitstr_C.length;

				$('#ImpNotes').eq(0).val(splitstr_C[0]);
								
	    		for (var splitCount_C=1; splitCount_C<strCount_C; splitCount_C++)
		    	{
	    			addRemoveElementonload('addImpNotes','delImpNotes','clonedImpNotes','impNotes','none');
					$('input#ImpNotes').eq((splitCount_C)).val(splitstr_C[(splitCount_C)]);
		    	}
		    	
		    	
		    	
		    	var unsplitstr_A = $('#excludesStr').val(); 
		    	var splitstr_A = unsplitstr_A.split("~#~");
		    	var strCount_A = splitstr_A.length;

				$('#Excludes').eq(0).val(splitstr_A[0]);
								
	    		for (var splitCount_A=1; splitCount_A<strCount_A; splitCount_A++)
		    	{
	    			addRemoveElementonload('addExcludes','delExcludes','clonedExcludes','excludes','none');
					$('input#Excludes').eq((splitCount_A)).val(splitstr_A[(splitCount_A)]);
		    	}
		    	
		    	var unsplitstr_B = $('#tncStr').val(); 
		    	var splitstr_B = unsplitstr_B.split("~#~");
		    	var strCount_B = splitstr_B.length;

				$('input#TandC').eq(0).val(splitstr_B[0]);
				
	    		for (var splitCount_B=1; splitCount_B<strCount_B; splitCount_B++)
		    	{
	    			addRemoveElementonload('addTandC','delTandC','clonedTandC','TandC','none');
					$('input#TandC').eq((splitCount_B)).val(splitstr_B[(splitCount_B)]);
		    	}
		    	
		    	var unsplitstr_D = $('#other1_description_hidden').val(); 
		    	var splitstr_D = unsplitstr_D.split("~#~");
		    	var strCount_D = splitstr_D.length;

				$('input#other1_description').eq(0).val(splitstr_D[0]);
				
	    		for (var splitCount_D=1; splitCount_D<strCount_D; splitCount_D++)
		    	{
	    			addRemoveElementonload('addOther1Description','delOther1Description','clonedOther1','other1Desc','none');
								
					$('input#other1_description').eq((splitCount_D)).val(splitstr_D[(splitCount_D)]);
		    	}
		    	
		    	
		    	var unsplitstr_E = $('#other2_description_hidden').val(); 
		    	var splitstr_E = unsplitstr_E.split("~#~");
		    	var strCount_E = splitstr_E.length;

				$('input#other2_description').eq(0).val(splitstr_E[0]);
				
	    		for (var splitCount_E=1; splitCount_E<strCount_E; splitCount_E++)
		    	{
	    			addRemoveElementonload('addOther2Description','delOther2Description','clonedOther2','other2Desc','none');
					$('input#other2_description').eq((splitCount_E)).val(splitstr_E[(splitCount_E)]);
		    	}
		    	
		    	var unsplitstr_F = $('#mainIncludesStr').val(); 
		    	var splitstr_F = unsplitstr_F.split("~#~");
		    	var strCount_F = splitstr_F.length;

				$('input#main_includes').eq(0).val(splitstr_F[0]);
				
	    		for (var splitCount_F=1; splitCount_F<strCount_F; splitCount_F++)
		    	{
	    			addRemoveElementonload('addMainIncludes','delMainIncludes','clonedMainIncludes','mainIncludes','none');
					$('input#main_includes').eq((splitCount_F)).val(splitstr_F[(splitCount_F)]);
		    	}
		    	
		    	
		    	
		    	
	    	}
			
			
			function setTimeData()
			{
				var t='<%=fromHours%>';
				document.getElementById("fromHours").value=t;
				
				t='<%=fromMinutes%>';
				document.getElementById("fromMinutes").value=t;
				
				t='<%=fromSeconds%>';
				document.getElementById("fromSeconds").value=t;
				
				t='<%=tillHours%>';
				document.getElementById("tillHours").value=t;
				
				t='<%=tillMinutes%>';
				document.getElementById("tillMinutes").value=t;
				
				t='<%=tillSeconds%>';
				document.getElementById("tillSeconds").value=t;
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
		    
		    function Validatevalues(event, dealid,caregoryid)
		    {
		    	event.preventDefault();
		    	if (confirm("Are you sure ?") == true) 
				{
		    		$('#fileChooserThumbnail').val($('#nameofthumbnailfile').val());
	  					
			        if(document.getElementById("PackageName").value=="")
			               {
			                 alert("Please enter package name");
			                 element.focus();
			                 return false;
			               }
	     
			               
			        else if(document.getElementById("StartFrom").value=="")
			               {
			                 alert("Please enter Start From");
			                 element.focus();
			                 return false;
			               }
			               
			        else if(document.getElementById("EndAt").value=="")
			               {
			                 alert("Please enter End At");
			                 element.focus();
			                 return false;
			               }
			         
			     	else if(document.getElementById("validfrom").value=="")
			               {
			                 alert("Please enter valid from Date");
			                 element.focus();
			                 return false;
			               }
			                         
			     	else if(document.getElementById("validtill").value=="")
			               {
			                 alert("Please enter valid to Date");
			                 element.focus();
			                 return false;
			               }               
			        else if(document.getElementById("Days").value=="")
			               {
			                 alert("Please Enter the Days ");
			                 element.focus();
			                 return false;
			               }
			               
			        var regex=/^[0-9]+$/;;     
			        if(!regex.test(document.getElementById("Days").value))
					{
						alert("Days Can only have Digits");
						document.forms[0].bcagent_name.focus();
						return false;
					}       
					var days=document.getElementById("Days").value;
			        if(days<=0)
					{
						alert("Days Value Must be greater than 0");
						document.forms[0].bcagent_name.focus();
						return false;
					}     
			        else if(document.getElementById("PriceOnwards").value=="")
			               {
			                 alert("Please Enter the Price ");
			                 element.focus();
			                 return false;
			               }
			               
			        var regex=/^[0-9.]*$/;;     
			        if(!regex.test(document.getElementById("PriceOnwards").value))
					{
						alert("Price Can only have a dot and Digits");
						document.forms[0].bcagent_name.focus();
						return false;
					}        
					// else if(document.getElementById("Highlightsofthetour").value=="")
			        //        {
			        //          alert("Highlights of the tour should not be empty");
			        //          element.focus();
			        //          return false;
			        //        }
			        else if(document.getElementById("ImpNotes").value=="")
		               {
		                 alert("Important Notes should not be empty");
		                 element.focus();
		                 return false;
		               }
				    else if(document.getElementById("Includes").value=="")
				               {
				                 alert("Includes should not be empty");
				                 element.focus();
				                 return false;
				               }
				    else if(document.getElementById("Excludes").value=="")
				               {
				                 alert("Excludes not be empty");
				 				 element.focus();
				                 return false;
				        		}
			        else if(document.getElementById("TandC").value=="")
	                {
	                    alert("Terms & Conditions should not be empty");
	                    element.focus();
	                    return false;
	                }
					else 
			        {
			        	var flag=false;
			        	var regex=/^[a-zA-Z0-9~_,;/\!@#\$%\^&\*\(\)\-\+\=\\\|\{\}\[\]\.\<\>\?\*\s\:'"]{0,}$/;
			        	//CHECK ALL THE TEXT AREA
			        	$('textarea').each
			        	(
						    function(index)
						    {  
						        var input = $(this);
						        //alert("element name"+input.attr('name'));
						        //alert("element value : "+input.val());
						        if(!regex.test(input.val()))
						        {	
						        	//var textInput = input.val();
						        	//console.log(textInput);
						        	//textInput.replace(/[`~!@#$%^&*()_|+\-=?;:<>\{\}\[\]\\\/]/gi, '');
						        	//alert("INVALID DATA ENTERED IN "+input.attr('name'));
						        	//flag=true;
						        	//input.focus();
						        	//return false;
						        }
						    }
						);
						//CHECK ALL THE TEXTBOX
						if(flag==false)
						{
							$('input[type=text]').each
				        	(
							    function(index)
							    {  
							        var input = $(this);
							        //alert("element name"+input.attr('name'));
							        //alert("element value : "+input.val());
							        if(!regex.test(input.val()))
							        {
							        	//var textInput = input.val();
							        	//console.log(textInput);
							        	//textInput.replace(/[`~!@#$%^&*()_|+\-=;:<>\{\}\[\]\\\/]/gi, '');
							        	//alert("INVALID DATA ENTERED IN "+input.attr('name'));
							        	//flag=true;
							        	//input.focus();
							        	//return false;
							        }
							    }
							);
						}
						if(flag==false)
						{
				        	document.submitForm.dealId.value = dealid;
				    		document.submitForm.action="Categoryhome.do";
							document.submitForm.submit();
						}
						else
			            {
			            	return false;
			            }
			        }
			     }
			     else
			     {
			     	return false;
			     }
		    	
		    	
				//return true;
		    }
		    
		    function funImageUpload(Dom_int,caregoryid,dealid,no)
		    {
		    	var v="";
		    	if(no==0)
		    	{
		    		v=$('#nameofthumbnailfile').val();
		    	}
		    	else if(no==1)
		    	{
		    		v=$('#nameofimagefile1').val();
		    	}
		    	else if(no==2)
		    	{
		    		v=$('#nameofimagefile2').val();
		    	}
		    	else if(no==3)
		    	{
		    		v=$('#nameofimagefile3').val();
		    	}
		    	else if(no==4)
		    	{
		    		v=$('#nameofimagefile4').val();
		    	}
		    	else if(no==5)
		    	{
		    		v=$('#nameofimagefile5').val();
		    	}
		    	
		    	if(v.includes("C:\\fakepath\\"))
		    	{
		    		v=v.substr(12,v.length);	
		    	}
		    
		    	$('#fileChooserThumbnail').val(v);
		    	
		    	console.log("file name ********** "+JSON.stringify(v));
		    	console.log("DOM INT *********** "+Dom_int);
		    	console.log("Category Id *********** "+caregoryid);
		    	console.log("Deal Id *********** "+dealid);
		    	
			  	document.submitForm.Dom_Int.value = Dom_int;
		    	document.submitForm.categoryId.value = caregoryid;
	    		document.submitForm.dealId.value = dealid;
	    		
				document.submitForm.action="packagedisplay.do?no="+no;
				console.log("Form elements ******** "+$('#submitForm').serialize());
				
				document.submitForm.submit();
			}
			
			function setSites()
			{
				var site='<%=sites%>';
				document.getElementById("sites").value=site;
				
				var HotDeal='<%=HotDeal%>';
				document.getElementById("HotDeal").value=HotDeal;
				
				var ImageSizeError='<%=ImageSizeError%>';
				if(ImageSizeError!="")
					alert(ImageSizeError);
				
				var ImageTypeError='<%=ImageTypeError%>';
				if(ImageTypeError!="")
					alert(ImageTypeError);
			}
		    	
			function gotoPageView()
			{
				document.submitForm.action="PackageDetails.do";
				document.submitForm.submit();
			}
		</script>
		<link href="./styles/package-admin-styles.css" rel="stylesheet" type="text/css" />
		<style>
		.addDayItn {
			border:none;
			width:100% !important;
			cursor:pointer;
			padding-top:7px !important;
			color: #c77834 !important;
		}
		.addDayItn:hover {
			border:none;
			width:100% !important;
			text-decoration:none;
			padding-top:12px !important;
			margin-bottom:5px !important;
			color: #380044 !important;
		}
		.package_detail_left .thumbnail-section {
			margin: 30px 10px 30px;
    		border: solid 1px #ccc;
		}
		</style>
	</head>
	<body onload="INEXcludes();swepService();setTimeData();setSites();">
		<jsp:include page="/WEB-INF/package_header.jsp"></jsp:include>
		<%
		if (session != null && session.getAttribute("logdeIn") == null && !session.getAttribute("logdeIn").toString().equals("lOgdEIn@UsEr")) {
			return;
		}
		%>
		<form  name="submitForm" id="submitForm" method="post" enctype="multipart/form-data" class="submit-form">
		<input type="hidden" name="Dom_Int" id="Dom_Int" value="<%=request.getParameter("Dom_Int") == null ? request.getAttribute("Dom_Int"): request.getParameter("Dom_Int") %>" />
		<input type=hidden id="categoryId" name="categoryId" value="<%=request.getParameter("categoryId") == null ? request.getAttribute("categoryId") : request.getParameter("categoryId")  %>">
		<input type="hidden" id="dealId" name="dealId" value="<%=request.getParameter("dealId") == null? request.getAttribute("dealId"): request.getParameter("dealId") %>">
		<input type="hidden" id="includesStr" value="<%= pkgreps.getCostInclude()%>" />
		<input type="hidden" id="excludesStr" value="<%= pkgreps.getCostExclude()%>" />
		<input type="hidden" id="impNotesStr" value="<%= pkgreps.getImpNotes()%>" />
		<input type="hidden" id="tncStr" value="<%= pkgreps.getTandc()%>" />
		<input type="hidden" id="other1_description_hidden" value="<%=other1_description%>" />
		<input type="hidden" id="other2_description_hidden" value="<%=other2_description%>" />
		<input type="hidden" id="mainIncludesStr" value="<%=main_includes%>" />
		
		<div class="page-content">
			<div class="wrapper search_form">

				<div class="row">

					<div class="col-lg-4 col-md-12 col-sm-12">

						<!--section-left-start-->
						<div class="package_detail_left">
							<div class="row">
								<div class="col-lg-12">
									<div class="form-group">
										<select class="selectpicker w-100" name="categoriesStr" multiple id="category_multi_sel">
						
											<%ArrayList<CategoryDTO> DCountlistN = (ArrayList<CategoryDTO>) request.getAttribute("CategorydtoList");
												for(int i=0; i< DCountlistN.size() ;i++)
												{
											%>
											<option <%=DCountlistN.get(i).isSelected() ? "selected":"" %> value="<%=DCountlistN.get(i).getCategoryId() %>">
												<%=DCountlistN.get(i).getCategorydescription() %>
											</option>
										
											<%} %>
										</select>
									</div>
									
									<div class="categories_input_wrap" hidden>
										<%
											ArrayList<CategoryDTO> DCountlistN1 = (ArrayList<CategoryDTO>) request.getAttribute("CategorydtoList");
											int selectedCategories[] = new int[20];
											int selectedCount = 0;
											for(int i=0; i< DCountlistN1.size() ;i++)
											{
												if (DCountlistN1.get(i).isSelected()) {
													selectedCategories[selectedCount] = Integer.parseInt(DCountlistN1.get(i).getCategoryId());
												}
											}
										%>
									</div>
									
									<script type="text/javascript">
										$(document).ready(function() {
											$('#category_multi_sel').selectpicker({
												liveSearch: true,
												liveSearchStyle: 'contains',
												actionsBox: true,
												maxOptions: false,
												style: 'btn-light',
											});
											
											$('#category_multi_sel').on('change', 
													function() {
												var selected = $(this).find("option:selected");
												var arrSelected = [];
												selected.each(function(){
													arrSelected.push($(this).val());
												});
												$('#category_multi_sel').val(arrSelected);
												console.log(JSON.stringify(arrSelected));
											});
										});
									</script>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<strong class="fnt_14">DEAL ID   : </strong>
											</div>
											<div class="fe-right">
												<strong class="fnt_14"><%= pkgreps.getDealid()%> </strong>
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<strong class="fnt_14">SITES : </strong>
											</div>
											<div class="fe-right">
												<select id="sites" name="sites" disabled>
													<option value="both">BOTH</option>
													<option value="b2b">B2B</option>
													<option value="b2c">B2C</option>
												</select>
											</div>
										</div>
									</div>
									
									 <div class="form-group" style="display: none">
										<div class="opa-flex">
											<div class="fe-left">
												<strong class="fnt_14">HOT DEAL : </strong>
											</div>
											<div class="fe-right">
												<select id="HotDeal" name="HotDeal">
													<option value="N">NO</option>
													<option value="Y">YES</option>
												</select>
											</div>
										</div>
									</div> 
									
									<div class="thumbnail-section">
										<div class="form-group text-center">
											<input name="PackageName" id="PackageName" placeholder="Package Title Here" type="text" class="field_m" value="<%= pkgreps.getPackagename() %>" />
										</div>
										
										<div class="form-group">
											<%-- <%ArrayList<CategoryDTO> DCountlist = (ArrayList<CategoryDTO>) request.getAttribute("CategorydtoList");
											for(int i=0; i< DCountlist.size() ;i++)
											{
												ArrayList<PackageDTO> PcountList = DCountlist.get(i).getPackageMaster();
											%> --%>
												<div align="center" id="down_img">
													<img id="pkg_img" src="<%= image_url %>path=/<%=domInt%>/<%=pkgreps.getCategoryid()%>/<%=pkgreps.getDealid()%>/<%=pkgreps.getImagename()%>" width="225" /><br />
													<button href="#" type="submit" class="btn btn-opa-dark" id="remove_img" title="Change & upload new image">Change Image</button>
												</div>
											
												<div id="up_img" style="display:none;">
													<p><strong>Thumbnail Image Size Must be less than 50KB</strong></p>
													<input name="nameofthumbnailfile" id="nameofthumbnailfile" type="file" class="field_m"/> &nbsp; 
													<a href="#" id="btn_upload" onClick="funImageUpload('<%=domInt%>', '<%=pkgreps.getCategoryid()%>', '<%=pkgreps.getDealid()%>','0')" style="background-color:#00ff00;display:inline-block;height:21px;width:21px;margin:0 0 0 0;border:1px solid #bebebe;"><img src="images/save_icon_rev.png" /></a> &nbsp; <a href="#" id="cancel_up" style="background-color:#ff0000;display:inline-block;height:21px;width:21px;border:1px solid #bebebe;margin:0 0 10px 0;">
													<%-- <a href="#" id="btn_upload" onClick="funImageUpload('<%=pkgreps.getDomInt()%>','<%=pkgreps.getCategoryid()%>','<%=pkgreps.getDealid()%>','0')" style="background-color:#00ff00;display:inline-block;height:21px;width:21px;margin:0 0 0 0;border:1px solid #bebebe;"><img src="images/save_icon_rev.png" /></a> &nbsp; <a href="#" id="cancel_up" style="background-color:#ff0000;display:inline-block;height:21px;width:21px;border:1px solid #bebebe;margin:0 0 10px 0;">--%>
													<img src="images/cancel_icon_rev.png" /></a>
													<input name="fileChooserThumbnail" id="fileChooserThumbnail" type="hidden" />
												</div>
												<script type="text/javascript">
												$('#nameofthumbnailfile').on('change', function(event) {
													let imageFile = event.target.files[0];
													var preview = $('#pkg_img');
													var loadedImg = URL.createObjectURL(imageFile);
													console.log("Loaded image ***** "+loadedImg);
													preview.attr("src", loadedImg);
													preview.css("display", "block");
												});
												</script>
											<%-- <%}%> --%>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Start from</span>
											</div>
											<div class="fe-right">
												<input name="StartFrom" id="StartFrom" placeholder="Start City" type="text" class="field_s" value="<%= pkgreps.getStartFrom()%>" />
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Ends at</span>
											</div>
											<div class="fe-right">
												<input name="EndAt" id="EndAt" placeholder="End City" type="text" class="field_s" value="<%= pkgreps.getEndAt()%>"/>
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Valid from Date :</span>
											</div>
											<div class="fe-right">
												<input name="ValidFrom" id="validfrom" placeholder="DD-MM-YYYY" type="text" class="date-field" value="<%= pkgreps.getValidFrom()%>" />
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Valid from Time:<br><br>HH:MM:SS</span>
											</div>
											<div class="fe-right">
												<div class="opa-flex pack_time">
													<select name="fromHours" id="fromHours">
														<%
															for(int i=0;i<=23;i++)
															{
																if(i<10)
																{
														%>
																	<option value="0<%=i%>">0<%=i %></option>
														<%	
																}
																else
																{
														%>
																	<option value="<%=i%>"><%=i %></option>
														<%	
																}
															}
														%>
													</select>
													<select name="fromMinutes" id="fromMinutes">
														<%
															for(int i=0;i<=59;i++)
															{
																if(i<10)
																{
														%>
																	<option value="0<%=i%>">0<%=i %></option>
														<%	
																}
																else
																{
														%>
																	<option value="<%=i%>"><%=i %></option>
														<%	
																}
															}
														%>
													</select>
													<select name="fromSeconds" id="fromSeconds">
														<%
															for(int i=0;i<=59;i++)
															{
																if(i<10)
																{
														%>
																	<option value="0<%=i%>">0<%=i %></option>
														<%	
																}
																else
																{
														%>
																	<option value="<%=i%>"><%=i %></option>
														<%	
																}
															}
														%>
													</select>
												</div>
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Valid till Date :</span>
											</div>
											<div class="fe-right">
												<input name="ValidTill" id="validtill" placeholder="DD-MM-YYYY" type="text" class="date-field" value="<%= pkgreps.getValidTill()%>" />
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Valid from Time:<br><br>HH:MM:SS</span>
											</div>
											<div class="fe-right">
												<div class="opa-flex pack_time">
													<select name="tillHours" id="tillHours">
														<%
															for(int i=0;i<=23;i++)
															{
																if(i<10)
																{
														%>
																	<option value="0<%=i%>">0<%=i %></option>
														<%	
																}
																else
																{
														%>
																	<option value="<%=i%>"><%=i %></option>
														<%	
																}
															}
														%>
													</select>
													<select name="tillMinutes" id="tillMinutes">
														<%
															for(int i=0;i<=59;i++)
															{
																if(i<10)
																{
														%>
																	<option value="0<%=i%>">0<%=i %></option>
														<%	
																}
																else
																{
														%>
																	<option value="<%=i%>"><%=i %></option>
														<%	
																}
															}
														%>
													</select>
													<select name="tillSeconds" id="tillSeconds">
														<%
															for(int i=0;i<=59;i++)
															{
																if(i<10)
																{
														%>
																	<option value="0<%=i%>">0<%=i %></option>
														<%	
																}
																else
																{
														%>
																	<option value="<%=i%>"><%=i %></option>
														<%	
																}
															}
														%>
													</select>
												</div>
											</div>
										</div>
									</div>
								
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Duration</span>
											</div>
											<div class="fe-right">
												<script type="text/javascript">
													$(document).ready(function()
													{
														$('#Days').change(function()
														{
															var info = $(this).val();
															$('#Nights').val(info-1);
														});
														$('#cancel_up').click(function()
														{
															$('#up_img').hide();
															$('#down_img').children().show();
														});
														$('button#remove_img').click(function(ev)
														{
															ev.preventDefault();
															$('#up_img').show();
															$('#down_img').children().hide();
														});
		
														$('#cancel_up1').click(function()
														{
															$('#up_img1').hide();
															$('#down_img1').children().show();
														});
														$('a#remove_img1').click(function(ev)
														{
															ev.preventDefault();
															$('#up_img1').show();
															$('#down_img1').children().hide();
														});
														
														$('#cancel_up2').click(function()
														{	
															$('#up_img2').hide();
															$('#down_img2').children().show();
														});
														$('a#remove_img2').click(function(ev)
														{
															ev.preventDefault();
															$('#up_img2').show();
															$('#down_img2').children().hide();
														});
														
														$('#cancel_up3').click(function()
														{
															$('#up_img3').hide();
															$('#down_img3').children().show();
														});
														$('a#remove_img3').click(function(ev)
														{
															ev.preventDefault();
															$('#up_img3').show();
															$('#down_img3').children().hide();
														});
														$('#cancel_up4').click(function()
														{
															$('#up_img4').hide();
															$('#down_img4').children().show();
														});
														$('a#remove_img4').click(function(ev)
														{
															ev.preventDefault();
															$('#up_img4').show();
															$('#down_img4').children().hide();
														});
														$('#cancel_up5').click(function()
														{
															$('#up_img5').hide();
															$('#down_img5').children().show();
														});
														$('a#remove_img5').click(function(ev)
														{
															ev.preventDefault();
															$('#up_img5').show();
															$('#down_img5').children().hide();
														});
														
														
														//itinerary images upload
														
																
													});
												</script>
												<input name="Days" id="Days" placeholder="xDays" type="text" class="field_s mandatory w-100" value="<%= pkgreps.getDays()%>" />
												<br /><a class="addDayItn w-100 text-center" herf="#">Create Days in Itinerary</a>
												<input type="hidden" name="hdnDays" id="hdnDays" placeholder="xDays" type="text" value="<%= sDays%>" />
												<input name="Nights" id="Nights" placeholder="xNights" type="hidden" class="field_s" value="<%= sNights%>" />
											</div>
										</div>
									</div>
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Currency</span>
											</div>
											<div class="fe-right">
												<div class="opa-flex">
													<select name="currency" id="currency">
														<option "Rs" <%= (pkgreps.getCurrency().equalsIgnoreCase("Rs")? "selected" : "" ) %> >Rs</option>
														<option "Dolor" <%= (pkgreps.getCurrency().equalsIgnoreCase("Dolor")? "selected" : "" ) %> >US Dolor</option>
													</select>
												</div>
											</div>
										</div>
									</div>
								
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Price Onwards</span>
											</div>
											<div class="fe-right">
												<div class="opa-flex">
													<!-- <strong class="left-label" style="padding: 10px 0 0;">
														<span class="webrupee">Rs.</span>
													</strong> -->
													<strong class="right-input">
														<input name="PriceOnwards" id="PriceOnwards" placeholder="xxxx.xx" type="text" class="field_s" value="<%= pkgreps.getPriceOnwards()%>" />
													</strong>
												</div>
											</div>
										</div>
									</div>
									
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>B2B Commission</span>
											</div>
											<div class="fe-right">
												<div class="opa-flex">
													<!-- <strong class="left-label" style="padding: 10px 0 0;">
														<span class="webrupee">Rs.</span>
													</strong> -->
													<strong class="right-input">
														<input name="commissionB2B" id="commissionB2B" placeholder="xxxx.xx" type="text" class="field_s" value="<%= pkgreps.getCommission()%>" />
													</strong>
												</div>
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>B2C Commission</span>
											</div>
											<div class="fe-right">
												<div class="opa-flex">
													<strong class="left-label" style="padding: 10px 0 0;">
														<span class="webrupee">Rs.</span>
													</strong>
													<strong class="right-input">
														<input name="commissionB2C" id="commissionB2C" placeholder="xxxx.xx" type="text" class="field_s" value="<%= pkgreps.getCommissionB2C()%>" />
													</strong>
												</div>
											</div>
										</div>
									</div>
									
									<!-- <div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Page Preview :</span>
											</div>
											<div class="fe-right">
												<strong><a onclick="gotoPageView()" style="color: red;font-size: 13px;cursor: pointer;">View Page</a></strong>
											</div>
										</div>
									</div> -->
								</div>
							</div>
					</div>
					<script>
						function addRemoveElementonload(addButtonId,removeButtonId,inputTobeClonedId,subTitle,paragraph){
							var elementCount = 0;
							$('.'+removeButtonId+':disabled').removeAttr('disabled');
							var c = $('.'+inputTobeClonedId+':first').clone(true);
								++elementCount
							$('.'+inputTobeClonedId+':last').after(c);
						}
					
						function addRemoveElement(addButtonId,removeButtonId,inputTobeClonedId,subTitle,paragraph,image){
							var elementCount = 0;
							$('#'+addButtonId).click(function() {
								$('.'+removeButtonId+':disabled').removeAttr('disabled');
								var c = $('.'+inputTobeClonedId+':first').clone(true);
									++elementCount
								$('.'+inputTobeClonedId+':last').after(c);
								$('.'+inputTobeClonedId+':last').after(c).find('input:text').val('');
								
								if (c.children('.itin_image_div')) {
									c.find('.itin_image_div').remove();
									console.log("removed itin image element");
								}
								if (c.children('.itin_image_btn_div')) {
									c.find('.itin_image_btn_div').remove();
									console.log("removed itin image btn div element");
								}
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
									$('.package_info>div').hide();
									$('.package_info>div').eq(j).show();
									if(j==1)
									{
										$('#heading').focus();
									}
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
							
							function addItinImageDiv(event, num) {
								if (event !== null) {
									event.preventDefault();
								}
								
								let htm = '<img id="preview_itin_image'+num+'"'+ 
									'style="width:150px; min-width:150px; min-height:100px;"'+
										'class="preview_itin_image'+num+'"'+
										'src="./images/no-image.jpg">'+

										'<input accept="image/*"'+ 
											'id="itinImageFile'+num+'" type="file"'+ 
											'onchange="doUploadFile(event, '+num+')" hidden/>'+
										'&nbsp;&nbsp;&nbsp;&nbsp;'+
										'<button class="btn button-dark" onclick="openItinImageFileChooser(event, \'itinImageFile'+num+'\')"'+
											'id="btnSelectItinImage'+num+'">'+
											'Select Image'+
										'</button>'+
										
										'<input name="image_itin_path_'+num+'"'+ 
										'id="image_itin_path_'+num+'"'+
										'class="image_itin_path_'+num+'"'+ 
										'hidden/>';
								$('#itin_img_div'+num).html(htm);
								$('#itin_image_add_btn'+num).attr('hidden', true);
								$('#itin_image_rem_btn'+num).attr('hidden', false);
							}
							
							function remItinImageDiv(event, num) {
								event.preventDefault();
								
								let htm = '<input name="image_itin_path_'+num+'" value="null" hidden>';
								
								if (confirm("Do you want to delete this image?")) {
									$('#itin_img_div'+num).html(htm);
									$('#itin_image_add_btn'+num).attr('hidden', false);
									$('#itin_image_rem_btn'+num).attr('hidden', true);
								}
								
							}
						</script>
						<!--section-left-end-->

					</div>

					<div class="col-lg-8 col-md-12 col-sm-12">

						<!--section-right-start-->
						<div class="package_detail_right">
							<div class="package_info_menu">
								<span class="sel">Tour Highlights</span>
								<span>Hotel Info</span>
								<span>Itinerary</span>
								<span>Meta Information</span>
								<span>Terms & Conditions</span>
								<span>Images</span>
							</div>
							<div class="package_info">
								<div>
									<div class="row">
										<div class="col-lg-12">
											<div class="form-group info-group">
												<h4>Itinerary Destinations</h4>
												<textarea cols="80" rows="3" id="itenary_destinations" name="itenary_destinations" ><%=itenary_destinations%></textarea>
											</div>
										</div>
										
										<div class="col-lg-12">
											<div class="form-group info-group">
												<h4>Main Includes : <input class="float_right btn btn-opa-light" type="button" id="addMainIncludes" value="Add +" /></h4>
												<ul>
													<li class="clonedMainIncludes">
														<div class="opa-flex opa-bi-input-wrap">
															<input id="main_includes" name="main_includes" type="text" class="mainIncludes" /> &nbsp; 
															<input type="button" class="delMainIncludes btn btn-opa-delete" value=" x " disabled="disabled" />
														</div>
													</li>
												</ul>
												<br />
												<hr />
											</div>
										</div>
										
										<div class="col-lg-12">
											<div class="form-group info-group">
												<h4>Includes Icon: &nbsp;&nbsp;&nbsp; (<em class="col_gray_dark">Please Select List of Icons to show in the package</em>)</h4>
												<table border="0" width="100%" cellpadding="2" cellspacing="1">
													<tr>
														<td width="33%">
															<ul class="icon-li">
															<%
																for(int i=0; i<Featuresdisplay.size(); i++)
																{
																	boolean check = false;
																	ArrayList arrdisplay = (ArrayList)Featuresdisplay.get(i);
																	String id=arrdisplay.get(0).toString();
																	
																	for(int j=0; j<AllFeaturesdisplay.size(); j++)
																	{
																		if(AllFeaturesdisplay.get(j).toString().equals(id))
																		{
																			check=true;
																		}
																	}
																	if(check==true)
																	{%>
																		<li class="checked"><input type="checkbox" name="featuresdisplay" checked="checked" value="<%=arrdisplay.get(0) %>" /> <%=arrdisplay.get(1) %></li>
																	<%}else{%>
																		<li class="unchecked"><input type="checkbox" name="featuresdisplay" value="<%=arrdisplay.get(0) %>" /> <%=arrdisplay.get(1) %></li>
															<%}}%>
															</ul>
														</td>
													</tr>
												</table>
												<br/>
											</div>
										</div>
									</div>
										
										
										<div class="col-lg-12">
											<div class="form-group info-group">
												<h4>Highlights of the tour</h4>
												<textarea cols="88" rows="3" id="Highlightsofthetour" name="Highlightsofthetour">
													<%= pkgreps.getHighlightsofthetour()%>
												</textarea>
											</div>
										</div>
										<script>
											$(document).ready(function(){
												addRemoveElement('addMainIncludes','delMainIncludes','clonedMainIncludes','mainIncludes','none');
												addRemoveElement('addImpNotes','delImpNotes','clonedImpNotes','impNotes','none');
												addRemoveElement('addIncludes','delIncludes','clonedIncludes','includes','none');	
												addRemoveElement('addExcludes','delExcludes','clonedExcludes','excludes','none');
												addRemoveElement('addOther1Description','delOther1Description','clonedOther1','other1Desc','none');
												addRemoveElement('addOther2Description','delOther2Description','clonedOther2','other2Desc','none');
												
												var str = "<%=request.getParameter("Dom_Int")%>";
												if(str=="D"){
													$('.icon-li li:contains("VISA")').hide();
												}
											});
										</script>
										
										<div class="col-lg-12">
											<div class="form-group info-group">
												<h4>Important Notes: <input class="float_right btn btn-opa-light" type="button" id="addImpNotes" value="Add +" /></h4>
												<ul>
													<li class="clonedImpNotes">
														<div class="opa-flex opa-bi-input-wrap">
															<input id="ImpNotes" name="ImpNotes" type="text" class="impNotes" /> &nbsp; 
															<input type="button" class="delImpNotes btn btn-opa-delete" value=" x " disabled="disabled" />
														</div>
													</li>
												</ul>
												<br />
												<hr />
												<h4>Cost Includes: <input class="float_right btn btn-opa-light" type="button" id="addIncludes" value="Add +" /></h4>
												<ul>
													<li class="clonedIncludes">
														<div class="opa-flex opa-bi-input-wrap">
															<input id="Includes" name="Includes" type="text" class="includes" /> &nbsp; 
															<input type="button" class="delIncludes btn btn-opa-delete" value=" x " disabled="disabled" />
														</div>
													</li>
												</ul>
												<br />
												<hr />
												<h4>Cost Excludes: <input class="float_right btn btn-opa-light" type="button" id="addExcludes" value="Add +" /></h4>
												<ul>
													<li class="clonedExcludes">
														<div class="opa-flex opa-bi-input-wrap">
															<input id="Excludes" name="Excludes" type="text" class="excludes" /> &nbsp; 
															<input type="button" class="delExcludes btn btn-opa-delete" value=" x " disabled="disabled" />
														</div>
													</li>
												</ul><br />
												<hr />
												
												<h4>Other 1 Name: 
												<input name="other1_name" id="other1_name" type="text" style="width:200px" value="<%=other1_name %>" />
												<input class="float_right btn btn-opa-light" type="button" id="addOther1Description" value="Add +" /></h4>
												<ul>
													<li class="clonedOther1">
														<div class="opa-flex opa-bi-input-wrap">
															<input id="other1_description" name="other1_description" type="text" class="other1Desc" /> &nbsp; 
															<input type="button" class="delOther1Description btn btn-opa-delete" value=" x " disabled="disabled" />
														</div>
													</li>
												</ul><br />
												
												<h4>Other 2 Name:
												<input name="other2_name" id="other2_name" type="text" style="width:200px" value="<%=other2_name %>" /> 
												<input class="float_right btn btn-opa-light" type="button" id="addOther2Description" value="Add +" /></h4>
												<ul>
													<li class="clonedOther2">
														<div class="opa-flex opa-bi-input-wrap">
															<input id="other2_description" name="other2_description" type="text" class="other2Desc" /> &nbsp; 
															<input type="button" class="delOther2Description btn btn-opa-delete" value=" x " disabled="disabled" />
														</div>
													</li>
												</ul><br />
											</div>
										</div>
										<br />
									</div>
								
								<div class="table_holder" align="center">
									<style>
										.table_holder input[type=button]{width:25%;display:inline-block;border:1px solid #116c81;border-radius:5px;background: #116c81;color:#ffffff;font-size:14px;line-height:30px;padding:0 10px;vertical-align:middle; margin: 0 3px 0 2px !important; height:35px;}
										.table_holder input[type=button]:hover{background:#116c81;cursor:pointer;}
										.table_holder input[type=button]:disabled{border:1px solid #e1e1e1;background:#f1f1f1;color:#bebebe;}
		
										.table_holder input[type=text]{line-height:30px;padding:0 5px;margin:5px;width:110px;height:35px;}
										.table_holder input[type=text].small {width:100px; height:35px}
										.table_holder input[type=text].medium {width: 75%;height:35px}
		
										.table_holder {padding:10px;}
										.table_holder h5{font-size:16px;line-height:40px;margin:5px 0;padding:0 5px;border-bottom:1px solid #bebebe;}
										
										#create_table {margin-top:10px;}
										#create_table div{overflow:auto;}
										#create_table table{background-color:#cccccc;}
										#create_table table tr{background-color:#ffffff;}
										#create_table h5 em{float:right;background:#9f0000;display:inline-block;width:15px;line-height:15px;color:#ffffff;border-radius:50px;cursor:pointer;font-size:10px;font-style:normal;padding:0px;margin:18px 0 0 0;text-align:center;z-index:0;}
									</style>
									<script>
										$(document).ready(function(){
											$('#create_cols').attr('disabled','disabled');
											$('#num_col').attr('disabled','disabled');
											$('#create_rows').attr('disabled','disabled');
											$('#num_row').attr('disabled','disabled');
											$('#tableMaker').attr('disabled','disabled');
											$('#addHeading').click(function(){
												if($('#heading').val()==''){
													alert('Add heading');
												}
												else{
													$('#create_table').append('<h5 align="left">'+$('#heading').val()+'<em>X</em></h5>');
													$('#create_cols').removeAttr('disabled');
													$('#num_col').removeAttr('disabled');
													$('#num_col').focus();
												}
											});						            
											
											var stringTD = '<td><input type="text" /></td>';
											var stringTR;
											
											$('#create_cols').click(function(){
											//alert(stringTD);
												var tdCount = $('#num_col').val();
												if(tdCount==''){
													alert('add column required');
													$('#num_col').focus();
												}
												else if(!$.isNumeric(tdCount)){
													alert('add only number');
													$('#num_col').focus();
												}
												else if(tdCount<1){
													alert('minimum 1 column is required');
													$('#num_col').focus();
												}
												else if(tdCount>25){
													alert('maximum 25 column can be added');
													$('#num_col').focus();
												}
												else{
													for(d=0;d<tdCount;d++){
														if(d==0){
															stringTD = stringTD;
														}
														else{
															stringTD = stringTD + ('<td><input type="text" /></td>');
														}
													}
													$('#create_rows').removeAttr('disabled');
													$('#num_row').removeAttr('disabled');
													$('#num_row').focus();
													stringTR = ('<tr>'+ stringTD +'</tr>');
													$(this).attr('disabled','disabled');
												}
											});

											$('#create_rows').click(function(){
												//alert(stringTR);
												var trCount = $('#num_row').val();
												if(trCount==''){
													alert('add rows required');
													$('#num_row').focus();
												}
												else if(!$.isNumeric(trCount)){
													alert('add only number');
													$('#num_row').focus();
												}
												else if(trCount<1){
													alert('minimum 1 row is required');
													$('#num_row').focus();
												}
												else if(trCount>25){
													alert('maximum 25 rows can be added');
													$('#num_row').focus();
												}
												else{
													for(r=0;r<trCount;r++){
														if(r==0){
															stringTR = stringTR;
														}
														else{
															stringTR = stringTR + ('<tr>'+ stringTD +'</tr>');
														}
													}
													$(this).attr('disabled','disabled');
													$('#tableMaker').removeAttr('disabled');
												}
											});
											
											$('#tableMaker').click(function(){
												$('#create_table').append('<div><table border="0" width="100%" cellpadding="9" cellspacing="1">'+ stringTR +'</table></div>');
												$('#create_cols').attr('disabled','disabled');
												$('#num_col').attr('disabled','disabled');
												$('#create_rows').attr('disabled','disabled');
												$('#num_row').attr('disabled','disabled');
												$('#tableMaker').attr('disabled','disabled');
												
												var tCount = $('#create_table table').length;
												
												$('#create_table').append('<span><input type="hidden" name="HotelHeading'+(tCount-1)+'" value="'+$('#heading').val()+'" /> <input type="hidden" name="Num_row'+(tCount-1)+'" id="Num_row'+(tCount-1)+'" value="'+$('#num_row').val()+'" /> <input type="hidden" name="Num_col'+(tCount-1)+'" id="Num_col'+(tCount-1)+'" value="'+$('#num_col').val()+'" /></sapn>')
												$('#NUMTBL').val(tCount);

												$('#heading').val('');
												$('#num_row').val('');
												$('#num_col').val('');
												
												for(q=0;q<tCount;q++){
													var TN = 'tbl_' +tCount;
													var iCount = $('#create_table table').eq(q).find('input').length;
													for(l=0;l<iCount;l++){
														$('#create_table table').eq(q).attr('id',q).find('input').eq(l).attr('name','tbl_'+q+'_cell_'+l);
													}
												}
																						
												stringTD='<td><input type="text" value="" /></td>';
												stringTR='';
												$('#heading').focus();
											});
											
											$('#create_table').delegate('em', 'click', function(){
												$(this).parent().next().next().remove();
												$(this).parent().next().remove();
												$(this).parent().remove();
												var x = $('#NUMTBL').val();
												$('#NUMTBL').val(x-1);
												
												var tCount = $('#create_table table').length;
												
												for(q=0;q<tCount;q++){
													var TN = 'tbl_' +tCount;
													var iCount = $('#create_table table').eq(q).find('input').length;
													for(l=0;l<iCount;l++){
														$('#create_table table').eq(q).attr('id',q).find('input').eq(l).attr('name','tbl_'+q+'_cell_'+l);
													}
													$('#create_table table').eq(q).next().find('input').eq(0).attr('name','HotelHeading'+q);
													$('#create_table table').eq(q).next().find('input').eq(1).attr('name','Num_row'+q);
													$('#create_table table').eq(q).next().find('input').eq(2).attr('name','Num_col'+q);
													
													$('#create_table table').eq(q).next().find('input').eq(0).attr('id','HotelHeading'+q);
													$('#create_table table').eq(q).next().find('input').eq(1).attr('id','Num_row'+q);
													$('#create_table table').eq(q).next().find('input').eq(2).attr('id','Num_col'+q);
												}
												
												$('#tableMaker').attr('disabled','disabled');
												$('#create_cols').attr('disabled','disabled');
												$('#create_rows').attr('disabled','disabled');
												$('#num_col').attr('disabled','disabled');
												$('#num_row').attr('disabled','disabled');
												$('#tableMaker').attr('disabled','disabled');
												$('#num_row').val('');
												$('#num_col').val('');
												$('#heading').val('').focus();
											});
											
											var textAreas = document.getElementsByTagName('textarea');
											
											for (var ij = 0; ij < textAreas.length; ij++) {
												
												var textContent = textAreas[ij].value;
												textAreas[ij].value = textContent.trim();
											}
										});
									</script>
									<div class="form-group">
										<div class="opa-flex">
											<input id="heading" class="medium" type="text" placeholder="Type table heading" />
											<input type="button" id="addHeading" value="Create Heading" style="margin-top: 4px !important;"/>
										</div>									
									</div>
									<br/>
									
									<div class="form-group">
										<div class="opa-flex" style="justify-content:center">
											<span>
												<input id="num_col" class="small" type="text" placeholder="No. Cols" maxlength="2" /> 
												<input type="button" id="create_cols" value="OK" />
											</span>
											<span>
												<input id="num_row" class="small" type="text" placeholder="No. Rows" maxlength="2" /> 
												<input type="button" id="create_rows" value="OK" />
											</span>
										</div>
									</div>
									
									<div class="form-group">
										<input type="button" id="tableMaker" value="Create Table" />
									</div>
									
									
									<div id="create_table" align="left">
										<%ArrayList<HotelinfoDTO> Hotelinfo = (ArrayList<HotelinfoDTO>) request.getAttribute("HotelinfodtoList");
										int numOfTable = Hotelinfo.size();
										for(int H=0;H<Hotelinfo.size();H++)
										{
											ArrayList<HotelinfodetailDTO> HotelinfodetailList = Hotelinfo.get(H).getHotelinfodetail();
											%>
											<h5><%=Hotelinfo.get(H).getHotelHeading()%><em>X</em></h5>
											<table width="100%" cellspacing="1" cellpadding="9" border="0">
											<%
												int TrCount= Integer.parseInt(Hotelinfo.get(H).getH_row()) ;
												int TdCount= Integer.parseInt(Hotelinfo.get(H).getH_coloum());
												for(int TR=0;TR<TrCount ;TR++){%>
													<tr>
													<%for(int TD=0;TD<TdCount;TD++){%>
														<td><input type="text" value="" /></td>
													<%}%>
													</tr>
												<%}%>
												</table>
												<span><input type="hidden" name="HotelHeading<%=H%>" id="HotelHeading<%=H%>" value="<%=Hotelinfo.get(H).getHotelHeading()%>" />
												<input type="hidden" name="Num_row<%=H%>" id="Num_row<%=H%>" value="<%=TrCount%>" />
												<input type="hidden" name="Num_col<%=H%>" id="Num_col<%=H%>" value="<%=TdCount%>" /></span>
											<%}%>
											<script>
												$(document).ready(function(){
													<%ArrayList<HotelinfoDTO> TblCount = (ArrayList<HotelinfoDTO>) request.getAttribute("HotelinfodtoList");
													for(int H=0;H<TblCount.size();H++)
													{
														ArrayList<HotelinfodetailDTO> HotelinfodetailList = Hotelinfo.get(H).getHotelinfodetail();
														int TrC= Integer.parseInt(Hotelinfo.get(H).getH_row()) ;
														int TdC= Integer.parseInt(Hotelinfo.get(H).getH_coloum());
														int totalTrTd=TrC*TdC;
														for(int l=0;l<totalTrTd;l++){
															//System.out.println("\n SIZE OD COUNTSS S S S S  : "+l );
													%>
														$('#create_table table').eq(<%=H%>).attr('id',<%=H%>).find('input').eq(<%=l%>).attr('name','tbl_'+<%=H%>+'_cell_'+<%=l%>);
														$('#create_table table').eq(<%=H%>).attr('id',<%=H%>).find('input').eq(<%=l%>).val('<%=HotelinfodetailList.get(l).getTextboxvalue()%>');
													<%}
													}%>
												});   
											</script>
									</div>
									<input type="hidden" id="NUMTBL" name="NUMTBL" value="<%=numOfTable %>" />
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
								</script>
								<div>
									<div class="row">
										<div class="col-lg-12">
											<div class="form-group info-group">
												<div id="daysTab" class="opa-flex day-tabs-wrapper">
													<% for(int i = 0; i < 20; i+=1) { %>
														<a href="#" class="button-white">Day <%=+(i+1)%></a>
													<%} %>
												</div>
											</div>
											
											<div class="form-group info-group">
												<% for(int i = 0; i < 20; i+=1) { %>
												<div id="packDays<%=+i%>" class="packDays">
													<div class="daysCount"><strong class="count">Day <%=+(i+1)%></strong></div>
													<div><input type="button" class="float_right button-white" id="addItinerary<%=+i%>" value="Add +"/></div>
													<script>
													$(document).ready(function(){
														addRemoveElement('addItinerary<%=+i%>','delItinerary<%=+i%>','itinerary<%=+i%>','subHeading<%=+i%>','paraGraph<%=+i%>');
													});
													</script>
													<h4><input name="dayHeading<%=+i%>" placeholder="Itinerary - Day Title" id="dayHeading" class="dayHeading" type="text"/></h4>
													<div id="itinerary" class="itinerary<%=+i%>">
														<div class="form-group">
															<input placeholder="Itinerary - Sub Title" name="subHeading<%=+i%>" class="subHeading<%=+i%>" id="subHeading" type="text"/>
															
														</div>
														
														<div class="form-group">
															<textarea placeholder="Info Paragraph" id="paraGraph" name="paraGraph<%=+i%>" class="paraGraph<%=+i%>" cols="60" rows="3"></textarea>
														</div>
														
														<div class="form-group text-right itin_image_btn_div">
															<button class="button-dark" id="itin_image_add_btn<%=+i%>" onclick="addItinImageDiv(event, <%=+i%>)">
																+ <i class="fa fa-camera"></i>
															</button>
															<button class="button-white" id="itin_image_rem_btn<%=+i%>" onclick="remItinImageDiv(event, <%=+i%>)" hidden>
																x <i class="fa fa-camera"></i>
															</button>
														</div>
														
														
														<div class="form-group itin_image_div" id="itin_img_div<%=+i %>"></div>
														
														<div class="form-group float-right">
															<input type="button" class="delItinerary<%=+i%>" id="delItinerary" value=" - " disabled="disabled" />
														</div>
													</div>
													<br />
												</div>
												<%} %>
												<%
													ArrayList<dayMasterDTO> dayhead = pkgreps.getDayMaster();
													for(int n=0;n<dayhead.size();n++){
												%>
												<script>
													var countt = <%= dayhead.size()%>;
													$(document).ready(function(){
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
														/* String string_images = subhead.get(m).getImage();
														System.out.println("string_images *******"+string_images); */
														/* String[] Image_parts = string_images.split("~#~");
														System.out.println("String para *******"+string_para);
														System.out.println("string_subhead *******"+string_subhead); */
				
																						
													for (int l=0; l < Para_parts.length; l++)
													{
														//System.out.println(l + " No. of para found in " + (n+1) + "Day");
														%>
															<script>
																$(document).ready(function(){
																	if(<%=l%>>0){
																		addRemoveElementonload('addItinerary'+<%=n%>,'delItinerary'+<%=n%>,'itinerary'+<%=n%>,'subHeading'+<%=n%>,'paraGraph'+<%=n%>);
																	}
																	$('.subHeading<%=n%>').eq(<%=l%>).val('<%=subHead_parts[l]%>');
																	$('.paraGraph<%=n%>').eq(<%=l%>).val('<%=Para_parts[l]%>');
																});
															</script>
														<%
													}
													
														if (string_images != null && !string_images.equals("") && !string_images.equals("null")) {
															
													%>
													<script>
													$(document).ready(function(){
														addItinImageDiv(event, <%=n %>);
														$('.preview_itin_image<%=n%>').attr('src', '../travlogy_ws/api/v1/agency/view-file?fileName=<%=string_images%>&type=PROFILE_PHOTO');
														$('.image_itin_path_<%=n%>').val('<%=string_images%>');
													});
													</script>
													<%
														}
													/* for (int l=0; l < Image_parts.length; l++)
													{ */
														//System.out.println(l + " No. of para found in " + (n+1) + "Day");
														%>
															<%-- <script>
																$(document).ready(function(){
																	
																	$('.preview_itin_image<%=n%>').eq(<%=l%>).attr('src', '../travlogy_ws/api/v1/agency/view-file?fileName=<%=Image_parts[l]%>&type=PROFILE_PHOTO');
																	$('.image_itin_path_<%=n%>').eq(<%=l%>).val('<%=Image_parts[l]%>');
																});
															</script> --%>
														<%
													/* } */
													}
												}
												%>
												
											</div>
										</div>
									</div>
								</div>
								<div class="meta-section">
									<div class="row">
										<div class="col-lg-12">
											<div class="form-group info-group ">
												<h4>Package Meta Information</h4>
											</div>
											
											<div class="form-group info-group">
												<div class="opa-flex">
													<span class="fe-right">
														Package Title
													</span>
													<span class="fe-left">
														<input type="text" name="packageTitle" id="packageTitle" value="<%=packageTitle %>" />
													</span>
												</div>
											</div>
											
											<div class="form-group info-group">
												<div class="opa-flex">
													<span class="fe-right">
														Package Meta Description
													</span>
													<span class="fe-left">
														<textarea name="metaDescription" id="metaDescription" rows="3" cols="60"><%=metaDescription %></textarea>
													</span>
												</div>
											</div>
											
											<div class="form-group info-group">
												<div class="opa-flex">
													<span class="fe-right">
														Package Meta Keywords
													</span>
													<span class="fe-left">
														<textarea class="" name="metaKeyword" id="metaKeyword" rows="3" cols="60"><%=metaKeyword %></textarea>
													</span>
												</div>
											</div>
											
											<div class="form-group info-group">
												<div class="opa-flex">
													<span class="fe-right">
														Latitude
													</span>
													<span class="fe-left">
														<input type="text" name="Latitude" id="Latitude" value="<%=Latitude %>" />
													</span>
												</div>
											</div>
											
											<div class="form-group info-group">
												<div class="opa-flex">
													<span class="fe-right">
														Longitude
													</span>
													<span class="fe-left">
														<input type="text" name="Longitude" id="Longitude" value="<%=Longitude %>" />
													</span>
												</div>
											</div>
											
										</div>
									</div>
									
								</div>
								<div>
									<div class="row">
										<div class="col-lg-12">
											<div class="form-group info-group">
												<h4>Terms & Conditions : (Show General Terms & Conditions) 
												<input class="float_right btn btn-opa-light" type="button" id="addTandC" value="Add +" /></h4>
												<ul>
													<li class="clonedTandC">
														<div class="opa-flex opa-bi-input-wrap">
															<input id="TandC" name="TandC" type="text" class="TandC" /> &nbsp; 
															<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />
														</div>
													</li>
												</ul>
											</div>
											
											<div class="form-group info-group ati-group">
												<h4>Additional terms/conditions : 
												<input class="float_right btn btn-opa-light" type="button" id="addAddnlTandC" value="Add +" onclick="addAtnc(event)"/></h4>
												<div id="additional_tnc_inputs" class="ati-container">
												<%
												
												ArrayList<AdditionalTNC> aTNCList = pkgreps.getAdditionalTNC();
												if (aTNCList != null && aTNCList.size() > 0) {
												for (int i = 0; i < aTNCList.size(); i++) {
													AdditionalTNC aTNC = aTNCList.get(i);
													
												%>
													<div class="ati-div" id="atnc<%=i%>">
														<div class="opa-flex ati-head-btn-group">
															<span class="btn-ati btn-ati-light" 
																onclick="addAtncContent('atnc<%=i%>')"> Add text </span>
															<span class="btn-ati btn-ati-dark" 
																onclick="removeAtnc('atnc<%=i%>', <%=aTNC.getId()%>)"> Delete </span>
														</div>
														
														<div class="ati-head-group">
															<input name="atncheadid<%=i%>" value="<%=aTNC.getId()%>"hidden/>
															<input type="text" class="ati-head" 
																name="atnchead<%=i%>" 
																placeholder="Additional term/condition header"
																value="<%=aTNC.getHeading()%>"
															/>
														</div>
													<%
													ArrayList<AtncContent> atccontentList = aTNC.getContent();
													
													if (atccontentList != null && atccontentList.size() > 0) {
													for (int j = 0; j < atccontentList.size(); j++) {
														AtncContent atccontent = atccontentList.get(j);
													%>		
														<div class="ati-content-group" id="ahead<%=i%>con<%=j%>">
															<div class="opa-flex opa-bi-input-wrap">
																<input name="atnccontent<%=i%>id<%=j%>" value="<%=atccontent.getId()%>" hidden/>
																<input type="button" class="delAti btn btn-opa-delete" value=" x " 
																	onclick="removeAtncContent('ahead<%=i%>con<%=j%>', <%=atccontent.getId()%>)"
																/>
																<input type="text" name="atncont<%=i%>" 
																	class="ati-content" 
																	placeholder="Additional term/condition content"
																	value="<%=atccontent.getContent()%>"/>
																
															</div>
														</div>
													<% }} %>
													</div>
												<%	
												}}
												%>
												</div>
											</div>
										</div>
									</div>
									<script type="text/javascript">
									function addAtnc(event) {
										event.preventDefault();
										var atncDiv = $('#additional_tnc_inputs');
										var addnlTncDivs = $(".ati-div");
										var dlen = addnlTncDivs !== null ? addnlTncDivs.length : 0;
										var idr = dlen+1;
										
										if (dlen > 0) {
											var lastAtn = addnlTncDivs[dlen-1].id;
											var strnum = lastAtn.substring(4, lastAtn.length);
											idr = parseInt(strnum)+1;
										}
										
										var div_id = "atnc"+idr;
										var contId = "acon"+idr;
										
										var atncHtm = 
											'<div class="ati-div" id="'+div_id+'">'+
												
												'<div class="opa-flex ati-head-btn-group">'+
													'<span class="btn-ati btn-ati-light" onclick="addAtncContent(\''+div_id+'\')"> Add text </span>'+
													'<span class="btn-ati btn-ati-dark" onclick="removeAtnc(\''+div_id+'\')"> Delete </span>'+
												'</div>'+
												
												'<div class="ati-head-group">'+
													'<input type="text" class="ati-head" name="atnchead'+idr+'" placeholder="Additional term/condition header"/>'+
												'</div>'+
												
												'<div class="ati-content-group" id="'+contId+'">'+
													'<div class="opa-flex opa-bi-input-wrap">'+
														'<input type="button" class="delAti btn btn-opa-delete" value=" x " onclick="removeAtncContent(\''+contId+'\')"/>'+
														'<input type="text" name="atncont'+idr+'" class="ati-content" placeholder="Additional term/condition content"/>'+
													'</div>'+
												'</div>';
												
											'</div>';
											
											
										atncDiv.append(atncHtm);
									}
									
									function addAtncContent(atncId) {
										var atncContDiv = $('#'+atncId);
										
										var atncContents = atncContDiv.find('.ati-content-group');
										var atLen = atncContents !== null ? atncContents.length : 0;
										var anum = atLen;
										var refNum = atncId.substring(4, atncId.length);
										refNum = parseInt(refNum);
										
										if (atLen > 0) {
											var lastAtncId = $(atncContents[atLen-1]).attr('id');
											var strnum = lastAtncId.substring(4, lastAtncId.length);
											anum = parseInt(strnum)+1;
										}
										
										var contId = "acon"+anum;
										
										var atncContentHtm =
											'<div class="ati-content-group" id="'+contId+'">'+
												'<div class="opa-flex opa-bi-input-wrap">'+
													'<input type="button" class="delAti btn btn-opa-delete" value=" x " onclick="removeAtncContent(\''+contId+'\')"/>'+
													'<input type="text" name="atncont'+refNum+'" class="ati-content" placeholder="Additional term/condition content"/>'+
												'</div>'+
											'</div>';
										
										atncContDiv.append(atncContentHtm);
									}
									
									function removeAtnc(divid, hId) {
										/* var atncDiv = document.getElementById(divid);
										atncDiv.parentNode.removeChild(atncDiv); */
										var atncDiv = $('#'+divid);
										atncDiv.remove();
										
										if (hId !== null) {
											var cnf = confirm("Do you want to delete this statement?");
											
											if (cnf) {
												$('#additional_tnc_inputs')
													.append('<input name="ahDelete" value="'+hId+'" hidden/>');
											}
										}
									}
									
									function removeAtncContent(divid, cId) {
										var atncDiv = $('#'+divid);
										atncDiv.remove();
										
										if (cId !== null) {
											$('#additional_tnc_inputs')
												.append('<input name="acDelete" value="'+cId+'" hidden/>');
										}
									}
									</script>
									<!--<table width="100%" border="0" cellspacing="0" cellpadding="0">
									<tr>
										<td>
											<h4>Terms & Conditions : (Show General Terms & Conditions) 
											<input class="float_right" type="button" id="addTandC btn btn-opa-dark" value="Add +" /></h4>
											<ul>
												<li class="clonedTandC">
												<input id="TandC" name="TandC" type="text" class="TandC" /> &nbsp; 
												<input type="button" class="delTandC" value=" - " disabled="disabled" /></li>
											</ul>
										</td>
									</tr>
									</table>  -->
								</div>
								<%
								//ArrayList<CategoryDTO> DCountlist = (ArrayList<CategoryDTO>) request.getAttribute("CategorydtoList");
								//for(int i=0; i< DCountlist.size() ;i++)
								{
								//	ArrayList<PackageDTO> PcountList = DCountlist.get(i).getPackageMaster();
								%>
									<div>
										<p><strong>Image Size Must be less than 500KB</strong></p>
										
										<div class="row">
											<div class="col-lg-6 col-md-6">
												<div class="opa-feature-image-wrap text-center">
													<strong>Image 1</strong>
													<div align="center" id="down_img1">
														<img id="pkg_img1" src="<%= image_url %>path=/<%=domInt%>/<%=pkgreps.getCategoryid()%>/<%=pkgreps.getDealid()%>/<%=pkgreps.getImagename1()%>" width="225" /><br />
														<br/>
														<a href="#" class="button" id="remove_img1" title="Change & upload new image">Change Image</a>
														<br/><br/>
													</div>
													
													<div id="up_img1" style="display:none;">
														<input name="nameofimagefile1" id="nameofimagefile1" type="file" class="field_m" />
														<a href="#" id="btn_upload1" onClick="funImageUpload('<%=pkgreps.getDomInt()%>','<%=pkgreps.getCategoryid()%>','<%=pkgreps.getDealid()%>','1')" style="background-color:#00ff00;display:inline-block;height:21px;width:21px;margin:0 0 0 0;border:1px solid #bebebe;">
														<img src="images/save_icon_rev.png" /></a> &nbsp; 
														<a href="#" id="cancel_up1" style="background-color:#ff0000;display:inline-block;height:21px;width:21px;border:1px solid #bebebe;margin:0 0 10px 0;">
														<img src="images/cancel_icon_rev.png" /></a>
														<input name="fileChooser1" id="fileChooser1" type="hidden" />
													</div>
												</div>
											</div>
											
											<div class="col-lg-6 col-md-6">
												<div class="opa-feature-image-wrap text-center">
													<strong>Image 2</strong>
													<div align="center" id="down_img2">
														<img id="pkg_img2" src="<%= image_url %>path=/<%=domInt%>/<%=pkgreps.getCategoryid()%>/<%=pkgreps.getDealid()%>/<%=pkgreps.getImagename2()%>" width="225" /><br />
														<br/>
														<a href="#" class="button" id="remove_img2" title="Change & upload new image">Change Image</a>
														<br/><br/>
													</div>
													
													<div id="up_img2" style="display:none;">
														<input name="nameofimagefile2" id="nameofimagefile2" type="file" class="field_m" />
														<a href="#" id="btn_upload2" onClick="funImageUpload('<%=pkgreps.getDomInt()%>','<%=pkgreps.getCategoryid()%>','<%=pkgreps.getDealid()%>','2')" style="background-color:#00ff00;display:inline-block;height:21px;width:21px;margin:0 0 0 0;border:1px solid #bebebe;">
														<img src="images/save_icon_rev.png" /></a> &nbsp; 
														<a href="#" id="cancel_up2" style="background-color:#ff0000;display:inline-block;height:21px;width:21px;border:1px solid #bebebe;margin:0 0 10px 0;">
														<img src="images/cancel_icon_rev.png" /></a>
														<input name="fileChooser2" id="fileChooser2" type="hidden" />
													</div>
												</div>
											</div>
										</div>
										
										<div class="row">
											<div class="col-lg-6 col-md-6">
												<div class="opa-feature-image-wrap text-center">
													<strong>Image 3</strong>
													<div align="center" id="down_img3">
														<img id="pkg_img3" src="<%= image_url %>path=/<%=domInt%>/<%=pkgreps.getCategoryid()%>/<%=pkgreps.getDealid()%>/<%=pkgreps.getImagename3()%>" width="225" /><br />
														<br/>
														<a href="#" class="button" id="remove_img3" title="Change & upload new image">Change Image</a>
														<br/><br/>
													</div>
													
													<div id="up_img3" style="display:none;">
														<input name="nameofimagefile3" id="nameofimagefile3" type="file" class="field_m" />
														<a href="#" id="btn_upload3" onClick="funImageUpload('<%=pkgreps.getDomInt()%>','<%=pkgreps.getCategoryid()%>','<%=pkgreps.getDealid()%>','3')" style="background-color:#00ff00;display:inline-block;height:21px;width:21px;margin:0 0 0 0;border:1px solid #bebebe;">
														<img src="images/save_icon_rev.png" /></a> &nbsp; 
														<a href="#" id="cancel_up3" style="background-color:#ff0000;display:inline-block;height:21px;width:21px;border:1px solid #bebebe;margin:0 0 10px 0;">
														<img src="images/cancel_icon_rev.png" /></a>
														<input name="fileChooser3" id="fileChooser3" type="hidden" />
													</div>
												</div>
											</div>
											
											<div class="col-lg-6 col-md-6">
												<div class="opa-feature-image-wrap text-center">
													<strong>Image 4</strong>
													<div align="center" id="down_img4">
														<img id="pkg_img4" src="<%= image_url %>path=/<%=domInt%>/<%=pkgreps.getCategoryid()%>/<%=pkgreps.getDealid()%>/<%=pkgreps.getImagename4()%>" width="225" /><br />
														<br/>
														<a href="#" class="button" id="remove_img4" title="Change & upload new image">Change Image</a>
														<br/><br/>
													</div>
													
													<div id="up_img4" style="display:none;">
														<input name="nameofimagefile4" id="nameofimagefile4" type="file" class="field_m" />
														<a href="#" id="btn_upload4" onClick="funImageUpload('<%=pkgreps.getDomInt()%>','<%=pkgreps.getCategoryid()%>','<%=pkgreps.getDealid()%>','4')" style="background-color:#00ff00;display:inline-block;height:21px;width:21px;margin:0 0 0 0;border:1px solid #bebebe;">
														<img src="images/save_icon_rev.png" /></a> &nbsp; 
														<a href="#" id="cancel_up4" style="background-color:#ff0000;display:inline-block;height:21px;width:21px;border:1px solid #bebebe;margin:0 0 10px 0;">
														<img src="images/cancel_icon_rev.png" /></a>
														<input name="fileChooser4" id="fileChooser4" type="hidden" />
													</div>
												</div>
											</div>
										</div>
										
										<div class="row">
											<div class="col-lg-6 col-md-6">
												<div class="opa-feature-image-wrap text-center">
													<strong>Image 5</strong>
													<div align="center" id="down_img5">
														<img id="pkg_img5" src="<%= image_url %>path=/<%=domInt%>/<%=pkgreps.getCategoryid()%>/<%=pkgreps.getDealid()%>/<%=pkgreps.getImagename5()%>" width="225" /><br />
														<br/>
														<a href="#" class="button" id="remove_img5" title="Change & upload new image">Change Image</a>
														<br/><br/>
													</div>
													
													<div id="up_img5" style="display:none;">
														<input name="nameofimagefile5" id="nameofimagefile5" type="file" class="field_m" />
														<a href="#" id="btn_upload5" onClick="funImageUpload('<%=pkgreps.getDomInt()%>','<%=pkgreps.getCategoryid()%>','<%=pkgreps.getDealid()%>','5')" style="background-color:#00ff00;display:inline-block;height:21px;width:21px;margin:0 0 0 0;border:1px solid #bebebe;">
														<img src="images/save_icon_rev.png" /></a> &nbsp; 
														<a href="#" id="cancel_up5" style="background-color:#ff0000;display:inline-block;height:21px;width:21px;border:1px solid #bebebe;margin:0 0 10px 0;">
														<img src="images/cancel_icon_rev.png" /></a>
														<input name="fileChooser5" id="fileChooser5" type="hidden" />
													</div>
												</div>
											</div>
											<div class="col-lg-6 col-md-6"></div>
										</div>
										
									</div>
								<%
									}
								%>
								<script type="text/javascript">
									$(document).ready(function() {
										/* $("#validfrom").datepicker({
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
										}); */
										
										$("#validfrom").datepicker({
											format:"dd-mm-yyyy",
											uiLibrary: 'bootstrap4'
										});
										$("#validtill").datepicker({
											format:"dd-mm-yyyy",
											uiLibrary: 'bootstrap4'
										});
									});
								</script>
							</div>
						</div>
						<!--section-right-end-->

					</div>

				</div>

				<div class="clear"></div>
				<div class="package_submit" align="center">
					<button onclick="goBacktoCategory(event)" class="btn btn-opa-light">Back to Category</button> 
					<button type="submit" id="btn_submit" onclick="Validatevalues(event, <%=pkgreps.getDealid() %>,'<%=pkgreps.getCategoryid() %>')" class="btn btn-opa-dark">Update Package</button>
				</div>
				<script type="text/javascript">
					function goBacktoCategory(ev) {
						ev.preventDefault();
						window.location.href='categoryadmin.do'
					}
				</script>
			</div>
			
		</div>
		</form>
        <button class="btn_back_to_top" id="btn_back_to_top" onclick="backToTop()">
			<i class="fa fa-arrow-up"></i>
		</button>
        <jsp:include page="/WEB-INF/footer.jsp" ></jsp:include>
		<script type="text/javaScript">
			window.onscroll = function() {initNav()};
	
			var navbar = document.getElementById("opa_navbar");
			var sticky = navbar.offsetTop;
			var btn_btt = document.getElementById("btn_back_to_top");
	
			function initNav() {
				document.getElementById('submitForm').classList.add("mt-150");
				if (window.pageYOffset >= sticky) {
			    navbar.classList.add("sticky")
			  } else {
			    navbar.classList.remove("sticky");
			  }
			  
			  if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
				  btn_btt.style.display = "block";
			  } else {
				  btn_btt.style.display = "none";
			  }
			}
			
			function backToTop() {
				var body = $("html, body");
				body.stop().animate({scrollTop:0}, 500, 'swing', function() {
					console.log("Animation has finished");
				});
			}
		</script>
	</body>
</html>
<%
}catch(Exception e){
	e.printStackTrace();
}
%>