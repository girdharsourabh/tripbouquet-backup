<jsp:directive.page import="java.util.ArrayList"/>
<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.dev.packages.dto.CategoryDTO"%>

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
	String scategoryId="";
	String sPackagename="";
	String sStartFrom="";
	String sEndAt="";
	String sValidFrom="";
	String sValidTill="";
	String sHighlightsofthetour="";
	String sNights="";
	String sDays="";
	String sPriceOnwards="";
	String sdayheading="";
	String sheading="";
	String sparagraph="";
	String scostInclude="";
	String scostExclude="";
	String standC="";
	String sCategoryname="";
	String sImagename="";
	String sImpNotes="";
	String sCommissionB2C="0";
	String sCommission = "0";
       
       
	if(request.getAttribute("sPackagename")!=null)
	{
	
		//scategoryId=request.getAttribute("scategoryId").toString();
		sPackagename=request.getAttribute("sPackagename").toString();
		sStartFrom=request.getAttribute("sStartFrom").toString();
		sEndAt=request.getAttribute("sEndAt").toString();
		sValidFrom=request.getAttribute("sValidFrom").toString();
		sValidTill=request.getAttribute("sValidTill").toString();
		sHighlightsofthetour=request.getAttribute("sHighlightsofthetour").toString();
		sNights=request.getAttribute("sNights").toString();
		sDays=request.getAttribute("sDays").toString();
		sPriceOnwards=request.getAttribute("sPriceOnwards").toString();
		
		sCommission=request.getAttribute("sCommission").toString();
		sCommissionB2C=request.getAttribute("sCommissionB2C").toString();
		
		//sdayheading=request.getAttribute("sdayheading").toString();
		sheading=request.getAttribute("sheading").toString();
		sparagraph=request.getAttribute("sparagraph").toString();
		scostInclude=request.getAttribute("scostInclude").toString();
		scostExclude=request.getAttribute("scostExclude").toString();
		standC=request.getAttribute("standC").toString();
		sImagename=request.getAttribute("sImagename").toString();
		sImpNotes=request.getAttribute("sImpNotes").toString();
	}
	
	String tabIndex = "0";
	if(optType.equalsIgnoreCase("-1"))
		tabIndex="0";
	else
		tabIndex = "4";

	ArrayList Featuresdisplay = new ArrayList();
	
	if(request.getAttribute("arrDISPLAY")!=null){
		Featuresdisplay=(ArrayList)request.getAttribute("arrDISPLAY");
	}
	
	
	
	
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
		<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" />
		<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css" />
		<link rel="stylesheet" href="styles/jquery-confirm-3.3.2.css" type="text/css"/>
		<link href="./styles/reset.css" rel="stylesheet" type="text/css" />
		<link href="./styles/style.css" rel="stylesheet" type="text/css" />
		<link href="./styles/custom-theme/jquery-ui-1.10.3.custom.min.css" rel="stylesheet" type="text/css" />
		<link href="./styles/multiselecthelper.css" rel="stylesheet" type="text/css" />
		<link href="//maxcdn.bootstrapcdn.com/bootstrap/3.3.0/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
		<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-select@1.13.14/dist/css/bootstrap-select.min.css">
		<link href="https://unpkg.com/gijgo@1.9.13/css/gijgo.min.css" rel="stylesheet" type="text/css" />
		<link href="https://cdn.quilljs.com/1.3.6/quill.snow.css" rel="stylesheet">
		<script src="//maxcdn.bootstrapcdn.com/bootstrap/3.3.0/js/bootstrap.min.js"></script>
		<script src="//code.jquery.com/jquery-1.11.1.min.js"></script>
		<script type="text/javascript" src="./scripts/jquery.bpopup.min.js"></script>
		<script type="text/javascript" src="./scripts/tooltop.js"></script>
		<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-confirm/3.3.2/jquery-confirm.min.js"></script>
		<script type="text/javascript" src="./scripts/multiselecthelper.js"></script>
		<script src="https://cdn.jsdelivr.net/npm/bootstrap-select@1.13.14/dist/js/bootstrap-select.min.js"></script>
		<script src="https://unpkg.com/gijgo@1.9.13/js/gijgo.min.js" type="text/javascript"></script>
		<script src="https://cdn.quilljs.com/1.3.6/quill.js"></script>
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
		   	
		   	function Validatevalues()
		 	{
  
  
  				if (confirm("Are you sure ?") == true) 
				{
	  				$('#fileChooserThumbnail').val($('#nameofthumbnailfile').val());
	  				
		        	if(document.getElementById("PackageName").value=="")
	               	{
	                 	alert("Please enter package name");
	                 	element.focus();
	                 	return false;
	               	}

		               
		        	else if(document.getElementById("fileChooserThumbnail").value=="")
		            {
		                 alert("Please Browse Image ");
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
			               
			        var regex=/^[0-9.]+$/;;     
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
				               	/*
				    else if(document.getElementById("dayHeading").value=="")
			               {
			                 alert("Day Heading should not be empty");
			                 element.focus();
			                 return false;
			               }
				
					if(document.getElementById("subHeading").value=="")
			               {
			                 alert("Day Heading should not be empty");
			                 element.focus();
			                 return false;
			               }
			             
					else if(document.getElementById("paraGraph").value=="")
			               {
			                 alert("Itinerary information should not be empty");
			                 element.focus();
			                 return false;
			               }
			                 */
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
							       // alert("element name"+input.attr('name'));
							       // alert("element value : "+input.val());
							        if(!regex.test(input.val()))
							        {
							        	//var textInput = input.val();
							        	//textInput.replace(/[`~!@#$%^&*()_|+\-=?;:<>\{\}\[\]\\\/]/gi, '');
							        	//console.log("invalid data replaced");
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
								        	//textInput.replace(/[`~!@#$%^&*()_|+\-=?;:<>\{\}\[\]\\\/]/gi, '');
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
							if(document.getElementById("submitflag").value=="true")
							{	
								document.submitForm.action="category.do";
				            		document.submitForm.submit();	
							}
							else
								alert("Kindly Check Size and Format of Thumbnail File and upload again.");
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
			       
		    }
		</script>
		<link href="./styles/package-admin-styles.css" rel="stylesheet" type="text/css" />
		<style>
		.bootstrap-select .dropdown-toggle .filter-option-inner-inner {
			max-width: 250px;
		}
		/* .addDayItn {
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
		} */
		#pkg_img.opa-flex {
			justify-content:center;
		}
		.package_detail_left .thumbnail-section {
			margin: 30px 10px 30px;
    		border: solid 1px #ccc;
		}
		
		</style>
	</head>
	<body onload="">
		<jsp:include page="/WEB-INF/package_header.jsp"></jsp:include>
		<%
		if (session.getAttribute("logdeIn") == null && !session.getAttribute("logdeIn").toString().equals("lOgdEIn@UsEr")) {
			return;
		}
		%>
		<form  name="submitForm" method="post" enctype="multipart/form-data" class="submit-form" id="submitForm">
		<input type=hidden id="categoryId" name="categoryId" value="<%=request.getParameter("categoryId") %>">
		<input type="hidden" name="Dom_Int" id="Dom_Int" value="<%=request.getParameter("Dom_Int")%>" />
		<input type="hidden" name="addPackage" id="addPackage" value="true" />
		<input type="hidden" name="submitflag" id="submitflag" value="flag" />
		
		
		<div class="page-content request-display">
			<div class="wrapper search_form">

				<div class="row">
					<!--left section start-->
					<div class="col-lg-4">

						<div class="package_detail_left">
							<div class="row">
								<div class="col-lg-12">
									<div class="form-group">
										<label class="text-center">
											Adding Package in
										</label>
										<select class="selectpicker w-100" name="categoriesStr" 
											multiple id="category_multi_sel"
											style="overflow-x:hide; width:100%;">
									
											<option value="" disabled>Select Category</option>
											
											<%
												ArrayList<CategoryDTO> DCountlistN = 
												(ArrayList<CategoryDTO>) request.getAttribute("CategorydtoList");
												
												String selectedCategory = request.getAttribute("selectedCategory").toString();
												for(int i=0; i< DCountlistN.size() ;i++) {
											%>
											<option <%=DCountlistN.get(i).getCategoryId().equals(selectedCategory) ? "selected" : "" %>
											value="<%=DCountlistN.get(i).getCategoryId() %>">
												<%=DCountlistN.get(i).getCategorydescription() %>
											</option>
											<%
												}
											%>
										</select>
										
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
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<strong class="fnt_14">SITES : </strong>
											</div>
											
											<div class="fe-right">
												<select id="sites" name="sites" disabled>
													<option value="both" selected>BOTH</option>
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
											<input name="PackageName" id="PackageName" placeholder="Package Title Here" type="text" class="field_m" value="<%= sPackagename%>" />
										</div>
										
										<div class="form-group text-center">
											<p><strong>Thumbnail Image Size Must be less than 50KB</strong></p>
											<span id="pkg_img" class="opa-flex">
												<input name="nameofthumbnailfile" id="nameofthumbnailfile" type="file" class="field_m" />
											</span>
											<input name="fileChooserThumbnail" id="fileChooserThumbnail" type="hidden" />
											<script type="text/javascript">
											$('#nameofthumbnailfile').bind('change', function() 
											   {
												var x=this.files[0].size/1024;
												
												var type=this.files[0].type;
												
												var arr=type.split("/");
												
												x=parseFloat(x);
												
												if(x>50)
												{
													alert('Thumbnail  file size is must be less than 50 KB');
													$('#submitflag').val('false');
												}
												else if(arr[1]!="jpeg" && arr[1]!="gif" && arr[1]!="png" && arr[1]!="jpg")
												{
													alert('Thumbnail  file must be .gif or .jpeg or .jpg or .png ');
													$('#submitflag').val('false');
												}
												else
													$('#submitflag').val('true');
												
											});
											</script>
										</div>
									</div>
								
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Start from</span>
											</div>
											<div class="fe-right">
												<input name="StartFrom" id="StartFrom" placeholder="Start City" type="text" class="field_s" value="<%= sStartFrom%>" />
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Ends at</span>
											</div>
											<div class="fe-right">
												<input name="EndAt" id="EndAt" placeholder="End City" type="text" class="field_s" value="<%= sEndAt%>" />
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Valid from Date</span>
											</div>
											<div class="fe-right">
												<input name="ValidFrom" id="validfrom" placeholder="DD-MM-YYYY" type="text" class="date-field" value="<%= sValidFrom%>" />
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
													<select name="fromHours">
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
													<select name="fromMinutes">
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
													<select name="fromSeconds">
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
												<input name="ValidTill" id="validtill" placeholder="DD-MM-YYYY" type="text" class="date-field" value="<%= sValidTill%>" />
											</div>
										</div>
									</div>
									
									<div class="form-group">
										<div class="opa-flex">
											<div class="fe-left">
												<span>Valid till Time:<br><br>HH:MM:SS</span>
											</div>
											
											<div class="fe-right">
												<div class="opa-flex pack_time">
													<select name="tillHours">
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
													<select name="tillMinutes">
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
													<select name="tillSeconds">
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
												$(document).ready(function(){
												$.urlParam = function(name){
													var results = new RegExp('[\?&]' + name + '=([^&#]*)').exec(window.location.href);
													if (results==null){
													   return null;
													}
													else{
													   return results[1] || 0;
													}
												}
													$('#Days').change(function(){
														var info = $(this).val();
														$('#Nights').val(info-1);
													});
												});
											 	</script>
												<input name="Days" id="Days" placeholder="xDays" type="text" class="field_s mandatory" value="<%= sDays%>" />
												<br /><a class="addDayItn" herf="#">Create Days in Itinerary</a>
												<input type="hidden" name="hdnDays" id="hdnDays" placeholder="xDays" type="text" value="<%= sheading%>" />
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
														<option "Rs">Rs</option>
														<!-- <option "Dolor">US Dolor</option> -->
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
														<input id="PriceOnwards" name="PriceOnwards" placeholder="xxxx.xx" type="text" class="field_s" value="<%= sPriceOnwards%>" />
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
														<input name="commissionB2B" id="commissionB2B" placeholder="xxxx.xx" type="text" class="field_s" value="0" />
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
													<!-- <strong class="left-label" style="padding: 10px 0 0;">
														<span class="webrupee">Rs.</span>
													</strong> -->
													<strong class="right-input">
														<input name="commissionB2C" id="commissionB2C" placeholder="xxxx.xx" type="text" class="field_s" value="0" />
													</strong>
												</div>
											</div>
										</div>
									</div>
									
								</div>
							</div>
							
						</div>
						<script>
		
							function addRemoveElement(addButtonId,removeButtonId,inputTobeClonedId,subTitle,paragraph)
							{
								var elementCount = 0;
								$('#'+addButtonId).click(function() 
								{
									$('.'+removeButtonId+':disabled').removeAttr('disabled');
									var c = $('.'+inputTobeClonedId+':first').clone(true);
				
										++elementCount;
										if (c.children('.itin_image_div')) {
											c.find('.itin_image_div').remove();
											console.log("removed itin image element");
										}
										
										if (c.children('.itin_image_btn_div')) {
											c.find('.itin_image_btn_div').remove();
											console.log("removed itin image btn div element");
										}
										
										//c.children('.'+subTitle).attr('name',subTitle+(elementCount) );
										//c.children('.'+paragraph).attr('name',paragraph+(elementCount) );
										
									$('.'+inputTobeClonedId+':last').after(c);
									$('.'+inputTobeClonedId+':last').after(c).find('input:text').val('');
									//$(this).prev().text((elementCount+1));
								});
								
								$('.'+removeButtonId).click(function() 
								{
									//if (confirm('continue delete?')) {//When alert is not required comment this 'if'
										--elementCount;
										$(this).closest('.'+inputTobeClonedId).remove();
										$('.'+removeButtonId).attr('disabled',($('.'+inputTobeClonedId).length  < 2));
									//}
								});
							}
							$(document).ready(function()
							{
								$('.package_info>div:not(:first)').hide();
								$('.package_info_menu span').click(function(){
									var j = $(this).index();
									$('.package_info_menu span').removeClass();
									$(this).addClass('sel');
									//alert(j);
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
						</script>

					</div>
					<!--left section end-->

					<!--right section start-->
					<div class="col-lg-8">

						<div class="package_detail_right">
							<div class="package_info_menu">
								<span class="sel">Tour Highlights</span>
								<span>Hotel Info</span>
								<span>Itinerary</span>
								<span>Meta Information</span>
								<span>Terms & Conditions</span>
							</div>
							<div class="package_info">
								<div>
									<div class="row">
										<div class="col-lg-12">
											<div class="form-group info-group">
												<h4>Itinerary Destinations</h4>
												<textarea cols="87" rows="3" id="itenary_destinations" name="itenary_destinations" value=""></textarea>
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
									</div>
									
									<div class="col-lg-12">
										<div class="form-group info-group">
											<h4>Includes Icon: &nbsp;&nbsp;&nbsp; (<em class="col_gray_dark">Please Select List of Icons to show in the package</em>)</h4>
											<table border="0" width="100%" cellpadding="2" cellspacing="1">
												<tr>
													<td width="33%">
														<ul class="icon-li">
														<%for(int i=0; i<Featuresdisplay.size(); i++){ 
															ArrayList arrdisplay = (ArrayList)Featuresdisplay.get(i);
														%>
															<li>
																<input type="checkbox" name="featuresdisplay" value="<%=arrdisplay.get(0) %>" /> <%=arrdisplay.get(1) %>
															</li>
														<%} %>
														</ul>
													</td>
												</tr>
											</table>
											<br/>
										</div>
									</div>
									
									<div class="col-lg-12">
										<div class="form-group info-group">
											<h4>Highlights of the tour</h4>
											<textarea cols="87" rows="3" id="Highlightsofthetour" name="Highlightsofthetour" value="<%= sHighlightsofthetour%>"></textarea>
										</div>
										<script>
										  $(document).ready(function(){
											//addRemoveElement(addButtonId,removeButtonId,inputTobeClonedId,subHeading,paragraph)
											addRemoveElement('addMainIncludes','delMainIncludes','clonedMainIncludes','mainIncludes','none');
											addRemoveElement('addImpNotes','delImpNotes','clonedImpNotes','impNotes','none');
											addRemoveElement('addIncludes','delIncludes','clonedIncludes','includes','none');
											addRemoveElement('addExcludes','delExcludes','clonedExcludes','excludes','none');
											addRemoveElement('addOther1Description','delOther1Description','clonedOther1','other1Desc','none');
											addRemoveElement('addOther2Description','delOther2Description','clonedOther2','other2Desc','none');
										  });
									  </script>
									</div>
									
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
														<input id="Excludes" name="Excludes" type="text" class="includes" /> &nbsp; 
														<input type="button" class="delIncludes btn btn-opa-delete" value=" x " disabled="disabled" />
													</div>
												</li>
											</ul><br />
											<hr />
											
											<h4>
												Other 1 Name: <input name="other1_name" id="other1_name" type="text" style="width:200px" value="" />
												<input class="float_right btn btn-opa-light" type="button" id="addOther1Description" value="Add +" />
											</h4>
											<ul>
												<li class="clonedOther1">
													<div class="opa-flex opa-bi-input-wrap">
														<input id="other1_description" name="other1_description" type="text" class="other1Desc" /> &nbsp;
														<input type="button" class="delOther1Description btn btn-opa-delete" value=" x " disabled="disabled" />
													</div>
												</li>
											</ul><br />
											
											<h4>
												Other 2 Name: <input name="other2_name" id="other2_name" type="text" style="width:200px" value="" /> 
												<input class="float_right btn btn-opa-light" type="button" id="addOther2Description" value="Add +" />
											</h4>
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
			
								<div class="table_holder" align="center" style="width:100%">
									<style>
										.table_holder input[type=button]{width:25%;display:inline-block;border:1px solid #380044;border-radius:5px;background: #380044;color:#ffffff;font-size:14px;line-height:30px;padding:0 10px;vertical-align:middle; margin: 0 3px 0 2px !important; height:35px;}
										.table_holder input[type=button]:hover{background:#380044;cursor:pointer;}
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
												//alert(stringTR);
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
												//alert(stringTR);
											});
											
											$('#tableMaker').click(function(){
												 $('#create_table').append('<div><table border="0" width="100%" cellpadding="9" cellspacing="1">'+ stringTR +'</table></div>');
												$('#create_cols').attr('disabled','disabled');
												$('#num_col').attr('disabled','disabled');
												$('#create_rows').attr('disabled','disabled');
												$('#num_row').attr('disabled','disabled');
												$('#tableMaker').attr('disabled','disabled');
		
												var iCount = $('#create_table input').length;
												var tCount = $('#create_table table').length;
												   $('#create_table').append('<input type="hidden" name="HotelHeading'+(tCount-1)+'" value="'+$('#heading').val()+'" /> <input type="hidden" name="Num_row'+(tCount-1)+'" value="'+$('#num_row').val()+'" /> <input type="hidden" name="Num_col'+(tCount-1)+'" value="'+$('#num_col').val()+'" />')
		
												$('input#NUMTBL').val(tCount);
		
												$('#heading').val('');
												$('#num_row').val('');
												$('#num_col').val('');
												
												for(q=0;q<tCount;q++){
													var TN = 'tbl_' +tCount;
													//alert(TN);
													for(l=0;l<iCount;l++){
														   $('#create_table table').eq(q).attr('id',q).find('input').eq(l).attr('name','tbl_'+q+'_cell_'+l);
													}
												}
																						
												stringTD='<td><input type="text" /></td>';
												stringTR='';
												$('#heading').focus();						                
												//alert(TN +'---'+ l);
											});
											
											$('#create_table').delegate('em', 'click', function(){
												$(this).parent().next().remove();
												$(this).parent().remove();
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
									
									<div id="create_table" align="left"></div>
									<input type="hidden" id="NUMTBL" name="NUMTBL" value="0" />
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
											$('div.packDays').hide();
											$('div.packDays').eq(k-2).show();
		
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
									fdata.append('type', "PROFILE_PHOTO");
									console.log(fdata);
									
									var url= '../travlogy_ws/api/v1/agency/upload-file';
									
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
									event.preventDefault();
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
									$('#itin_img_div'+num).html("");
									$('#itin_image_add_btn'+num).attr('hidden', false);
									$('#itin_image_rem_btn'+num).attr('hidden', true);
								}
								</script>
								   <div>	
								   	
								   	<div class="row">
								   		<div class="col-lg-12">
								   			<div class="form-group info-group">
								   				<div id="daysTab" class="opa-flex day-tabs-wrapper" style="margin: 20px 0 0 0;">
								   					<% for(int i = 0; i < 20; i+=1) { %>
														<a href="#" class="button-white">Day <%=+(i+1)%></a>
													<%} %>
								   				</div>
								   			</div>
								   			
								   			<div class="form-group info-group">
								   				<% for(int i = 0; i < 20; i+=1) { %>
												<div id="packDays<%=+i%>" class="packDays">
													<div class="daysCount"><strong class="count">Day <%=+(i+1)%></strong></div>
													<div><input type="button" class="float_right button-white" id="addItinerary<%=+i%>" value="Add +" style="padding: 3px 5px 4px 7px;" /></div>
													<script>
													$(document).ready(function(){
														addRemoveElement('addItinerary<%=+i%>','delItinerary<%=+i%>','itinerary<%=+i%>','subHeading<%=+i%>','paraGraph<%=+i%>');
													  });
													</script>
													<h4><input name="dayHeading<%=+i%>" placeholder="Itinerary - Day Title" id="dayHeading" class="dayHeading" type="text" /></h4>
													<div id="itinerary" class="itinerary<%=+i%>">
														<div class="form-group">
															<input placeholder="Itinerary - Sub Title" name="subHeading<%=+i%>" class="subHeading<%=+i%>" id="subHeading" type="text" />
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
														
														<div class="form-group itin_image_div" 
															id="itin_img_div<%=+i %>"></div>
														
														<div class="form-group float-right">
															<input type="button" class="delItinerary<%=+i%>" id="delItinerary" value=" - " disabled="disabled" />
														</div>
													</div>
													<br />
												</div>
												<%} %>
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
														<input type="text" name="packageTitle" id="packageTitle"/>
													</span>
												</div>
											</div>
											
											<div class="form-group info-group">
												<div class="opa-flex">
													<span class="fe-right">
														Package Meta Description
													</span>
													<span class="fe-left">
														<textarea name="metaDescription" id="metaDescription" rows="3" cols="60"></textarea>
													</span>
												</div>
											</div>
											
											<div class="form-group info-group">
												<div class="opa-flex">
													<span class="fe-right">
														Package Meta Keywords
													</span>
													<span class="fe-left">
														<textarea class="" name="metaKeyword" id="metaKeyword" rows="3" cols="60"></textarea>
													</span>
												</div>
											</div>
											
											<div class="form-group info-group">
												<div class="opa-flex">
													<span class="fe-right">
														Latitude
													</span>
													<span class="fe-left">
														<input type="text" name="Latitude" id="Latitude" />
													</span>
												</div>
											</div>
											
											<div class="form-group info-group">
												<div class="opa-flex">
													<span class="fe-right">
														Longitude
													</span>
													<span class="fe-left">
														<input type="text" name="Longitude" id="Longitude"/>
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
													
													<%
														String x=request.getParameter("Dom_Int").toString();
														if(x.equalsIgnoreCase("D"))
														{
													%>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Prices are based on a minimum of 2 adults traveling	together." /> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Prices are based on Standard Rooms."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Surcharge is applicable for a passenger traveling	alone."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="'Child Rate' applies to children, between	the ages of 2 to 12 years."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Prices for Non Indian Nationals are available on request."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="These rates are not applicable during any Meetings, Incentives, Conferences, Trade-fairs and High Season."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="All bookings and confirmations are subject to	availability."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Amendment	charges, cancellation charges will be applicable as per our terms &	conditions."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Any increase	in the hotel tariffs, fuel charges or taxes, which may come into effect	prior to the departure, will lead to an increase in the tour price. Any	difference in the price will be payable by the client."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="There will be no refund on unused service."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="The hotel names are given for guideline purpose. The	confirmation could be in the same or an alternate hotel in a similar category, subject	to availability."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Rates are subject to change, without prior notice."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="All booking terms & conditions of Travlogy.com will	apply."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															
													<%
														}
														else if(x.equalsIgnoreCase("I"))
														{
													%>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Travel package is based on minimum 02 adult passengers traveling together."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Prices are based on Standard Rooms unless otherwise specified."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Child No Bed rates apply for children between the ages of 2 and 11 years sharing parent's bed."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Surcharge is applicable for a passenger traveling alone."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="All bookings and confirmations are subject to availability."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="The International check-in time is1400 hrs & check-out time is 1200 hrs."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="The details of the sightseeing tours mentioned are indicative. The same may differ and the final details will be advised at the time of confirmation."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Name changes will be considered as a cancellation in a booking."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Amendment charges and / or cancellation charges will be applicable as per our terms & conditions."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="Any increase in the hotel tariffs, sightseeing / transfer rates, fuel charges or taxes, rate of exchange, surcharges, etc. which may come into effect prior to the departure, will lead to an increase in the package price. Any difference in the price will be payable by the client."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="No refund on unused services."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="In case of non-availability of hotel, alternate options will be suggested which may involve any increase in price and hotels."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="All prices are subject to change without prior notice."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
															<li class="clonedTandC">
																<div class="opa-flex opa-bi-input-wrap">
																	<input id="TandC" name="TandC" type="text" class="TandC" value="All bookings terms & conditions of Travlogy.com will apply."/> &nbsp; 
																	<input type="button" class="delTandC btn btn-opa-delete" value=" x " disabled="disabled" />	
																</div>
															</li>
													<%
														}
													%>
													
												</ul>
											</div>
										</div>
									</div>
									
									<div class="form-group info-group ati-group">
										<h4>Additional terms/conditions :
											<input class="float_right btn btn-opa-light"
												type="button" value="Add +"
												onclick="addAtnc(event)" 
											/>
										</h4>
										<div id="additional_tnc_inputs" class="ati-container"></div>
									</div>
								</div>
								
								  <script type="text/javascript">
									$(function() {
										$('.multiselect-ui').multiselect({
											includeSelectAllOption: true
										});
									});
									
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
									
									function removeAtnc(divid) {
										/* var atncDiv = document.getElementById(divid);
										atncDiv.parentNode.removeChild(atncDiv); */
										var atncDiv = $('#'+divid);
										atncDiv.remove();
									}
									
									function removeAtncContent(divid) {
										var atncDiv = $('#'+divid);
										atncDiv.remove();
									}
		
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

					</div>
					<!--right section end-->
				</div>
				
				<div class="clear"></div>
				<div class="package_submit" align="center">
					<button onclick="goBacktoCategory(event)" class="btn btn-opa-light">Back to Category</button> 
					<button type="button" id="btn_submit" onclick="Validatevalues()" class="btn btn-opa-dark">Add / Update Package</button>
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
			$(document).ready(function() {
				$('#opa_nav_toggle').on('click', function(ev) {
					ev.preventDefault();
					var menu_wrap = $('.opa-nav-menu-wrap');
					if (menu_wrap.css("display") == "none") {
						menu_wrap.css("display", "block");
					} else {
						menu_wrap.css("display", "none");
					}
				});
			});
		</script>
	</body>

</html>
<%
}catch(Exception e){
	e.printStackTrace();
}
%>