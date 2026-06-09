<%@page import="org.apache.jasper.tagplugins.jstl.core.ForEach"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<jsp:directive.page import="java.util.ArrayList"/>
<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%@page import="java.util.ArrayList"%>
<%@ page import="java.util.*,java.text.*" errorPage=""%>

<%@page import="com.dev.packages.dto.CategoryDTO"%>
<%@page import="com.dev.packages.dto.PackageDTO"%>
<%@page import="com.dev.admin.actions.Common"%>

<%

try
{
	String yearLimit = "";
	CategoryDTO categoryNameList= null;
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
	String sCategoryname="";
	if(request.getAttribute("sCategoryname")!=null)
	{
		sCategoryname=request.getAttribute("sCategoryname").toString();
	}

	if(request.getAttribute("categoryName")!=null)
	{
		categoryNameList = (CategoryDTO)request.getAttribute("categoryName");
	}
	//System.out.println("optType "+optType);
	String tabIndex = "0";
	if(optType.equalsIgnoreCase("-1"))
		tabIndex="0";
	else
		tabIndex = "4";
	//System.out.println("optType "+optType);

	String approval_type="notApproved";
	String user_department="";

	if(request.getAttribute("approval_type")!=null && !request.getAttribute("approval_type").toString().isEmpty())
	{
		approval_type=request.getAttribute("approval_type").toString();
	}
	if(session.getAttribute("user_department")!=null)
		user_department=session.getAttribute("user_department").toString();
	
	//String w_url = "http://172.16.100.104:8080/ArzooPackageEntry/";//AppConfigurationFinder.getInstance().getConfigValue("ImageReader.httplink");

	String w_url=request.getRequestURL().toString();
	String newurl=w_url.substring(7,w_url.length());
	int length=newurl.lastIndexOf("/");
	w_url = Common.getKeyValue("Globals.siteurl") +Common.getKeyValue("Globals.URLRewriting.URL");
	
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		<%
        if(!"".equalsIgnoreCase(site_title))
        {
        %>
            <title><%= site_title %></title>
        <%
        }
        %>
        <title>Package Admin - Category Page</title>
		<link href="./styles/reset.css" rel="stylesheet" type="text/css" />
		<link href="./styles/style.css" rel="stylesheet" type="text/css" />
		<link href="./styles/custom-theme/jquery-ui-1.10.3.custom.min.css" rel="stylesheet" type="text/css" />
		<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css" integrity="sha384-MCw98/SFnGE8fJT3GXwEOngsV7Zt27NXFoaoApmYm81iuXoPkFOJwJ8ERdknLPMO" crossorigin="anonymous"/>
		<!--<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" />-->
		<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css" />
		<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-select@1.13.14/dist/css/bootstrap-select.min.css">
		<link rel="stylesheet" href="styles/jquery-confirm-3.3.2.css" type="text/css"/>
		<link rel="stylesheet" href="https://cdn.datatables.net/1.10.25/css/dataTables.bootstrap4.min.css" />
		<link href="./styles/package-admin-styles.css" rel="stylesheet" type="text/css" />
		<script type="text/javascript" src="scripts/prototype.js"></script>
		<script type="text/javascript" src="scripts/ReusableAjax.js"></script>
		
		<!-- <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script> -->
		<script type="text/javascript" src="https://code.jquery.com/jquery-3.5.1.js" ></script>
		<script type="text/javascript" src="scripts/jquery-1.10.2.min.js"></script>
		<script type="text/javascript" src="./scripts/jquery-ui-1.10.3.custom.min.js"></script>
		<script type="text/javascript" src="./scripts/jquery.bpopup.min.js"></script>
		<script type="text/javascript" src="./scripts/tooltop.js"></script>
		<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-confirm/3.3.2/jquery-confirm.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/js/bootstrap.min.js" integrity="sha384-ChfqqxuZUCnJSK3+MXmPNIyE6ZbWh2IMqE241rYiqJxyMiZ6OW/JmZQ5stwEULTy" crossorigin="anonymous"></script>
		<script src="https://cdn.jsdelivr.net/npm/bootstrap-select@1.13.14/dist/js/bootstrap-select.min.js"></script>
		<script type="text/javascript" src="https://cdn.datatables.net/1.10.25/js/jquery.dataTables.min.js"></script>
		<script type="text/javscript" src="https://cdn.datatables.net/1.10.25/js/dataTables.bootstrap4.min.js"></script>

		<script type="text/javascript">
			
			jq(document).ready(function() {

				TPL.Result.Filtering();

		    });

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
		   			alert("Please enter the given captcha.");
			       document.submitForm.j_captcha_response[i].focus();
			       return false;
			    }
			    if(document.submitForm.j_captcha_response[i].value != document.submitForm.cap2[i].value)
			    {
			    	alert("Please enter valid captcha");
			    	document.submitForm.j_captcha_response[i].focus();
			        return false;
			    }

			    return true;
		   	}

		   	 function swepService(args)
		    {


		    }
		   //	function submitForms()
		   // {
		    //	document.submitForm.action="FlightSearchProgress.do";
		    //	document.submitForm.submit();
		   // }
		  //  function submitPackageForm(packageType)
		  //  {
		    //	if(validatePackageParameters(packageType))
		    //	{
		    	//	//alert(packageType);
		    	//	document.submitForm.packageType.value = packageType;
		    	//	document.submitForm.action="updateRequest.do";
		    	//	document.submitForm.submit();
		    	//}
		   // }

		    $(document).ready(function(){
		    	var catgo_id = parseInt($('#categoryID').val());
//		    	alert(catgo_id);
				if(catgo_id>0){
		    		$('#category_box div.wrapper').hide().eq(catgo_id-1).show();
		    	}
		    	else
		    	{
		    		$('#category_box div.wrapper').show();
		    	}

		    	$('.category_title').click(function(){
		    		$(this).next().toggle();
		    	});
		    	$('.holiday_form').click(function(){
		    		$(this).find('span').toggle();
		    		$(this).next('div').toggle();
		    	});
		    });

		    function addRemoveElement(addButtonId,removeButtonId,inputTobeClonedId,subHeading,paragraph){
				var elementCount = 0;
				$('#'+addButtonId).click(function() {
					$('.'+removeButtonId+':disabled').removeAttr('disabled');
					var c = $('.'+inputTobeClonedId+':first').clone(true);

						++elementCount
						c.children('.'+subHeading).attr('name',subHeading+(elementCount) );
						c.children('.'+paragraph).attr('name',paragraph+(elementCount) );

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
				function gotoPackageDetail(Dom_int,caregoryid,dealid)
			    {
  		    		document.submitForm.Dom_Int.value=Dom_int;
  		    		document.submitForm.categoryId.value = caregoryid;
		    		document.submitForm.dealId.value = dealid;
		    		document.submitForm.action="requestdisplay.do";
		    		document.submitForm.submit();
			    }
			    function gotoAddPackageDetail(caregoryid,Dom_int,categoryListName)
			    {
		    		document.submitForm.categoryId.value = caregoryid;
		    		document.submitForm.Dom_Int.value = Dom_int;
		    		document.submitForm.categoryListName.value = categoryListName;
		    		document.getElementById("addPackage").value="true";
		    		document.submitForm.action="packageadmin.do";
		    		document.submitForm.submit();
			    }

			    function approvePackages()
			    {
			    	var flag="false";
			    	var checks=document.getElementsByName("check_package");
			    	for(var i=0;i<checks.length;i++)
			    	{
			    		if(checks[i].checked==true)
			    		{
			    			flag="true";
			    			document.submitForm.action="Approve-Package.do";
		    				document.submitForm.submit();
		    				return true;
			    		}
			    	}

			    	if(flag=="false")
			    	{
				    	var checks1=document.getElementsByName("check_category");
				    	for(var i=0;i<checks1.length;i++)
				    	{
				    		if(checks1[i].checked==true)
				    		{
				    			document.submitForm.action="Approve-Package.do";
			    				document.submitForm.submit();
			    				return true;
				    		}
				    	}
				    }

			    	alert("Please select atleast one package to Approve ! ");
			    	return false;
			    }

			    function changeApprovedType()
			    {
			    	document.submitForm.action="AdminCategory.do";
					document.submitForm.submit();
			    }

			    function setApprovalType()
			    {
			    	var app_type='<%=approval_type%>';
			    	if(app_type!="")
			    	{
			    		document.getElementById("approve_category_type").value=app_type;
			    	}

			    }

			    function gotoCopyDealPage()
			    {
			    	document.submitForm.action="DealCopy.do";
					document.submitForm.submit();
			    }
			    
		</script>
		<style type="text/css">
			.opa-text-input {
				height:40px;
			}
			
		</style>

	</head>
	<body onload="swepService('<%= tabIndex %>');setApprovalType()">
		<jsp:include page="/WEB-INF/package_header.jsp"></jsp:include>
		<%
		if (session.getAttribute("logdeIn") == null && !session.getAttribute("logdeIn").toString().equals("lOgdEIn@UsEr")) {
			return;
		}
		%>
		<div class="page-content" id="pageContent">
			<div class="wrapper">
			<script>
				$(document).ready(function(){
					
					$('.category_list ul').hide();
					var check = 0;
					$('span#edit_cat').click(function(){
						if($(this).hasClass('on')){
							$(this).find('i#i1').show();
							$(this).find('i#i2').hide();
							$('.category_list h2 #cStr').show();
							$('.category_list h2 #cInp').hide();
							$('.category_list h2 #edit_cat').removeClass();

							$(this).removeClass('on');
							$(this).prev().hide();
							$(this).prev().prev().show();
							$(this).prev().children().val($(this).prev().prev().text());
						}
						else{
							$('span#edit_cat').find('i#i1').show();
							$('span#edit_cat').find('i#i2').hide();
							$(this).find('i#i1').hide();
							$(this).find('i#i2').show();
							$('.category_list h2 #cStr').show();
							$('.category_list h2 #cInp').hide();
							$('.category_list h2 #edit_cat').removeClass();

							$(this).addClass('on');
							$(this).prev().show();
							$(this).prev().prev().hide();
							$(this).prev().children().val($(this).prev().prev().text());
						}
					});
					$('.category_list h2 p em').click(function(){
						var stat = $(this).parent().prev().prev().prev().prev().attr('class');
						if(stat=='on')
						{
							var x = $(this).text();
							if(x==0){
								alert('There are no Package added in this category')
							}
							else{
								$(this).parent().parent().next().slideToggle();
							}
						}
						else if(stat=='off')
						{
							alert('Please Activate This Category to Add Package');
						}
					});

				if($('span#actDact_cat').hasClass('off'))
				{
					$(this).toggleClass('on off');
					$(this).next().next().next().toggle().next().toggle();
					$(this).next().toggleClass('grey ');
				}
				else
				{

				}

				if($('span#actDact_package').hasClass('off'))
				{
					$(this).toggleClass('on off');
					$(this).next().next().next().toggle().next().toggle();
					$(this).next().toggleClass('grey ');
				}
				else
				{

				}

				$('span#actDact_cat').click(function(){
					$(this).toggleClass('on off');
					$(this).next().next().next().toggle().next().toggle();
					$(this).next().toggleClass('grey ');
				});

				$('span#actDact_package').click(function(){
					$(this).toggleClass('on off');
					$(this).next().next().next().toggle().next().toggle();
					$(this).next().toggleClass('grey ');
				});

				$('#domAddCat').click(function(){
					$('#int_cat_name').val('');
					var crntCatName = [];
					var strLength = $('div#dom').find('h2 strong').length;
					var newCatNmae = $('#dom_cat_name').val();
					for(f=0;f<strLength;f++){
						crntCatName.push($('div#dom').find('h2 strong').eq(f).text());
					}
					if(newCatNmae==''){
						alert("Please type a name for new category");
						$('#dom_cat_name').focus();
					}
					else if(jQuery.inArray(newCatNmae,crntCatName)!==-1){
						alert("Category name already exist, choose different name");
						$('#dom_cat_name').focus();
					}
					else if(newCatNmae.substr(newCatNmae.length-1)==' '){
						newCatNmae = newCatNmae.substr(0, newCatNmae.length-1);
						$('#dom_cat_name').val(newCatNmae);
						//alert(newCatNmae+'--');
						document.submitForm.action="categoryadmin.do";
		    			document.submitForm.submit();
						//gotoCreatcategory();
					}
					else{
						document.submitForm.action="categoryadmin.do";
		    			document.submitForm.submit();
					}
				});

				$('#intAddCat').click(function(){
					$('#dom_cat_name').val('');
					var crntCatName = [];
					var strLength = $('div#int').find('h2 strong').length;
					var newCatNmae = $('#int_cat_name').val();
					for(f=0;f<strLength;f++){
						crntCatName.push($('div#int').find('h2 strong').eq(f).text());
					}
					if(newCatNmae==''){
						alert('Please type a name for new category');
						$('#int_cat_name').focus();
					}
					else if(jQuery.inArray(newCatNmae,crntCatName)!==-1){
						alert('Category name already exists, please choose different name');
						$('#int_cat_name').focus();
					}
					else if(newCatNmae.substr(newCatNmae.length-1)==' '){
						newCatNmae = newCatNmae.substr(0, newCatNmae.length-1);
						$('#int_cat_name').val(newCatNmae);
						document.submitForm.action="categoryadmin.do";
		    			document.submitForm.submit();
					}
					else
					{
						document.submitForm.action="categoryadmin.do";
		    			document.submitForm.submit();
					}
				});

				});
			</script>
			<form id="submitForm" name="submitForm" method="post">
			<input type="hidden" name="dealId" id="dealId" value="<%=request.getAttribute("dealId")%>" />
			<input type="hidden" name="categoryId" id="categoryId" value="<%=request.getAttribute("caregoryid")%>" />
			<input type="hidden" name="Dom_Int" id="Dom_Int" value="<%=request.getAttribute("Dom_int")%>" />
			<input type="hidden" name="addPackage" id="addPackage" value="false">
			<input type="hidden" name="categoryListName" id="categoryListName" value="<%=request.getAttribute("categoryListName")%>" />
			
			
			<div class="row" style="padding-top:30px;">
				<%
				if(session.getAttribute("adminUser")!=null && session.getAttribute("adminUser").toString().equalsIgnoreCase("true")) {
				%>
				<div class="col-lg-6 col-md-6 col-sm-12">
					<div class="form-group opa-flex">
						<select class="form-control opa-select w-50" name="approve_category_type" id="approve_category_type">
							<% System.out.println("Approval type ********* "+request.getAttribute("approval_type")); %>
							<% if (request.getAttribute("approval_type").equals("approved")) { %>
							<option value="notApproved">Not Approved</option>
							<option value="approved" selected>Approved</option>
							<% } else { %>
							<option value="notApproved" selected>Not Approved</option>
							<option value="approved">Approved</option>
							<% } %>
						</select>
						&nbsp; &nbsp; &nbsp;
						<input type="submit" class="btn btn-opa-dark" name="Change Approved Type" value="Show" onclick="changeApprovedType()">
					</div>
				</div>
				<%
				}
				%>
				<div class="col-lg-6 col-md-6 col-sm-12">
					<div class="form-group">
						<input class="btn btn-opa-dark" name="Copy Deal" value="Copy Deal" onclick="location.href = '${pageContext.request.contextPath}/DealCopy.jsp';"></input>
					</div>
				</div>
			</div>
				

			<div class="row">
				<div class="col-lg-12" style="padding-top:40px;border-bottom: 1px dashed #ccc; padding-bottom: 10px;">
					<span class="section_label">
						Holiday Packages
					</span>
				</div>
				<div class="col-lg-12">
					<div class="opa-tab">
						<a class="opa-tab-btn active" onclick="openCat(event, 'domestic')">
							<h6>Domestic</h6>
						</a>
						<a class="opa-tab-btn" onclick="openCat(event, 'international')">
							<h6>International</h6>
						</a>
						<a class="opa-tab-btn" onclick="openCat(event, 'request')">
							<h6>Request</h6>
						</a>
					</div>
				</div>
				<div class="col-lg-12">
					<div id="domestic" class="opa-tab-cont">
					<%
						if(!user_department.equalsIgnoreCase("outbound"))
						{
					%>
						<div class="holiday_catego" id="dom">
							<h1>Domestic Holidays Packages</h1>
							<div class="opa-flex w-100 h-40">
								<input type="text" 
									placeholder="Create a New Domestic Holiday Category" 
									id="dom_cat_name" 
									name="dom_cat_name" 
									value="" 
									class="category opa-text-input category-creation-input"
									style="margin:0" /> &nbsp; 
								<input id="domAddCat" class="btn btn-opa-dark" value="Create Category"/>
							</div>
							
							<div class="category_box">
							<%
							ArrayList<CategoryDTO> DCountlist = (ArrayList<CategoryDTO>) request.getAttribute("CategorydtoList");

							for(int i=0; i< DCountlist.size(); i++)
							{
								ArrayList<PackageDTO> PcountList = DCountlist.get(i).getPackageMaster();
							%>
								<div class="category_list opa-card">
									<h2>
										<%
										if(session.getAttribute("adminUser")!=null && session.getAttribute("adminUser").toString().equalsIgnoreCase("true"))
										{
										%>
												<!-- <input type="checkbox" id="check_category" name="check_category" value="<%=DCountlist.get(i).getCategoryId()%>"> -->
										<%
										}
										%>
										<i><%=DCountlist.get(i).getCategoryId()%>.</i>
										<span id="actDact_cat" onclick="funActDactCategory(<%=(i) %>,'<%=DCountlist.get(i).getCategoryId()%>','<% if(Integer.parseInt(DCountlist.get(i).getActive())==1){ %>0<%}else{%>1<%} %>')"  class="<% if(Integer.parseInt(DCountlist.get(i).getActive())==1){ %>on<%}else{%>off<%} %>" title="Activate/Deactivate Category & Packages"><img src="./images/on-off_icon_rev.png" /></span>
										<strong id="cStr" class="<% if(Integer.parseInt(DCountlist.get(i).getActive())==1){ %><%}else{%>grey<%} %>"><%=DCountlist.get(i).getCategorydescription() %></strong>
										<strong id="cInp" style="display:none;"><input type="text" id="catname_<%=i %>" name="catname_<%=i %>" value="<%=DCountlist.get(i).getCategorydescription() %>" /> <span id="save_cat" title="Save Changes" onclick="funUpdateCategoryName('<%=i%>','<%=DCountlist.get(i).getCategoryId() %>',$('#catname_<%=i%>').val())"><i class="fa fa-check"></i></span></strong>
										<span style="display:<% if(Integer.parseInt(DCountlist.get(i).getActive())==1){ %><%}else{%>none<%} %>;" id="edit_cat" title="Edit Category Name"><i class="fa fa-edit" id="i1"></i><i class="fa fa-times" id="i2" style="display:none;"></i></span>
										
										
										<p style="display:<% if(Integer.parseInt(DCountlist.get(i).getActive())==1){ %>inline<%}else{%>none<%} %>;"><em title="Category Holds <% if(PcountList.size()>0){ %><%=PcountList.size() %><%}else{%>0<%} %> Packages"><% if(PcountList.size()>0){ %><%=PcountList.size() %><%}else{%>0<%} %></em> <a href="#" onClick="gotoAddPackageDetail('<%=DCountlist.get(i).getCategoryId() %>','<%=DCountlist.get(i).getDom_int() %>','<%=DCountlist.get(i).getCategorydescription() %>');" title="Add a Package">ADD+</a></p>
	
	              <% 
                    
                    if (DCountlist.get(i).getActive().equals("1")) 
                    { 
                   %>

 										<span id="actDact_cat" class="opa-check-wrap" onclick="activeFiveSelected(<%=(i) %>,'<%=DCountlist.get(i).getCategoryId()%>','<% if(DCountlist.get(i).getActiveForDisplay()==1){ %>0<%}else{%>1<%} %>')" title="Add/Remove Category for Display on Screen" >
 										<i class="<% if(DCountlist.get(i).getActiveForDisplay()==1){ %>fa fa-check<%}else{%>fa fa-times<%} %>" style="<% if(DCountlist.get(i).getActiveForDisplay()==1){ %>color:#336600<%}else{%>color:#bf0a2b<%} %>"></i>
 										</span> Advertise In Group

  										<span id="actDact_cat" class="opa-check-wrap" onclick="activeForAdvertisment(<%=(i) %>,'<%=DCountlist.get(i).getCategoryId()%>','<% if(DCountlist.get(i).getActiveForAddvertisment()==1){ %>0<%}else{%>1<%} %>')" title="Add/Remove Category for Addvertisment">
  										<i class="<% if(DCountlist.get(i).getActiveForAddvertisment()==1){ %>fa fa-check<%}else{%>fa fa-times<%} %>" style="<% if(DCountlist.get(i).getActiveForAddvertisment()==1){ %>color:#336600<%}else{%>color:#bf0a2b<%} %>"></i>
										</span> Advertise
                <% } 
                %>
 
 						 	</h2>
									<ul>
									<%
									for(int j=0; j< PcountList.size() ;j++)
									{
									%>
										<li>
											<%
											if(session.getAttribute("adminUser")!=null && session.getAttribute("adminUser").toString().equalsIgnoreCase("true") && approval_type.equalsIgnoreCase("notApproved"))
											{
											%>
													<input type="checkbox" id="check_package" name="check_package" value="<%=PcountList.get(j).getDealid()%>">
											<%
											}
											%>
											<i><%=j+1%>.</i>
											<span id="actDact_package" onClick="funActDactPackage('<%=PcountList.get(j).getDealid()%>',<%=(i) %>,'<%=DCountlist.get(i).getCategoryId()%>','<% if(Integer.parseInt(PcountList.get(j).getActive())==1){ %>0<%}else{%>1<%} %>')"  class="<% if(Integer.parseInt(PcountList.get(j).getActive())==1){ %>on<%}else{%>off<%} %>" title="Activate/Deactivate Category & Packages"><img src="./images/on-off_icon_rev.png" /></span>
											<a href="#" onClick="gotoPackageDetail('<%=DCountlist.get(i).getDom_int() %>','<%=DCountlist.get(i).getCategoryId() %>','<%=PcountList.get(j).getDealid()%>');"><%=PcountList.get(j).getPackagename()%></a>
										</li>
									<%}%>
									</ul>
								</div>
							<%}%>
							</div>
						</div>

					<%
						}
					%>
					</div>

					<div id="international" class="opa-tab-cont">
						<%
							if(!user_department.equalsIgnoreCase("inbound"))
							{
						%>
							<div class="holiday_catego" id="int">
								<h1>International Holidays Packages</h1>
								<div class="opa-flex w-100 h-40">
									<input type="text" 
										placeholder="Create a New International Holiday Category" 
										id="int_cat_name" 
										name="int_cat_name" 
										value="" 
										class="category opa-text-input category-creation-input"
										style="margin:0" /> &nbsp; 
									<input id="intAddCat" class="btn btn-opa-dark" value="Create Category"/>
								</div>
								<div class="category_box">
								<%
										ArrayList<CategoryDTO> IntCountlist = (ArrayList<CategoryDTO>) request.getAttribute("IntcategorydtoList");

										for(int i=0; i< IntCountlist.size() ;i++)
										{
											ArrayList<PackageDTO> pIntcountList = IntCountlist.get(i).getPackageMaster();
										%>
											<div class="category_list opa-card">
											<h2>
												<%
												if(session.getAttribute("adminUser")!=null && session.getAttribute("adminUser").toString().equalsIgnoreCase("true"))
												{
												%>
														<!-- <input type="checkbox" id="check_category" name="check_category" value="<%=IntCountlist.get(i).getCategoryId()%>"> -->
												<%
												}
												%>
												<i><%=IntCountlist.get(i).getCategoryId()%>.</i>
												<span id="actDact_cat" onclick="funActDactCategory(<%=(i) %>,'<%=IntCountlist.get(i).getCategoryId()%>','<% if(Integer.parseInt(IntCountlist.get(i).getActive())==1){ %>0<%}else{%>1<%} %>')"  class="<% if(Integer.parseInt(IntCountlist.get(i).getActive())==1){ %>on<%}else{%>off<%} %>" title="Activate/Deactivate Category & Packages"><img src="./images/on-off_icon_rev.png" /></span>
												<strong id="cStr" class="<% if(Integer.parseInt(IntCountlist.get(i).getActive())==1){ %><%}else{%>grey<%} %>"><%=IntCountlist.get(i).getCategorydescription() %></strong>
												<strong id="cInp" style="display:none;"><input type="text" id="catname_I<%=i %>" name="catname_I<%=i %>" value="<%=IntCountlist.get(i).getCategorydescription() %>" /> <span id="save_cat" title="Save Changes" onclick="funUpdateCategoryName('<%=i%>','<%=IntCountlist.get(i).getCategoryId() %>',$('#catname_I<%=i%>').val())"><i class="fa fa-check"></i></span></strong>
												<span style="display:<% if(Integer.parseInt(IntCountlist.get(i).getActive())==1){ %><%}else{%>none<%} %>;" id="edit_cat" title="Edit Category Name"><i class="fa fa-edit" id="i1"></i><i class="fa fa-times" id="i2" style="display:none;"></i></span>
												<p style="display:<% if(Integer.parseInt(IntCountlist.get(i).getActive())==1){ %>inline<%}else{%>none<%} %>;"><em title="Category Holds <% if(pIntcountList.size()>0){ %><%=pIntcountList.size() %><%}else{%>0<%} %> Packages"><% if(pIntcountList.size()>0){ %><%=pIntcountList.size() %><%}else{%>0<%} %></em> <a href="#" onClick="gotoAddPackageDetail('<%=IntCountlist.get(i).getCategoryId() %>','<%=IntCountlist.get(i).getDom_int() %>','<%=IntCountlist.get(i).getCategorydescription() %>');" title="Add a Package">ADD+</a></p>
									  <% 
                    
                    if (IntCountlist.get(i).getActive().equals("1")) 
                    { 
                   %>			
											<span id="actDact_cat" class="opa-check-wrap" onclick="activeFiveSelected(<%=(i) %>,'<%=IntCountlist.get(i).getCategoryId()%>','<% if(IntCountlist.get(i).getActiveForDisplay()==1){ %>0<%}else{%>1<%} %>')" title="Add/Remove Category for Display on Screen">
											<i class="<% if(IntCountlist.get(i).getActiveForDisplay()==1){ %>fa fa-check<%}else{%>fa fa-times<%} %>" style="<% if(IntCountlist.get(i).getActiveForDisplay()==1){ %>color:#336600<%}else{%>color:#bf0a2b<%} %>"></i>
											</span>Advertise In Group
 	  										<span id="actDact_cat" class="opa-check-wrap" onclick="activeForAdvertisment(<%=(i) %>,'<%=IntCountlist.get(i).getCategoryId()%>','<% if(IntCountlist.get(i).getActiveForAddvertisment()==1){ %>0<%}else{%>1<%} %>')" title="Add/Remove Category for Addvertisment">
 	  										<i class="<% if(IntCountlist.get(i).getActiveForAddvertisment()==1){ %>fa fa-check<%}else{%>fa fa-times<%} %>" style="<% if(IntCountlist.get(i).getActiveForAddvertisment()==1){ %>color:#336600<%}else{%>color:#bf0a2b<%} %>"></i>
											</span>Advertise
 	  										
 	   			<% } 
                %>
												
											</h2>
												<ul>
										<%
										for(int j=0; j< pIntcountList.size() ;j++)
										{
										%>
											<li>
												<%
												if(session.getAttribute("adminUser")!=null && session.getAttribute("adminUser").toString().equalsIgnoreCase("true") && approval_type.equalsIgnoreCase("notApproved"))
												{
												%>
														<input type="checkbox" id="check_package" name="check_package" value="<%=pIntcountList.get(j).getDealid()%>">
												<%
												}
												%>
												<i><%=j+1%>.</i>
												<span id="actDact_package" onClick="funActDactPackage('<%=pIntcountList.get(j).getDealid()%>',<%=(i) %>,'<%=IntCountlist.get(i).getCategoryId()%>','<% if(Integer.parseInt(pIntcountList.get(j).getActive())==1){ %>0<%}else{%>1<%} %>')"  class="<% if(Integer.parseInt(pIntcountList.get(j).getActive())==1){ %>on<%}else{%>off<%} %>" title="Activate/Deactivate Category & Packages"><img src="./images/on-off_icon_rev.png" /></span>
												<a href="#" onClick="gotoPackageDetail('<%=IntCountlist.get(i).getDom_int() %>','<%=IntCountlist.get(i).getCategoryId() %>','<%=pIntcountList.get(j).getDealid()%>');"><%=pIntcountList.get(j).getPackagename()%></a>
											</li>

										<%}%>
										</ul>
									</div>
								<%}%>

								</div>

							</div>
						<%
							}
						%>
					</div>
					
					<div id="request" class="opa-tab-cont">
					<div class="holiday_catego">
					<div class="table-responsive">

	<table  class="table table-bordered hover" style="font-size:12px;" id="request-table">
	
	<thead>
		<tr>
	        <th>Request ID</th>
	        <th>Name</th>
	        <th>Mobile No.</th>
	        <th>Email</th>
	        <th>Adult</th>
	        <th>Child</th>
	        <th>Infant</th>
	        <th>Package Name</th>
	        <th>Price</th>
	        <th>Tour</th>
	        <th>Hotel</th>
	        <th>Nationality</th>
	        <th>Air Travel</th>
	        <th>Departure Date</th>
	        <th>Remarks</th>
	        <th>Sightseeing</th>
	        <th>Status</th>
	    </tr>
	</thead>
	<tbody id="request_list_tbody">
		<%
		ArrayList<HashMap<String, String>> requestList = (request.getAttribute("requestList") != null) ? 
				(ArrayList<HashMap<String, String>>)request.getAttribute("requestList") : 
					new ArrayList<HashMap<String, String>>();
				
				for (int i = 0; i < requestList.size(); i++) {
					String requestId = requestList.get(i).get("request_id");
					String activeFlag = requestList.get(i).get("active");
				%>
				<tr>
					<td><%=requestId%></td>
					<td><%=requestList.get(i).get("name")%></td>
					<td><%=requestList.get(i).get("mobile_no")%></td>
					<td><%=requestList.get(i).get("email")%></td>
					<td><%=requestList.get(i).get("no_of_adult")%></td>
					<td><%=requestList.get(i).get("no_of_child")%></td>
					<td><%=requestList.get(i).get("no_of_infant")%></td>
					<td><%=requestList.get(i).get("package_name")%></td>
					<td><%=requestList.get(i).get("package_price")%></td>
					<td><%=requestList.get(i).get("tour_period")%></td>
					<td><%=requestList.get(i).get("prefered_hotel_category")%></td>
					<td><%=requestList.get(i).get("nationality")%></td>
					<td><%=requestList.get(i).get("opt_for_air_travel")%></td>
					<td><%=requestList.get(i).get("departure_date")%></td>
					
					<td>
						<button type="button" class="btn btn-opa-dark" 
						onclick="openModal1('<%=requestList.get(i).get("any_remarks")%>')" style="font-size:12px;">
							Remarks
						</button>
					</td>
					<td>
						<button type="button" class="btn btn-opa-dark" 
							onclick="openModal2('<%=requestList.get(i).get("any_sightseeing_required")%>')" 
							style="font-size:12px;">
							Sightseeing
						</button>
					</td>
					
					<td>
						<button type="button" class="btn btn-opa-light" style="font-size:12px;" 
						onclick="updateStatus('<%=requestId%>', '0')">
							Solved
						</button>
					</td>
					
				</tr>
				<%
				}
			%>
	       </tbody>
	</table>
	
	<!--  modal 1 for request table -->
	<div class="modal fade" id="modal1" tabindex="-1" role="dialog" 
					aria-labelledby="exampleModalCenterTitle2" aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="exampleModalLongTitle2">Any Remarks</h5>
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body">
					<div id="div_any_remarks"></div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-opa-dark" data-dismiss="modal">Close</button>
				</div>
			</div>
		</div>
	</div>
	<!--  /modal 1 for request table -->
	
	<!--  modal 2 for request table -->
	<div class="modal fade" id="modal2" tabindex="-1" role="dialog" 
					aria-labelledby="exampleModalCenterTitle" aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="exampleModalLongTitle">Any Sightseeing</h5>
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body">
					<div id="div_any_sightseeing_required"></div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-opa-dark" data-dismiss="modal">Close</button>
				</div>
			</div>
		</div>
	</div>
	<!--  /modal 2 for request table -->
	
	<script type="text/javascript">
	$(document).ready(function() {
		$('#request-table').DataTable({
			"lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]],
			"searching": true,
		});
	});
	
	function openModal1(remarks) {
		$('#div_any_remarks').html(remarks);
		$('#modal1').modal('show');
		
	}
	
	function openModal2(remarks) {
		$('#div_any_sightseeing_required').html(remarks);
		$('#modal2').modal('show');
	}
	
	function updateStatus(RequestId, markFlag) {
		
		var action = confirm("Do you want to close request : "+RequestId+" ?");
		
		if (action) {
			submitRequestUpdate(markFlag, RequestId);
		}
		
	}
	
	function submitRequestUpdate(requestMark, RequestId) {
		$.ajax({
			url: 'UpdateRequestStatus',
			type: 'post',
			data: { "req_status":requestMark, "requestId":RequestId },
			dataType: 'json',
			success: function(response) {
				console.log("update response "+JSON.stringify(response));
			},
			error: function(error) {
				console.log("update error "+JSON.stringify(error))
			}
		});
		getRequestList();
	}
	
	function getRequestList() {
		console.log("Running Get Request List");
		$.ajax({
			url: 'GetRequestList',
			type: 'post',
			dataType: 'json',
			success: function(response) {
				console.log(JSON.stringify(response)+" building table");
				var htm = '';
				$.each(response, function(ind, val) {
					htm += '<tr>';
					
					htm += '<td>'+val.request_id+'</td>';
					htm += '<td>'+val.name+'</td>';
					htm += '<td>'+val.mobile_no+'</td>';
					htm += '<td>'+val.email+'</td>';
					htm += '<td>'+val.no_of_adult+'</td>';
					htm += '<td>'+val.no_of_child+'</td>';
					htm += '<td>'+val.no_of_infant+'</td>';
					htm += '<td>'+val.package_name+'</td>';
					htm += '<td>'+val.package_price+'</td>';
					htm += '<td>'+val.tour_period+'</td>';
					htm += '<td>'+val.prefered_hotel_category+'</td>';
					htm += '<td>'+val.nationality+'</td>';
					htm += '<td>'+val.opt_for_air_travel+'</td>';
					htm += '<td>'+val.departure_date+'</td>';
					
					htm += '<td><button type="button" class="btn btn-opa-dark" onclick="openModal1(\''+val.any_remarks+'\')" style="font-size:12px;">Rem...</button></td>';
					
					htm += '<td><button type="button" class="btn btn-opa-dark" onclick="openModal2(\''+val.any_sightseeing_required+'\')" style="font-size:12px;">Any...</button></td>';
					
					htm += '<td><button type="button" class="btn btn-opa-light" style="font-size:12px;" onclick="updateStatus(\''+val.request_id+'\', \'0\')">Solved</button></td>';
					
					htm += '</tr>';
				});
				
				$('#request_list_tbody').html(htm);
				console.log(JSON.stringify(response)+" building table finished");
			},
			error: function(error) {
				console.log("error: "+JSON.stringify(error));
			}
		});
	}
	</script>
	</div>
					</div>
				
				</div>
				</div>

				<div class="col-lg-12">
					<div class="clear"></div>
					<div align="center">
					<%
					if(session.getAttribute("adminUser")!=null && session.getAttribute("adminUser").toString().equalsIgnoreCase("true") && approval_type.equalsIgnoreCase("notApproved") && session.getAttribute("user_role")!=null && session.getAttribute("user_role").toString().equalsIgnoreCase("superadmin"))
					{
					%>
							<input align="middle" id="btn_approve_packages" type="submit" class="btn btn-opa-dark" name="Approve Packages" value="Approve Packages" onclick="javascript:return approvePackages()">
					<%
					}
					%>
					</div>
				</div>
				
				</div>
			</form>
			</div>
		</div>
		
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
			document.getElementById('pageContent').classList.add("mt-150");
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
				//document.body.scrollTop = 0;
				//document.documentElement.scrollTop = 0;
				var body = $("html, body");
				body.stop().animate({scrollTop:0}, 500, 'swing', function() {
					console.log("Animation has finished");
				});
			}
		
			function openCat(evt, cat) {
				var i, tabcontent, tab_btn;

				tabcontent = document.getElementsByClassName("opa-tab-cont");
				for (i = 0; i < tabcontent.length; i++) {
					tabcontent[i].style.display = "none";
				}
				tab_btn = document.getElementsByClassName("opa-tab-btn");
				for (i = 0; i < tab_btn.length; i++) {
					tab_btn[i].className = tab_btn[i].className.replace(" active", "");
				}
				document.getElementById(cat).style.display = "block";
				evt.currentTarget.className += " active";

				if (cat == "domestic") {
					document.getElementById('international').style.display = "none";
					document.getElementById('request').style.display = "none";
					document.getElementById('btn_approve_packages').style.display = "block";
				}
				
				if (cat == "international") {
					document.getElementById('domestic').style.display = "none";
					document.getElementById('request').style.display = "none";
					document.getElementById('btn_approve_packages').style.display = "block";
				}
				
				if (cat == "request") {
					document.getElementById('btn_approve_packages').style.display = "none";
					document.getElementById('international').style.display = "none";
					document.getElementById('domestic').style.display = "none";
				}

			}
			(function() {
				document.getElementById('domestic').style.display = "block";
			})();
			
		</script>
	</body>
</html>
<%
}catch(Exception e){
	e.printStackTrace();
}
%>
