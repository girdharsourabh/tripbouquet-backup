			var divclose = "";
			var divcloslist = "";
			var Selectedlist = "";
			var check = "";	
			var formindex = "0";		

			var userid ="0";

			
			function submitRequest()
			{
				var email = document.frmsubsc.emailadd.value;
				var error = "false";
				var mobile = document.frmsubsc.mobile.value;
                if ((email.indexOf('@') == -1 || email.indexOf('.') == -1) && email!= "")
                {
					alert("Invalid E-mail address.Please enter again" );
					document.frmsubsc.emailadd.focus();
					error = "true";
                }
                if(email=="" && mobile=="")
                {
					alert( "E-mail or Mobile cannot be blank" );
					document.frmsubsc.emailadd.focus();
					error = "true";
                }
                
                if (mobile!="")
                {
                	if(!(parseInt(mobile)))
					{
						alert("Mobile number should be numberic" );						
						document.frmsubsc.mobile.focus();
						error = "true";
					}
				}
				if (error == "false")
				{
					alert("Thank you for subscribing. We will update you with special offers and promotions");
					window.document.frmsubsc.action="submitSubscribtion.do";
					window.document.frmsubsc.submit();
				}
				
			}
			
			function getPhoneTerms()
			{
				MyWindow=window.open('general/phoneterms.jsp','MyWindow','toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=yes,width=550,height=500'); 
				return false;
			}
			function submitRequest()
			{
				var email = document.frmsubsc.emailadd.value;
				var error = "false";
				var mobile = document.frmsubsc.mobile.value;
                if ((email.indexOf('@') == -1 || email.indexOf('.') == -1) && email!= "")
                {
					alert("Invalid E-mail address.Please enter again" );
					document.frmsubsc.emailadd.focus();
					error = "true";
                }
                if(email=="" && mobile=="")
                {
					alert( "E-mail or Mobile cannot be blank" );
					document.frmsubsc.emailadd.focus();
					error = "true";
                }
                if (mobile!="")
                {
                	if(!(parseInt(mobile)))
					{
						alert("Mobile number should be numberic" );						
						document.frmsubsc.mobile.focus();
						error = "true";
					}
				}
				if (error == "false")
				{
					alert("Thank you for subscribing. We will update you with special offers and promotions");
					window.document.frmsubsc.action="submitSubscribtion.do";
					window.document.frmsubsc.submit();
				}
			}
			
			
			function msieversion()
		   	{
		      	var ua = window.navigator.userAgent
		      	var msie = ua.indexOf ( "MSIE " )
		      	
		      	//alert(msie);
		      	if ( msie > 0 )      // If Internet Explorer, return version number
		         	return parseInt (ua.substring (msie+5, ua.indexOf (".", msie )))
		      	else                 // If another browser, return 0
		         	return 0
		   	}
		   	
		   	
			function onBodyLoad(args)
			{
				
					if (args == "flight")
					{
						new actb('from_location',"");
						new actb('to_location',"");
			  		}
			  		else if (args == "bus")
			  		{
			  			new actb('sourcecitycode','','');
			  			new actb('desticitycode','','');
			  		}
			  		else if (args == "hotel")
			  		{
			  			new actb('cityName',"");
			  		}
		  			if(args == "flight")
					{
						changeMenuOption('flight');
						var cookiesdom = getCookieDomestic("DomesticCookies");
						if(!cookiesdom =="")
						{
						//feedMyRecentCookies("flight");
							airFareCalender("Home");
							//document.getElementById("banner_under_search_image").innerHTML = "<img src='images/temp_2.gif' width='496' height='208' />";
							/*document.getElementById("homeleft1").style.visibility="hidden";
							document.getElementById("homeleft1").style.display="none";
							document.getElementById("homeleft2").style.visibility="hidden";
							document.getElementById("homeleft2").style.display="none";
							document.getElementById("homeleft3").style.visibility="hidden";
							document.getElementById("homeleft3").style.display="none";
							
							document.getElementById("homeright1").style.visibility="hidden";
							document.getElementById("homeright1").style.display="none";
							document.getElementById("homeright2").style.visibility="hidden";
							document.getElementById("homeright2").style.display="none";
							document.getElementById("homeright3").style.visibility="hidden";
							document.getElementById("homeright3").style.display="none";
							document.getElementById("homerighttable").style.height="220px";*/
						}
						else
						{
							
							/*
							document.getElementById("homeleft1").style.visibility="";
							document.getElementById("homeleft1").style.display="";
							document.getElementById("homeleft2").style.visibility="";
							document.getElementById("homeleft2").style.display="";
							document.getElementById("homeleft3").style.visibility="";
							document.getElementById("homeleft2").style.display="";
							
							document.getElementById("homeright1").style.visibility="";
							document.getElementById("homeright1").style.display="";
							document.getElementById("homeright2").style.visibility="";
							document.getElementById("homeright2").style.display="";
							document.getElementById("homeright3").style.visibility="";
							document.getElementById("homeright2").style.display="";
							*/
							
							
							var airFareCal = document.getElementById("div1Img");
						 	airFareCal.innerHTML ="<table id='airfare_calendar' width='100%' bgcolor='#f29e32' border='0' cellspacing='1' cellpadding='0'><tr bgcolor='#ffffff' align='left'><td></td></tr></table>";
							//document.getElementById("banner_under_search_image").innerHTML = "<img src='images/temp_2.gif' width='496' height='408' />";

						}
					}
					else if (args == "hotel")
						changeMenuOption('hotel');
					else if (args == "imagica")
					{
						//changeMenuOption('imagica');
					}
					else if (args == "bus")
					{
						
						changeMenuOption('bus');
					}
					else
						changeMenuOption('car');
						
					if (args != "imagica")
						feedMyForm();	
			}
function onBodyLoads(args)
			{
				
					new actb('from_location',"");
					new actb('cityName',"");
					new actb('to_location',"");
					if(args == "flight")
					{
						changeMenuOption('flight');
						var cookiesdom = getCookieDomestic("DomesticCookies");
						
					}
					else if (args == "hotel")
						changeMenuOption('hotel');
					else if (args == "car")
						changeMenuOption('car');
					else
						changeMenuOption('bus');
					if (args != "imagica")
						feedMyForm();	
						
			}
			function feedMyRecentCookies(args){
			
			 
				if(args == "car")
				{
					var cookiescar = getCookieDomestic("CarCookies");
				
					if(!cookiescar =="")
					{
						var list1 = cookiescar.split(",");
						var list2 = list1[0].split("&");
						
						//FOR CHAKING DATE ,SHOULD NOT LESS THEN TODAY
						var data = mydatesecond(list2[3]);
						var diffANDdate = data.split("VAR");
						
						
					    document.flightsPage.partnerid.value           = list2[0];
						document.flightsPage.citycar.value             = list2[1];
						document.flightsPage.ttimecar.value            = list2[2];
						
						if(diffANDdate[0]>0)
						{
						    document.flightsPage.valdatecar.value      = list2[3];
						    document.flightsPage.valdatetocar.value        = list2[4];
						}
						else
						{
							document.flightsPage.valdatecar.value      = diffANDdate[1];
							document.flightsPage.valdatetocar.value        = document.getElementById("returndate").value;
						}
						
						//document.flightsPage.valdatecar.value          = list2[3];
						
						//document.flightsPage.valdatetocar.value        = list2[4];
					}
				}
				if(args == "flight")
				{
				
					var flightoption  = document.getElementById("flightoptions").value;
				
					if(flightoption != "Domestic")
					{	
						var cookiesint = getCookieDomestic("internationalCookies");
		  			    if(!cookiesint =="")
						{   
						    var list1 = cookiesint.split(",");
							var list2 = list1[0].split("&");
						    //FOR CHAKING DATE ,SHOULD NOT LESS THEN TODAY
							var data = mydatesecond(list2[3]);
							var diffANDdate = data.split("VAR");
							
							
						    document.flightsPage.partnerid.value           = list2[0];
							document.flightsPage.from_location.value       = list2[1].replace("^^",",");
							document.flightsPage.to_location.value         = list2[2].replace("^^",",");
							//document.flightsPage.depart_date.value         = list2[3];
							//document.flightsPage.return_date.value         = list2[4];
							
							
							if(diffANDdate[0]>0)
							{
								document.flightsPage.depart_date.value         = list2[3];
								document.flightsPage.return_date.value         = list2[4];
							
							}
							else
							{
								document.flightsPage.depart_date.value         = diffANDdate[1];
								document.flightsPage.return_date.value         = document.getElementById("returndate").value;
							}	
							//document.flightsPage.return_date.value         = list2[4];
							
							document.flightsPage.no_adult.value            = list2[5];
							document.flightsPage.no_child.value            = list2[6];
							document.flightsPage.no_infant.value           = list2[7];
							document.flightsPage.cabin_type.value          = list2[8];
							//document.flightsPage.prefAirlineSelected.value = list2[9]; 
							//alert(list2[13]);
							if(list2[13]=="one_way" )
							{
								document.flightsPage.one_way.value = "true";
								document.getElementById("one_way").value = "true";
								document.getElementById("one_way").checked = true;
								document.flightsPage.oneway[1].checked = true;
								hideReturn();
							}
							if(list2[13]=="two_way" )
							{
								document.flightsPage.one_way.value = "true";
								document.getElementById("two_way").value = "true";
								document.flightsPage.oneway[0].checked = true;
							}
							
				
							//document.flightsPage.oneway.value              = list2[10];
					
					    }	
					}
					else
					{
						var cookiesdom = getCookieDomestic("DomesticCookies");
						if(!cookiesdom =="")
						{
							var list1 = cookiesdom.split(",");
							var list2 = list1[0].split("&");
							
							 //FOR CHAKING DATE ,SHOULD NOT LESS THEN TODAY
							var data = mydatesecond(list2[3]);
							var diffANDdate = data.split("VAR");
							
						    document.flightsPage.partnerid.value           = list2[0];
							document.flightsPage.from_location.value       = list2[1];
							document.flightsPage.to_location.value         = list2[2];
							//document.flightsPage.depart_date.value         = list2[3];
							//document.flightsPage.return_date.value         = list2[4];
							
							if(diffANDdate[0]>0)
							{
								document.flightsPage.depart_date.value         = list2[3];
								document.flightsPage.return_date.value         = list2[4];
							
							}
							else
							{
								document.flightsPage.depart_date.value         = diffANDdate[1];
								document.flightsPage.return_date.value         = document.getElementById("returndate").value;
							}	
							
							document.flightsPage.no_adult.value            = list2[5];
							document.flightsPage.no_child.value            = list2[6];
							document.flightsPage.no_infant.value           = list2[7];
							document.flightsPage.cabin_type.value          = list2[8];
							//document.flightsPage.prefAirlineSelected.value = list2[9]; 
							    //alert(list2[13]);
							if(list2[13]=="one_way" )
							{
								document.flightsPage.one_way.value = "true";
								document.getElementById("one_way").value = "true";
								document.getElementById("one_way").checked = true;
								document.flightsPage.oneway[1].checked = true;
								hideReturn();
							}
							if(list2[13]=="two_way" || list2[10]=="ROUND")
							{
								document.flightsPage.one_way.value = "true";
								document.getElementById("two_way").value = "true";
								document.flightsPage.oneway[0].checked = true;
							}
							
							if(list2[13]=="specialFare")
							{
								document.getElementById("round_trip").value = "true";
								document.flightsPage.one_way.value = "true";
								document.flightsPage.oneway[2].checked = true;
							}
										
							var departurecity = document.getElementById("from_location").value ; 
			 	 			var i1 = departurecity.indexOf("(")+1;
			 	 			var i2 = departurecity.indexOf(")");
			 	 			dep_city  = departurecity.substring(i1,i2).trim();
			 	 
			 	 
			 	 
			 	 			var arrivalcity = document.getElementById("to_location").value ;
			 				 var i1 = arrivalcity.indexOf("(")+1;
			 	 			var i2 = arrivalcity.indexOf(")");
			 	 			arr_city  = arrivalcity.substring(i1,i2).trim();
			 	 
			 	 
			 	 			document.getElementById("airFareFrom").value = dep_city;
							document.getElementById("airFareTo").value = arr_city;
						
							var daprtDate = document.getElementById("depart_date").value;
						
						if(daprtDate!="")
						{
						
					 		var departMonth = daprtDate.split("-");
							if(departMonth[1]=="Jan")
								mon = 0 ;
							if(departMonth[1]=="Feb")
								mon = 1 ;
							if(departMonth[1]=="Mar")
								mon = 2 ;
							if(departMonth[1]=="Apr")
								mon = 3 ;
							if(departMonth[1]=="May")
								mon = 4 ;
							if(departMonth[1]=="Jun")
								mon = 5 ;
							if(departMonth[1]=="Jul")
								mon = 6 ;
							if(departMonth[1]=="Aug")
								mon = 7 ;
							if(departMonth[1]=="Sep")
								mon = 8 ;
							if(departMonth[1]=="Oct")
								mon = 9 ;
							if(departMonth[1]=="Nov")
								mon = 10 ;
							if(departMonth[1]=="Dec")
								mon = 11 ;
								
							document.getElementById("airFareMonth").value = mon;
						}
							//document.flightsPage.oneway.value              = list2[10];
						}	
					} 
				}
				else if (args == "hotel")
				{
				
				var cookieshotel = getCookieDomestic("HotelCookies");
				if(!cookieshotel==""){
				
					var list1 = cookieshotel.split(",");
					var list2 = list1[0].split("&");
						//FOR CHAKING DATE ,SHOULD NOT LESS THEN TODAY
						var data = mydatesecond(list2[2]);
						var diffANDdate = data.split("VAR");

						document.flightsPage.partnerid.value              = list2[0];
						document.flightsPage.cityName.value               = list2[1];
						
						if(diffANDdate[0]>0)
						{
							document.flightsPage.check_Inhotel.value      = list2[2];
							document.flightsPage.check_Outhotel.value     = list2[3];
						}
						else
						{
							document.flightsPage.check_Inhotel.value      = diffANDdate[1];
							document.flightsPage.check_Outhotel.value     = document.getElementById("returndate").value;
						}
						
						
						//document.flightsPage.check_Inhotel.value          = list2[2];
						//document.flightsPage.check_Outhotel.value         = list2[3];
						
						document.flightsPage.strcity.value                = list2[1];
						document.flightsPage.depart1.value                = list2[2];
						document.flightsPage.return1.value                = list2[3];
						
						document.getElementById("strcity").value          = list2[1];
						document.getElementById("depart1").value          = list2[2];
						document.getElementById("return1").value          = list2[3];
						document.flightsPage.hotelPreference.value        = "0";
						document.getElementById("hotelPreference").value  = "0";
						document.flightsPage.login_type.value             = "1";
						document.getElementById("login_type").value       = "1";
						
						document.flightsPage.no_ofrooms.value            = list2[4];
						
					   /*
					    document.getElementById("hrow1").className = "dispBlock";
						document.getElementById("hrow2").className = "dispBlock";
						document.getElementById("hrow3").className = "dispBlock";
						document.getElementById("hrow4").className = "dispBlock";*/
					   
						if(list2[4] ==1)
						{
							document.flightsPage.str_AdultsRoom1.value         = list2[5];
							document.flightsPage.str_ChildrenRoom1.value       = list2[6];
							document.flightsPage.str_AgeChild1Room1.value      = list2[7];
							document.flightsPage.str_AgeChild2Room1.value      = list2[8];
							
							
							document.flightsPage.str_AdultsRoom2.value         = "1";
							document.flightsPage.str_ChildrenRoom2.value       = "0";
							document.flightsPage.str_AgeChild1Room2.value      = "-1";
							document.flightsPage.str_AgeChild2Room2.value      = "-1";
							
							document.flightsPage.str_AdultsRoom3.value         = "1";
							document.flightsPage.str_ChildrenRoom3.value       = "0";
							document.flightsPage.str_AgeChild1Room3.value      = "-1";
							document.flightsPage.str_AgeChild2Room3.value      = "-1";
							
							document.flightsPage.str_AdultsRoom4.value         = "1";
							document.flightsPage.str_ChildrenRoom4.value       = "0";
							document.flightsPage.str_AgeChild1Room4.value      = "-1";
							document.flightsPage.str_AgeChild2Room4.value      = "-1";
						}
						else if(list2[4] ==2)
						{

							document.flightsPage.str_AdultsRoom1.value         = list2[5];
							document.flightsPage.str_ChildrenRoom1.value       = list2[6];
							document.flightsPage.str_AgeChild1Room1.value      = list2[7];
							document.flightsPage.str_AgeChild2Room1.value      = list2[8];
							
							document.flightsPage.str_AdultsRoom2.value         = list2[9];
							document.flightsPage.str_ChildrenRoom2.value       = list2[10];
							document.flightsPage.str_AgeChild1Room2.value      = list2[11];
							document.flightsPage.str_AgeChild2Room2.value      = list2[12];
							
							document.flightsPage.str_AdultsRoom3.value         = "1";
							document.flightsPage.str_ChildrenRoom3.value       = "0";
							document.flightsPage.str_AgeChild1Room3.value      = "-1";
							document.flightsPage.str_AgeChild2Room3.value      = "-1";
							
							document.flightsPage.str_AdultsRoom4.value         = "1";
							document.flightsPage.str_ChildrenRoom4.value       = "0";
							document.flightsPage.str_AgeChild1Room4.value      = "-1";
							document.flightsPage.str_AgeChild2Room4.value      = "-1";
						}
						else if(list2[4] ==3)
						{
						
							document.flightsPage.str_AdultsRoom1.value         = list2[5];
							document.flightsPage.str_ChildrenRoom1.value       = list2[6];
							document.flightsPage.str_AgeChild1Room1.value      = list2[7];
							document.flightsPage.str_AgeChild2Room1.value      = list2[8];
							
							document.flightsPage.str_AdultsRoom2.value         = list2[9];
							document.flightsPage.str_ChildrenRoom2.value       = list2[10];
							document.flightsPage.str_AgeChild1Room2.value      = list2[11];
							document.flightsPage.str_AgeChild2Room2.value      = list2[12];
							
							document.flightsPage.str_AdultsRoom3.value         = list2[13];
							document.flightsPage.str_ChildrenRoom3.value       = list2[14];
							document.flightsPage.str_AgeChild1Room3.value      = list2[15];
							document.flightsPage.str_AgeChild2Room3.value      = list2[16];
							
							document.flightsPage.str_AdultsRoom4.value         = "1";
							document.flightsPage.str_ChildrenRoom4.value       = "0";
							document.flightsPage.str_AgeChild1Room4.value      = "-1";
							document.flightsPage.str_AgeChild2Room4.value      = "-1";
						}
						else if(list2[4] ==4)
						{
						 
							document.flightsPage.str_AdultsRoom1.value         = list2[5];
							document.flightsPage.str_ChildrenRoom1.value       = list2[6];
							document.flightsPage.str_AgeChild1Room1.value      = list2[7];
							document.flightsPage.str_AgeChild2Room1.value      = list2[8];
							
							document.flightsPage.str_AdultsRoom2.value         = list2[9];
							document.flightsPage.str_ChildrenRoom2.value       = list2[10];
							document.flightsPage.str_AgeChild1Room2.value      = list2[11];
							document.flightsPage.str_AgeChild2Room2.value      = list2[12];
							
							document.flightsPage.str_AdultsRoom3.value         = list2[13];
							document.flightsPage.str_ChildrenRoom3.value       = list2[14];
							document.flightsPage.str_AgeChild1Room3.value      = list2[15];
							document.flightsPage.str_AgeChild2Room3.value      = list2[16];
							
							document.flightsPage.str_AdultsRoom4.value         = list2[17];
							document.flightsPage.str_ChildrenRoom4.value       = list2[18];
							document.flightsPage.str_AgeChild1Room4.value      = list2[19];
							document.flightsPage.str_AgeChild2Room4.value      = list2[20];
						}
						  changeRows();
					}
				}	
			}
			
			
			function submitSearch(date,origin,destination) {
		
				 arrreturn=date.split("-");
				 mm1=arrreturn[1];
				 dd1= arrreturn[2];
				 yy1=arrreturn[0];
		
				if (mm1 == "1" || mm1 == "01")
				{
					mm1 = "Jan";
				}		
				else if (mm1 == "2" || mm1== "02")
				{
					mm1 = "Feb";
				}
				else if (mm1 == "3" || mm1 == "03")
				{
					mm1 = "Mar";
				}
				else if (mm1 == "4" || mm1 == "04")
				{
					mm1 = "Apr";
				}
				else if (mm1 == "5" || mm1 == "05")
				{
					mm1 = "May";
				}
				else if (mm1 == "6" || mm1 == "06")
				{
					mm1 = "Jun";
				}
				else if (mm1 == "7" || mm1 == "07")
				{
					mm1 = "Jul";
				}
				else if (mm1 == "8" || mm1 == "08")
				{
					mm1 = "Aug";
				}
				else if (mm1 == "9" || mm1 =="09")
				{
					mm1 = "Sep";
				}
				else if (mm1 == "10")
				{
					mm1 = "Oct";
				}
				else if (mm1 == "11")
				{
					mm1 = "Nov";
				}
				else if (mm1 == "12")
				{
					mm1 = "Dec";
				}
				
				date = dd1 + "-" + mm1+"-"+yy1;
				
				var travelmode="oneway";
				var partnerid = "1001";
				var fromcity = origin;
				var tocity = destination;
				var fromdate = date;
				var todate = date;
				
				var e_ticket="false";						
		         var no_adult = "1" ;
		         var no_child = "0";
		         var no_infant ="0";
		         var cabin_type ="E";                       
		         var residenceIndia = "true";
				//MyWindow=window.open('http://www.travlogy.com/b2c/search-Progress.html?partnerid=1001&from_location='+origin+'&to_location='+destination+'&depart_date='+date+'&return_date='+date+'&one_way=true&e_ticket=false&no_adult=1&no_child=0&no_infant=0&cabin_type=E&residenceIndia=true&searchComeFrom=ClickFare','_parent','toolbar=yes,location=yes,directories=yes,status=yes,menubar=yes,scrollbars=yes,resizable=yes,width=1024,height=1024');
				MyWindow=window.open('http://www.travlogy.com/b2c/search-Progress.html?partnerid=1001&from_location='+origin+'&to_location='+destination+'&depart_date='+date+'&return_date='+date+'&one_way=true&prefAirlineSelected=&onewayFlag=true&partnerid=1001&e_ticket=false&no_adult=1&no_child=0&no_infant=0&cabin_type=E&residenceIndia=true&searchComeFrom=ClickFare&searchType=domestic','_parent','toolbar=yes,location=yes,directories=yes,status=yes,menubar=yes,scrollbars=yes,resizable=yes,width=1024,height=1024');

				//MyWindow=window.open('http://www.travlogy.com/air/searchprogress.do?partnerid=1001&fromlocation='+origin+'&tolocation='+destination+'&fromdate='+date+'&todate='+date+'&travelmode=oneway&e_ticket=false&no_adult=1&no_child=0&no_infant=0&cabin_type=E&residenceIndia=true&searchComeFrom=ClickFare','_parent','toolbar=yes,location=yes,directories=yes,status=yes,menubar=yes,scrollbars=yes,resizable=yes,width=1024,height=1024');
		
		}
			
			
		function submitBus()
		{
			if(document.getElementById('sourcecitycode').value==-1 || document.getElementById('sourcecitycode').value=="")
			{
				alert("please select valid Source City ");
				return false;
			}
			if(document.getElementById('desticitycode').value==-1 || document.getElementById('desticitycode').value=="" )
			{
				alert("please select valid Dest City ");
				return false;
			}
	
			var current_date = document.getElementById('servdat').value;
			var x = current_date.split("-");
			var m_no = x[1];
			if(m_no.startsWith("0")){
				m_no=m_no.replace("0","");
			}
			
			var dep_date = document.getElementById('bus_depart_date').value;
			var y = dep_date.split("-");
			var m2 ;
			var one_day=1000*60*60*24; 
		
			if(y[1] == "Jan" )
				m2  = 1;
			else if(y[1] == "Feb")
				m2  = 2;
			else if(y[1] == "Mar")
				m2  = 3;
			else if(y[1] == "Apr")
				m2  = 4;
			else if(y[1] == "May")
				m2  = 5;
			else if(y[1] == "Jun")
				m2  = 6;
			else if(y[1] == "Jul")
				m2  = 7;
			else if(y[1] == "Aug")
				m2  = 8;
			else if(y[1] == "Sep")
				m2  = 9;
			else if(y[1] == "Oct")
				m2  = 10;									
			else if(y[1] == "Nov")
				m2  = 11;	
			else if(y[1] == "Dec")
				m2  = 12;
			
			var date1=new Date(x[0],(m_no-1),x[2]);
			var finaldate=new Date(date1.getTime() + 2*24*60*60*1000);
		        var date2=new Date(y[2],(m2-1),y[0])
		        var Diff=Math.ceil(finaldate.getTime()-date2.getTime()); 
		
			alert("dep_date " +dep_date);
		
			document.flightsPage.bus_depart_date.value = dep_date;
				alert("dep_date " +flightsPage.bus_depart_date.value);
		
			
			document.flightsPage.progresstype.value="bussearchprogress";
			window.document.flightsPage.action="/b2c/progress.do";
			document.flightsPage.submit();
		}
			
			function submit_search(partnerid)
			{
			
				var flightoption  = document.getElementById("flightoptions").value;
				document.flightsPage.partnerid.value = partnerid;
				if(flightoption == "Domestic")
				{	
			
			
					if ( validate()!=false)
					{
						var roundflag = document.getElementById("round_trip").checked;
						
						var OneWayRoundType="";
						
						if(!roundflag)
						{
							if(document.getElementById("two_way").checked)
							{
								document.flightsPage.one_way.value = "false";
								document.getElementById("one_way").value = "false";
								OneWayRoundType = "two_way";
							}
							else if(document.getElementById("round_trip").checked)
							{
								document.flightsPage.one_way.value = "false";
								document.getElementById("one_way").value = "false";
								OneWayRoundType = "specialFare";
								document.flightsPage.roundtripfare.value="specialFare";
							}
							else
							{
								document.getElementById("one_way").value = "true";
								document.flightsPage.one_way.value = "true";
								OneWayRoundType = "one_way";
								
							}
								
							var typeOfSearch  ="flightDom"
							//alert(partnerid);
							
							//var partnerid        = document.flightsPage.partnerid.value;
						    var departure        = document.flightsPage.from_location.value;;
							var arrival          = document.flightsPage.to_location.value;
							var departureDate    = document.flightsPage.depart_date.value;
						    var arrivalDate      = document.flightsPage.return_date.value;
							var adults           = document.flightsPage.no_adult.value;
							var childs           = document.flightsPage.no_child.value;
							var infants          = document.flightsPage.no_infant.value;
							var bookingClass     = document.flightsPage.cabin_type.value;
							var jrnyType = document.flightsPage.one_way.value;
							var prefferedAirline = document.flightsPage.prefAirlineSelected.value;
							var searchType       = "domestic"; 
							//alert(document.flightsPage.partnerid.value);
							
							var src  = departure;
							var dest = arrival;
							
							var flightS,flightD,flightInfo;
							
							var fareType = "R"; 
							
							//Setting Cookies Only One Time
						    var MyTDvar = partnerid+"&"+departure+"&"+arrival+"&"+departureDate+"&"+arrivalDate+"&"+adults +"&"+childs +"&"+infants +"&"+bookingClass +"&"+fareType+"&"+prefferedAirline+"&"+searchType+"&"+jrnyType+"&"+OneWayRoundType;
	                        setCookieDomestic("DomesticCookies",MyTDvar);
							
							
							
							 var i1 =arrival.indexOf("(")+1;
						 	 var i2 = arrival.indexOf(")");
						 	 arrival  = arrival.substring(i1,i2).trim();
						 	 flightD=arrival;
						 	 var i1 = departure.indexOf("(")+1;
						 	 var i2 = departure.indexOf(")");
						 	 departure  = departure.substring(i1,i2).trim();
						 	 flightS=departure;
						 	 document.flightsPage.to_location.value = arrival;				
						     document.flightsPage.from_location.value = departure;
							
							var type  ="domestic";
						    var TDvar =partnerid+"&"+departure+"&"+arrival+"&"+departureDate+"&"+arrivalDate+"&"+adults +"&"+childs +"&"+infants +"&"+bookingClass +"&"+fareType+"&"+prefferedAirline+"&"+searchType+"&"+jrnyType;
						    var htmlfordom = flightS+","+flightD+","+departureDate+","+src+","+dest;
						   	//alert(htmlfordom);
						   	HandleCookies(type,TDvar,htmlfordom);
							
							document.flightsPage.searchType.value = "domestic";
							window.document.flightsPage.action="/b2c/search-Progress.html";
							
							window.document.flightsPage.submit();
						}
						else
						{
							var f=document.flightsPage;
							if (document.getElementById("one_way").checked)
									window.document.flightsPage.one_way_intl.value ="ONE";
								else
	                                window.document.flightsPage.one_way_intl.value ="ROUND";
	
	                            window.document.flightsPage.fromcity.value = f.from_location.value;
	                            window.document.flightsPage.tocity.value = f.to_location.value;
	
	                            window.document.flightsPage.depart_date_intl.value = f.depart_date.value;
	                            window.document.flightsPage.return_date_intl.value = f.return_date.value;
	
	                            window.document.flightsPage.no_adult_intl.value = f.no_adult.value;
	                            window.document.flightsPage.no_child_intl.value = f.no_child.value;
	                            window.document.flightsPage.no_infant_intl.value = f.no_infant.value;
	                            window.document.flightsPage.cabin_type_intl.value = f.cabin_type.value;
	                            window.document.flightsPage.airline_intl.value = document.flightsPage.prefAirlineSelected.value;
	
	                            window.document.flightsPage.e_ticket_intl.value="true";
	                            window.document.flightsPage.login_type.value="1";
	                            window.document.flightsPage.roundtripfare.value="specialFare";
	                            
	                            var OneWayRoundType = "specialFare";
	                            
	                            var typeOfSearch  ="flightInt"
								var partnerid        = document.flightsPage.partnerid.value;
							    var departure        = document.flightsPage.from_location.value;;
								var arrival          = document.flightsPage.to_location.value;
								var departureDate    = document.flightsPage.depart_date.value;
							    var arrivalDate      = document.flightsPage.return_date.value;
								var adults           = document.flightsPage.no_adult.value;
								var childs           = document.flightsPage.no_child.value;
								var infants          = document.flightsPage.no_infant.value;
								var bookingClass     = document.flightsPage.cabin_type.value;
								var jrnyType = document.flightsPage.one_way.value;
								var prefferedAirline = document.flightsPage.airline_intl.value;
								var searchType       = "international"; 
								var roundtripfare = document.flightsPage.roundtripfare.value;
								
								
								var src  = departure;
						    	var dest = arrival;
								
								var flightS,flightD,flightInfo;
								
								var fareType = "R"; 
								
								//Setting Cookies Only One Time
							    var MyTDvar = partnerid+"&"+departure+"&"+arrival+"&"+departureDate+"&"+arrivalDate+"&"+adults +"&"+childs +"&"+infants +"&"+bookingClass +"&"+fareType+"&"+prefferedAirline+"&"+searchType+"&"+jrnyType+"&"+OneWayRoundType;
		                        setCookieDomestic("DomesticCookies",MyTDvar);
								
								var i1 =arrival.indexOf("(")+1;
							 	var i2 = arrival.indexOf(")");
							 	arrival  = arrival.substring(i1,i2).trim();
							 	flightD=arrival;
							 	 
							 	var i1 = departure.indexOf("(")+1;
							 	var i2 = departure.indexOf(")");
							 	departure  = departure.substring(i1,i2).trim();
							 	flightS=departure;
							 	 
							 	document.flightsPage.to_location.value = arrival;				
	 					        document.flightsPage.from_location.value = departure;
						     	
						     	document.flightsPage.searchType.value = "specialFare";
						     	
						     	
							    var type  ="international";
							    var TDvar =partnerid+"&"+departure+"&"+arrival+"&"+departureDate+"&"+arrivalDate+"&"+adults +"&"+childs +"&"+infants +"&"+bookingClass +"&"+fareType+"&"+prefferedAirline+"&"+searchType+"&"+jrnyType+"&"+roundtripfare;
							    var htmlfordom = flightS+","+flightD+","+departureDate+","+src+","+dest;
							   	HandleCookies(type,TDvar,htmlfordom);
	                          				window.document.flightsPage.action=  "/b2c/IntlFlightSearchProgress.html";
	                          	                         window.document.flightsPage.submit();
						
						}
					}
				}
				else if(flightoption == "International")
				{
					if ( validate_intl()!=false)
					{
						var OneWayRoundType = "one_way";
						var f=document.flightsPage;
						
						if (f.oneway[1].checked)
							window.document.flightsPage.one_way_intl.value ="ONE";
						else
						{
                               window.document.flightsPage.one_way_intl.value ="ROUND";
                               OneWayRoundType = "two_way";
						}
						
                        window.document.flightsPage.fromcity.value = f.from_location.value;
                        window.document.flightsPage.tocity.value = f.to_location.value;

                        window.document.flightsPage.depart_date_intl.value = f.depart_date.value;
                        window.document.flightsPage.return_date_intl.value = f.return_date.value;

                        window.document.flightsPage.no_adult_intl.value = f.no_adult.value;
                        window.document.flightsPage.no_child_intl.value = f.no_child.value;
                        window.document.flightsPage.no_infant_intl.value = f.no_infant.value;
                        window.document.flightsPage.cabin_type_intl.value = f.cabin_type.value;
                        window.document.flightsPage.airline_intl.value = document.flightsPage.prefAirlineSelected.value;
	
						window.document.flightsPage.roundtripfare.value="";
                        window.document.flightsPage.e_ticket_intl.value="true";
                        window.document.flightsPage.login_type.value="1";
                        
                        var typeOfSearch  ="flightInt"
						var partnerid        = document.flightsPage.partnerid.value;
					    var departure        = document.flightsPage.from_location.value;;
						var arrival          = document.flightsPage.to_location.value;
						var departureDate    = document.flightsPage.depart_date.value;
					    var arrivalDate      = document.flightsPage.return_date.value;
						var adults           = document.flightsPage.no_adult.value;
						var childs           = document.flightsPage.no_child.value;
						var infants          = document.flightsPage.no_infant.value;
						var bookingClass     = document.flightsPage.cabin_type.value;
						var jrnyType = document.flightsPage.one_way.value;
						var prefferedAirline = document.flightsPage.airline_intl.value;
						var searchType       = "international"; 
						var roundtripfare = document.flightsPage.roundtripfare.value;
						var src  = departure;
						var dest = arrival;
						
						document.flightsPage.searchType.value = "international";
						
						var flightS,flightD,flightInfo;
						
						var i1 = departure.indexOf("(")+1;
					 	var i2 = departure.indexOf(")");
					 	flightS  = departure.substring(i1,i2).trim();
						var i1 = arrival.indexOf("(")+1;
					 	var i2 = arrival.indexOf(")");
					 	flightD  = arrival.substring(i1,i2).trim();
						var fareType = "R"; 
						
						//alert("While Submiting Cookies in Domestic departure 2.:- "+departure+"  arrival "+arrival);
						//Setting Cookies Only One Time
					 	var depart = departure.replace(",","^^");
					 	var arr    = arrival.replace(",","^^");
						var MyTDvar          = partnerid+"&"+depart+"&"+arr+"&"+departureDate+"&"+arrivalDate+"&"+adults +"&"+childs +"&"+infants +"&"+bookingClass +"&"+fareType+"&"+prefferedAirline+"&"+searchType+"&"+jrnyType+"&"+OneWayRoundType;
	                    setCookieDomestic("internationalCookies",MyTDvar);
						
						var type  ="international";
					    var TDvar =partnerid+"&"+depart+"&"+arr+"&"+departureDate+"&"+arrivalDate+"&"+adults +"&"+childs +"&"+infants +"&"+bookingClass +"&"+fareType+"&"+prefferedAirline+"&"+searchType+"&"+jrnyType+"&"+roundtripfare;
					    var htmlfordom = flightS+","+flightD+","+departureDate+","+src+","+dest;
					   	HandleCookies(type,TDvar,htmlfordom);
                        
                     			  window.document.flightsPage.action=  "/b2c/IntlFlightSearchProgress.html";
                    				window.document.flightsPage.submit();
					}
				}
			}
			
			
			
			
	

		
				
			

function getLowestFare(dateForLowestFare, thisRef) {
	
	document.getElementById("lowestFareDateDisplay").innerHTML = "Searching for the lowest Air Fare on " + dateForLowestFare;
	centerPopup();
	loadPopup();
	var origin = document.getElementById("airFareFrom").value;
	var destination = document.getElementById("airFareTo").value;
	var xmlhttp;
	if (window.XMLHttpRequest) {// code for IE7+, Firefox, Chrome, Opera, Safari
		xmlhttp = new XMLHttpRequest();
	}
	else {// code for IE6, IE5
		xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
	}
	xmlhttp.onreadystatechange=function() {
		if (xmlhttp.readyState == 4 && xmlhttp.status == 200) {
			var responses = xmlhttp.responseText.split(":");
			
			if (responses[0] == null || responses[0] == "null" || responses[0] == "error") {
				document.getElementById("lowestFareHeaderDisplay").innerHTML = "Search Result: ";
				document.getElementById("lowestFareDateDisplay").innerHTML = responses[1];
			}
			else {
				document.getElementById("lowestFareHeaderDisplay").innerHTML = "Search Result: ";
				document.getElementById("lowestFareDateDisplay").innerHTML = "Lowest Air Fare on " + dateForLowestFare + " is : " + responses[1] + " INR";
				thisRef.onclick = function () { submitSearch( dateForLowestFare,origin,destination ); };
				thisRef.style.color = "#af0000";
				thisRef.innerHTML = responses[1];
			}
			disablePopup();
	    }
	}
	xmlhttp.open("GET", "GetLowestAirFare.do?origin=" + origin + "&destination=" + destination + "&date=" + dateForLowestFare, true);
	xmlhttp.send();
	
}


/***************************/
//@Author: Adrian "yEnS" Mato Gondelle
//@website: www.yensdesign.com
//@email: yensamg@gmail.com
//@license: Feel free to use it, but keep this credits please!					
/***************************/

//SETTING UP OUR POPUP
//0 means disabled; 1 means enabled;
var popupStatus = 0;

//loading popup with jQuery magic!
function loadPopup(){
	//loads popup only if it is disabled
	if(popupStatus==0){
		$("#backgroundPopup").css({
			"opacity": "0.7"
		});
		$("#backgroundPopup").fadeIn("slow");
		$("#popupContact").fadeIn("slow");
		popupStatus = 1;
	}
}

//disabling popup with jQuery magic!
function disablePopup(){
	//disables popup only if it is enabled
	if(popupStatus==1){
		$("#backgroundPopup").fadeOut("slow");
		$("#popupContact").fadeOut("slow");
		popupStatus = 0;
	}
	var t = setTimeout("replaceLowestFareHeaderDisplay()", 500);
}
function replaceLowestFareHeaderDisplay() {
	document.getElementById("lowestFareHeaderDisplay").innerHTML = "<div id='lowestFareHeaderDisplay'>Please wait... <img style='border:none' src='images/Loading_bar_blue.gif' alt='Loading...'>";
}

//centering popup
function centerPopup(){
	//request data for centering
	var windowWidth = document.documentElement.clientWidth;
	var windowHeight = document.documentElement.clientHeight;
	var popupHeight = $("#popupContact").height();
	var popupWidth = $("#popupContact").width();
	//centering
	$("#popupContact").css({
		"position": "absolute",
		"top": windowHeight/2-popupHeight/2,
		"left": windowWidth/2-popupWidth/2
	});
	//only need force for IE6
	
	$("#backgroundPopup").css({
		"height": windowHeight
	});
	
}
function AirFareCalenderForMonth()
{
	var departMonth = document.getElementById("airFareMonths").value;
	document.getElementById("airFareMonth").value =departMonth;
	airFareCalender("div1Img");	
}





/* car ACTION */


function selectCar(partnerid)
{				
	if(validateCar()==true)
	{
		//setcookiesCar();
		document.flightsPage.citycar.value = document.flightsPage.citycarName.value; 
		document.flightsPage.partnerid.value=partnerid;
		document.getElementById("partnerid").value = partnerid;//document.getElementById("partnerid").value;
		window.document.flightsPage.action ="http://www.travlogy.com/carhire/SelectCAR.do"; // "sortingPagination.do?sortCol="+sortCol;
		window.document.flightsPage.submit();
	}
}

function validateCar()			
{

   var frm=document.flightsPage;
   var Today = new Date();
   var aDay = new Date();
   
   var d=document.flightsPage.valdatecar.value;
   var r=document.flightsPage.valdatetocar.value;
   var serverDate= document.getElementById("servdat").value;//document.flightsPage.currentdate.value;							  
   aDay = new Date(aDay.setDate(aDay.getDate()+1));
   
   if(d == "")
   {
   	alert("Pick-up Date cannot be Blank");
   	frm.valdatecar.focus();
   	return false;
   	
   }
   if(r == "")
   {
   	alert("Drop-off Date cannot be Blank");
   	
   	frm.valdatetocar.focus();
   	return false;
   }
   
   
   var city = frm.citycar.value;
   var air = frm.ttimecar.value;
  
  	 var arr= new Array(12); 
		arr[0]="Jan";
		arr[1]="Feb";
		arr[2]="Mar";
		arr[3]="Apr";
		arr[4]="May";
		arr[5]="Jun";
		arr[6]="Jul";
		arr[7]="Aug";
		arr[8]="Sep";
		arr[9]="Oct";
		arr[10]="Nov";
		arr[11]="Dec";
		
		 arrdepart=d.split("-");
		 mm=arrdepart[1];
		
		 //dd=arrdepart[0];
		 dd = arrdepart[0];
		
		 yy=arrdepart[2];
		 
		 
		
		 arrreturn=r.split("-");
		 mm1=arrreturn[1];
 		 

		 dd1= arrreturn[0];
		
		 yy1=arrreturn[2];
		 
		
		dd = parseFloat(dd);
		//mm = parseFloat(mm);
		dd1= parseFloat(dd1);
		//mm1= parseFloat(mm1);	
		
		
	for (var iCharCounter1=0;iCharCounter1<12;iCharCounter1++)
	{
		var charVal = arr[iCharCounter1];
		
		
		if (charVal==mm)
		{
		    mm=iCharCounter1+1;
			
			//document.forms[0].lnamepass.focus();
			//return false;		 
		}
		if (charVal==mm1)
		{
		    mm1=iCharCounter1+1;
			
			//document.forms[0].lnamepass.focus();
			//return false;		 
		}
	} 
	
	arrdepart=yy +"-"+mm+"-"+dd;
	arrreturn=yy1 +"-"+ mm1 +"-"+ dd1;
	
	
	serdat=serverDate.split("-");
	var mm2=serdat[1];
	var dd2=serdat[0];
	var yy2=serdat[2];
	var h=serdat[3];
	var m=serdat[4];
	var s=serdat[5];
	
	servdate = new Date(yy2,mm2-1,dd2,h,m,s);
	tmpDate = new Date(yy,mm-1,dd,h,m,s);
	
	var now = new Date();
	var checkdate = new Date(servdate.getTime()+((1000*60*60*24)*1));
	
		
	if(tmpDate < servdate)
	{
		alert("Travel Start Date cannot be before Today's Date");
		return false;
	}
	
	tmpDate1 = new Date(yy1,mm1-1,dd1,h,m,s);
	diffr=tmpDate1.getTime()-tmpDate.getTime();
	var tempdiff=diffr/86400000;
	
	if(diffr<0)
	{
		alert("Travel End Date cannot be before Travel Start Date.");
		return false;
	}
	
	if(tempdiff > 31)
	{
		alert("Number of booking days should not be more than 30 days");
		return false;
	}
	if((city == "28")&& (air == "1"))
   	{
    	alert("Sorry No Airport");
      	return false;
    }
	 


//-----------------------------------------------------------------------
	//Car Cookies By Mehul
	var m,cityName;	  
	var partnerid        = frm.partnerid.value;
	var pickupdate       = document.flightsPage.valdatecar.value;
    var dropofdate       = document.flightsPage.valdatetocar.value;
	var city             = frm.citycarName.value;
    var TypeOfJourney    = frm.ttimecar.value;
    var ttimecar         = frm.ttimecar.value;
    var Typeofsearch     = "car";
		
	//-----------------------------------------------------------------
	var typeofjourney = document.flightsPage.typeofjourney.value;
	var cities        = document.flightsPage.cityNameForCookies.value;

	var one = cities.indexOf("[","");  	
	var two = cities.indexOf("]","");
	var Totalcity = cities.substring(one+1,two-1);


	document.getElementById("citycar").value = frm.citycarName.value;
	document.flightsPage.citycar.value = frm.citycarName.value;
	
	Totalcity = Totalcity.split(",");
	var m,cityName;	 
	for(m=0;m<Totalcity.length;m++){
		  var cityid= Totalcity[m].split("$");
	   
     if(city==cityid[0])
	     {
	       cityName=cityid[1];
	       break;
	      }
	}		 		 
	typeofjourney = typeofjourney.substring(1,typeofjourney.length-1);
	var mytype = typeofjourney.split("$");
    //-----------------------------------------------------------------	
    
    //Setting Cookies Only One Time
    var MyTDvar =partnerid+'&'+city+'&'+ttimecar+'&'+pickupdate+'&'+dropofdate;
    setCookieDomestic("CarCookies",MyTDvar);
    
    
	var type="car";
    var TDvar =partnerid+'&'+city+'&'+ttimecar+'&'+pickupdate+'&'+dropofdate;
	var htmlforcar=cityName+","+mytype[1]+","+pickupdate;		
 	HandleCookies(type,TDvar,htmlforcar);

	 
	   
	   return true;
}

/*Imagica*/


function selectImagicaSpecial(partnerid,adults,childs,date_index,categoryId,a_imagica_category_type)
{				

	var dt = "travelDate"+date_index;
	var pack = "numberOfTickets"+ date_index;
//	alert(a_imagica_category_type);
	var packages = document.getElementById(pack).value;
	//alert(packages);
	
//	alert(a_imagica_category_type);
	if(packages =="-")
	{
		alert("Please select number of families");
	   	document.getElementById(pack).focus();
	   	return false;
	}
	//imagica_packages
	
	//alert(adults + "," + childs);
	
	document.getElementById("imagica_adults").value = adults;
	document.getElementById("imagica_childs").value = childs;
		
	//alert(document.getElementById("imagica_adults").value);
	
	if(validateImagica(dt)==true)
	{
		document.flightsPage.imagica_packages.value = packages;
		document.flightsPage.partnerid.value=partnerid;
		document.flightsPage.travelDate.value = document.getElementById(dt).value;
		
	//	alert(document.flightsPage.travelDate.value);
		//document.flightsPage.imagica_adults.value = adults;
		//document.flightsPage.imagica_childs.value = childs;
		document.flightsPage.imagica_seniors.value = "0";
		document.flightsPage.imagica_category.value = categoryId;
		document.flightsPage.imagica_category_type.value = a_imagica_category_type;
		document.getElementById("partnerid").value = partnerid;//document.getElementById("partnerid").value;
		window.document.flightsPage.action ="/b2c/progress.do"; // "sortingPagination.do?sortCol="+sortCol;
		window.document.flightsPage.submit();
	}
}

function selectImagicaParks(partnerid,date_index,types)
{				
	var dt = "travel_Date"+date_index;
	
	document.flightsPage.travelDate.value = document.getElementById(dt).value;
	
	document.flightsPage.partnerid.value=partnerid;
	document.flightsPage.imagica_adults.value ="1";
	document.flightsPage.imagica_childs.value ="1";
	document.flightsPage.imagica_seniors.value ="1";
	document.flightsPage.imagica_category_type.value = types;
	window.document.flightsPage.action ="http://172.16.100.104:8080/india_newlayout_may_v34/progress.do";
	window.document.flightsPage.submit();
}

function selectImagicaParks(partnerid,date_index,types,adult,child,senior)
{				
	var dt = "travel_Date"+date_index;
	document.flightsPage.travelDate.value = document.getElementById(dt).value;
	document.flightsPage.partnerid.value=partnerid;
	document.flightsPage.imagica_adults.value =adult;
	document.flightsPage.imagica_childs.value =child;
	document.flightsPage.imagica_seniors.value =senior;
	document.flightsPage.imagica_category_type.value = types;
	window.document.flightsPage.action ="http://172.16.100.104:8080/india_newlayout_may_v34/progress.do";
	window.document.flightsPage.submit();
}


function selectImagicaTicket(partnerid,date_index,a_imagica_category_type)
{				

	var dt = "travelDate"+date_index;
	var d = document.getElementById(dt).value;
	if(d == "" || d == "yyyy-MM-dd")
   	{
   		alert("Journey Date cannot be Blank");
   		document.getElementById(dt).focus();
   		return false;
   	}
   
	document.flightsPage.partnerid.value=partnerid;
	document.flightsPage.imagica_adults.value = "1";
	document.flightsPage.imagica_childs.value = "0";
	document.flightsPage.imagica_seniors.value = "0";
	document.flightsPage.travelDate.value = document.getElementById(dt).value;
	
	document.flightsPage.imagica_category_type.value = a_imagica_category_type;
	window.document.flightsPage.action ="/b2c/progress.do"; // "sortingPagination.do?sortCol="+sortCol;
	window.document.flightsPage.submit();
	
}

function selectAquaImagicaSpecial(partnerid,adults,childs,date_index,categoryId,a_imagica_category_type)
{				

	var dt = "travelDateAqua"+date_index;
	
	var pack = "numberOfTicketsAqua"+ date_index;
	
	
	var packages = document.getElementById(pack).value;
	//alert(packages);
	
	if(packages =="-")
	{
		alert("Please select number of families");
	   	document.getElementById(pack).focus();
	   	return false;
	}
	//imagica_packages
	//alert(a_imagica_category_type);
	
	if(validateImagica(dt)==true)
	{
		document.flightsPage.imagica_packages.value = packages;
		document.flightsPage.partnerid.value=partnerid;
		document.flightsPage.travelDate.value = document.getElementById(dt).value;
		
	//	alert(document.flightsPage.travelDate.value);
		document.flightsPage.imagica_adults.value = adults;
		document.flightsPage.imagica_childs.value = childs;
		document.flightsPage.imagica_seniors.value = "0";
		document.flightsPage.imagica_category.value = categoryId;
	//	alert("1");
	
		document.flightsPage.imagica_category_type.value = a_imagica_category_type;
	//	alert(document.flightsPage.imagica_category_type.value);	
		document.getElementById("partnerid").value = partnerid;//document.getElementById("partnerid").value;
		window.document.flightsPage.action ="/b2c/progress.do"; // "sortingPagination.do?sortCol="+sortCol;
		window.document.flightsPage.submit();
	}
}

function selectImagica(partnerid)
{				
	if(validateImagica("travelDate")==true)
	{
		document.flightsPage.partnerid.value=partnerid;
		document.flightsPage.imagica_adults.value = document.getElementById("imagica_adult").value;
		document.flightsPage.imagica_childs.value = document.getElementById("imagica_child").value;
		document.flightsPage.imagica_seniors.value = document.getElementById("imagica_senior").value;
		
	/*
	if(document.getElementById("imagica").checked == true)
			document.flightsPage.imagica_category_type.value = "imagica";
		//else
		//	document.flightsPage.imagica_category_type.value = "aquamagica";
		
		else if(document.getElementById("essel").checked == true)
			document.flightsPage.imagica_category_type.value = "essel";
		else if(document.getElementById("waterkgdom").checked == true)
			document.flightsPage.imagica_category_type.value = "waterkgdom";
		else
			document.flightsPage.imagica_category_type.value = "aquamagica";
	*/

		document.flightsPage.imagica_category_type.value = document.getElementById("imagica_category_option").value;
		

		//alert("1");
		document.getElementById("partnerid").value = partnerid;//document.getElementById("partnerid").value;
		window.document.flightsPage.action ="http://172.16.100.104:8080/india_newlayout_may_v34/progress.do"; // "sortingPagination.do?sortCol="+sortCol;
		window.document.flightsPage.submit();
	}
}


function validateImagica(travelDate)			
{

   var frm=document.flightsPage;
   var Today = new Date();
   var aDay = new Date();
   
   var d=document.getElementById(travelDate).value;
   var serverDate= document.getElementById("servdat").value;//document.flightsPage.currentdate.value;							  
   aDay = new Date(aDay.setDate(aDay.getDate()+1));
   
   
   
   
	var adults = document.getElementById("imagica_adult").value;
	var seniors = document.getElementById("imagica_senior").value;
	var childs = document.getElementById("imagica_child").value;
	
	
	
	if(adults == "0" && seniors == "0" && childs == "0")
	{
		alert("Please select either Adult , Child or Senior citizen.");
   		frm.imagica_adult.focus();
   		return false;
	}
   
   
   if(d == "" || d == "yyyy-MM-dd")
   {
   	alert("Journey Date cannot be Blank");
   	frm.depart_date_img.focus();
   	return false;
   }
   
    var arr= new Array(12); 
		arr[0]="Jan";
		arr[1]="Feb";
		arr[2]="Mar";
		arr[3]="Apr";
		arr[4]="May";
		arr[5]="Jun";
		arr[6]="Jul";
		arr[7]="Aug";
		arr[8]="Sep";
		arr[9]="Oct";
		arr[10]="Nov";
		arr[11]="Dec";
		
		 arrdepart=d.split("-");
		 mm=arrdepart[1];
		
		 //dd=arrdepart[0];
		 dd = arrdepart[0];
		
		 yy=arrdepart[2];
		 
		
		dd = parseFloat(dd);
		
		
	for (var iCharCounter1=0;iCharCounter1<12;iCharCounter1++)
	{
		var charVal = arr[iCharCounter1];
		if (charVal==mm)
		{
		    mm=iCharCounter1+1;
		}
	} 
	
	arrdepart=yy +"-"+mm+"-"+dd;
	
	
	serdat=serverDate.split("-");
	var mm2=serdat[1];
	var dd2=serdat[0];
	var yy2=serdat[2];
	var h=serdat[3];
	var m=serdat[4];
	var s=serdat[5];
	
	servdate = new Date(yy2,mm2-1,dd2,h,m,s);
	tmpDate = new Date(yy,mm-1,dd,h,m,s);
	
	var now = new Date();
	var checkdate = new Date(servdate.getTime()+((1000*60*60*24)*1));
	
		
	if(tmpDate < servdate)
	{
		alert("Travel Start Date cannot be before Today's Date");
		document.getElementById(travelDate).focus();
		return false;
	}
	
	 
	   
	   return true;
}



function hideReturn()
{
	//document.getElementById("return_on").style.visibility = "hidden";
	document.getElementById("return_on").style.display = "none";
	//document.getElementById("return_date").style.visibility = "hidden";
	document.getElementById("return_date").style.display = "none";
}
function showReturn()
{
	document.getElementById("return_on").style.visibility = "";
	document.getElementById("return_on").style.display = "block";
	document.getElementById("return_date").style.visibility = "";
	document.getElementById("return_date").style.display = "block";
}



//**Hotel Action**/



function startHotelSearch(partnerid)
	{
		var count=0;
		var count1=document.flightsPage.str_ChildrenRoom1[document.flightsPage.str_ChildrenRoom1.selectedIndex].value;
		var countadult1=document.flightsPage.str_AdultsRoom1[document.flightsPage.str_AdultsRoom1.selectedIndex].value;
		count=parseInt(count1)+parseInt(countadult1);
		var rooms     = document.flightsPage.no_ofrooms.value ;
	   if(document.flightsPage.check_Inhotel.value == "")
	   {
	   	alert("Check In Date cannot be Blank");
	   	document.flightsPage.check_Inhotel.focus();
	   	return false;
	   	
	   }
	   if(document.flightsPage.check_Outhotel.value == "")
	   {
	   	alert("Check Out Date cannot be Blank");
	   	
	   	document.flightsPage.check_Outhotel.focus();
	   	return false;
	   }
		if(parseInt(count1)>1&&parseInt(countadult1)>2)
		{
			alert("No of passengers can't be more than (2 adults and 2 children) OR (3 adults and 1 children)OR (3 adults)in single room");
			return false;
		}
		//suraj 
		//alert(document.flightsPage.strAgeChild1Room1[document.flightsPage.strAgeChild1Room1.selectedIndex].value);
		if(parseInt(count1)==1)
		{//alert(document.flightsPage.strAgeChild1Room1[document.flightsPage.strAgeChild1Room1.selectedIndex].value);
			if(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value=="-1")
			{
				alert("Please Select age of child");
				return false;
			}
		}
		if(parseInt(count1)==2)
		{//alert(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value);
			if(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value=="-1")
			{
				alert("Please Select age of child");
				return false;
			}
			if(document.flightsPage.str_AgeChild2Room1[document.flightsPage.str_AgeChild2Room1.selectedIndex].value=="-1")
			{
				alert("Please Select age of child");
				return false;
			}
		}//alert(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value);
		//suraj
		
		if(rooms>1)
		{
		
		var count2=document.flightsPage.str_ChildrenRoom2[document.flightsPage.str_ChildrenRoom2.selectedIndex].value;
		var countadult2=document.flightsPage.str_AdultsRoom2[document.flightsPage.str_AdultsRoom2.selectedIndex].value
	
		count=parseInt(count2)+parseInt(countadult2);
		if(parseInt(count2)>1&&parseInt(countadult2)>2)
		{
			alert("No of passengers can't be more than (2 adults and 2 children) OR (3 adults and 1 children)OR (3 adults)in single room");
			return false;
		}
		//suraj 
		if(parseInt(document.flightsPage.no_ofrooms[document.flightsPage.no_ofrooms.selectedIndex].value)==2)
		{
			if(parseInt(count)<1)
			{
				alert("Please Select atleast one passenger in the Second Row OR Decrease the No. of Rooms");
				return false;
			}
			if(parseInt(count1)==1)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count1)==2)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
				if(document.flightsPage.str_AgeChild2Room1[document.flightsPage.str_AgeChild2Room1.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count2)==1)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count2)==2)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
				if(document.flightsPage.str_AgeChild2Room2[document.flightsPage.str_AgeChild2Room2.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
		}
		//suraj
		}
		if(rooms>2){
		var count3=document.flightsPage.str_ChildrenRoom3[document.flightsPage.str_ChildrenRoom3.selectedIndex].value;
		var countadult3=document.flightsPage.str_AdultsRoom3[document.flightsPage.str_AdultsRoom3.selectedIndex].value
	
		count=parseInt(count3)+parseInt(countadult3);
		if(parseInt(count3)>1&&parseInt(countadult3)>2)
		{
			alert("No of passengers can't be more than (2 adults and 2 children) OR (3 adults and 1 children)OR (3 adults)in single room");
			return false;
		}
		if(parseInt(document.flightsPage.no_ofrooms[document.flightsPage.no_ofrooms.selectedIndex].value)==3)
		{
			if(parseInt(count)<1)
			{
				alert("Please Select atleast one passenger in each Row OR Decrease the No. of Rooms");
				return false;
			}
			if(parseInt(count1)==1)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count1)==2)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
				if(document.flightsPage.str_AgeChild2Room1[document.flightsPage.str_AgeChild2Room1.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count2)==1)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count2)==2)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
				if(document.flightsPage.str_AgeChild2Room2[document.flightsPage.str_AgeChild2Room2.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count3)==1)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room3[document.flightsPage.str_AgeChild1Room3.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count3)==2)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room3[document.flightsPage.str_AgeChild1Room3.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
				if(document.flightsPage.str_AgeChild2Room3[document.flightsPage.str_AgeChild2Room3.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
		}
		}
		if(rooms>3){
		var count4=document.flightsPage.str_ChildrenRoom4[document.flightsPage.str_ChildrenRoom4.selectedIndex].value;
		var countadult4=document.flightsPage.str_AdultsRoom4[document.flightsPage.str_AdultsRoom4.selectedIndex].value
				
		count=parseInt(count4)+parseInt(countadult4);
		if(parseInt(count4)>1&&parseInt(countadult4)>2)
		{
			alert("No of passengers can't be more than (2 adults and 2 children) OR (3 adults and 1 children)OR (3 adults)in single room");
			return false;
		}
		if(parseInt(document.flightsPage.no_ofrooms[document.flightsPage.no_ofrooms.selectedIndex].value)==4)
		{
			if(parseInt(count)<1)
			{
				alert("Please Select atleast one passenger in Each Row OR Decrease the No. of Rooms");
				return false;
			}
			if(parseInt(count1)==1)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count1)==2)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room1[document.flightsPage.str_AgeChild1Room1.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
				if(document.flightsPage.str_AgeChild2Room1[document.flightsPage.str_AgeChild2Room1.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count2)==1)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count2)==2)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
				if(document.flightsPage.str_AgeChild2Room2[document.flightsPage.str_AgeChild2Room2.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count3)==1)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room3[document.flightsPage.str_AgeChild1Room3.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count3)==2)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room3[document.flightsPage.str_AgeChild1Room3.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
				if(document.flightsPage.str_AgeChild2Room3[document.flightsPage.str_AgeChild2Room3.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count4)==1)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room4[document.flightsPage.str_AgeChild1Room4.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			if(parseInt(count4)==2)
			{//alert(document.flightsPage.str_AgeChild1Room2[document.flightsPage.str_AgeChild1Room2.selectedIndex].value);
				if(document.flightsPage.str_AgeChild1Room4[document.flightsPage.str_AgeChild1Room4.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
				if(document.flightsPage.str_AgeChild2Room4[document.flightsPage.str_AgeChild2Room4.selectedIndex].value=="-1")
				{
					alert("Please Select age of child");
					return false;
				}
			}
			}
		}
		//alert(document.flightsPage.check_Inhotel.value)
		var d=document.flightsPage.check_Inhotel.value;					
		var r=document.flightsPage.check_Outhotel.value;
		var serverDate=document.getElementById("servdat").value;//document.flightsPage.currentdate.value;
		var serdat;
		
		document.getElementById("strcity").value = document.flightsPage.cityName.value ;
		document.getElementById("partnerid").value = document.getElementById("partnerid").value;
		var hoteloptions  = document.getElementById("hoteloptions").value;
		var city = "";
		if(hoteloptions=='Domestic')
			city =  document.getElementById("strcity").value;//document.flightsPage.strcity.value;
		else if(hoteloptions=='International')
			city =  document.getElementById("search").value;//document.flightsPage.strcity.value;
		if(city == "" )
		{
			if(hoteloptions=='Domestic'){
				alert("Please Enter valid City Name");
				document.flightsPage.cityName.focus();
			}else if(hoteloptions=='International'){
				alert("Please Enter valid Country, City, Airport, Area, Landmark, Hotel");
				document.flightsPage.search.focus();
			}
			return false;
		}
		
		if(city=="line")
		{
			alert("Please Enter valid location");
			document.flightsPage.cityName.focus();
			return false;
		}
		var arr= new Array(12); 
		 arr[0]="Jan";
		 arr[1]="Feb";
		 arr[2]="Mar";
		 arr[3]="Apr";
		 arr[4]="May";
		 arr[5]="Jun";
		 arr[6]="Jul";
		 arr[7]="Aug";
		 arr[8]="Sep";
		 arr[9]="Oct";
		 arr[10]="Nov";
		 arr[11]="Dec";

		arrdepart=d.split("-");
		 mm=arrdepart[1];
		 dd = arrdepart[0];
		 yy=arrdepart[2];
		 arrreturn=r.split("-");
		 mm1=arrreturn[1];

		 dd1= arrreturn[0];
		 yy1=arrreturn[2];
		 dd = parseFloat(dd);
		 dd1= parseFloat(dd1);
		
		 document.getElementById("depart1").value=d;
		 document.getElementById("return1").value=r;
		
			 serdat=serverDate.split("-");
		 mm2=serdat[1];
		 dd2=serdat[0];
		 yy2=serdat[2];
		
		 var h=serdat[3];
 				 var m=serdat[4];
  			 var s=serdat[5];
		//alert("8.99");
	 		    for (var iCharCounter1=0;iCharCounter1<12;iCharCounter1++)
	 		    {
	 				  var charVal = arr[iCharCounter1];
	 				
	 				  if (charVal==mm)
	 				 {
	 				     mm=iCharCounter1+1;
	 				 }
	 				 if (charVal==mm1)
	 				 {
	 				    mm1=iCharCounter1+1;
	 			     }
	 				
	 	 			if (charVal==mm2)
	 	 			{
	 	 			    mm2=iCharCounter1+1;
	 	 			}                                                                                               
	  		   }       
		
		
					var now = new Date();
					servdate = new Date(yy2,mm2-1,dd2);
			tmpDate = new Date(yy,mm-1,dd);
			
 				var checkdate = new Date(servdate.getTime()+((1000*60*60*24)*1));
 				
				if(((mm1==04) || (mm1==02) || (mm1==06) || (mm1==09) || (mm1==11)) && (dd1==31))
 				{
 					alert("Invalid CheckOut Date...");
 					return false;
 				}
 				if((mm1==02) && (dd1==30))
 				{
  					alert("Invalid CheckOut Date...");
 					return false;
 				}
			
 				if(((mm==04) || (mm==02) || (mm==06) || (mm==09) || (mm==11)) && (dd==31))
 				{
 					alert("Invalid Checkin Date... ");
 					return false;
 				}
 				if((mm==02) && (dd==30))
 				{
 					alert("Invalid Checkin Date... ");
 					return false;
 				}
			

			
	 			if (dd == dd1 && mm == mm1 && yy==yy1)
	 			{
	 				if ((parseInt(h) + 8) >= 24) 
				{
					alert("Checkin and CheckOut Date can't be same \n Please select another date");
				return false;
			}
		}
		
		
  	   		   if(tmpDate < servdate)
  	 			 {
  	 			 	alert("Check-In Date cannot be before Today's Date");
  	 			  	return false;
  	 			 }
		
 			
  	 	 		tmpDate1 = new Date(yy1,mm1-1,dd1);

  	 	 		diffr=tmpDate1.getTime()-tmpDate.getTime();
  	 	 		var tempdiff=diffr/86400000;
	 			
  	 	 		if(diffr<=0)
  	 	 		{
   	 	 			alert("Check-Out Date cannot be before Check-In Date.");
 	  	 			return false;
 	   	 		}
 	  	 		if(tempdiff > 31)
 			{
				alert("Number of booking days should not be more than 30 days");
				return false;
		}
		
		//-----------------------------------------------------------------------
		//Domestic Hotel Cookies By Mehul
		//alert("*********** "+document.flightsPage.str_AgeChild2Room4.value);
		 var CityName,InTime,OutTime;
		 var CityName  = document.flightsPage.cityName.value;	
		 var InTime    = document.flightsPage.check_Inhotel.value;
		 var OutTime   = document.flightsPage.check_Outhotel.value;
		 var partnerid = document.flightsPage.partnerid.value 
		        
		 if(rooms == 1 ||rooms == 2  || rooms == 3 || rooms == 4){
		     if(!document.flightsPage.str_AdultsRoom1.value=="" || !document.flightsPage.str_AdultsRoom1.value=="-1")
			 	var adult1     = document.flightsPage.str_AdultsRoom1.value     ;
			 else
			  	var adult1     ="-"; 
			 if(!document.flightsPage.str_ChildrenRoom1.value=="" || document.flightsPage.str_ChildrenRoom1.value=="-1")
			 	var Children1  = document.flightsPage.str_ChildrenRoom1.value   ;
			 else
			  	var Children1     ="-"; 
			 	
			 if(!document.flightsPage.str_AgeChild1Room1.value=="" || document.flightsPage.str_AgeChild1Room1.value=="-1")
			 	var Age1Child1 = document.flightsPage.str_AgeChild1Room1.value  ;
			 else
			  	var Age1Child1     ="-"; 
			 	
			 if(!document.flightsPage.str_AgeChild2Room1.value=="" || document.flightsPage.str_AgeChild2Room1.value=="-1")
			 	var Age1Child2 = document.flightsPage.str_AgeChild2Room1.value  ;
			 else
			  	var Age1Child2     ="-"; 
			 	
		 }
		 if(rooms == 2  || rooms == 3 || rooms == 4){
		 
			 if(!document.flightsPage.str_AdultsRoom2.value=="" || document.flightsPage.str_AdultsRoom2.value=="-1")
			 	 var adult2     = document.flightsPage.str_AdultsRoom2.value     ;
			 else
			   	 var adult2     ="-";
			   	 
			 if(!document.flightsPage.str_ChildrenRoom2.value=="" || document.flightsPage.str_ChildrenRoom2.value=="-1")  	 
			 	var Children2  = document.flightsPage.str_ChildrenRoom2.value   ;
			 else
			 	var Children2  = "-";
			 	
			 if(!document.flightsPage.str_AgeChild1Room2.value=="" || document.flightsPage.str_AgeChild1Room2.value=="-1")
				var Age2Child1 = document.flightsPage.str_AgeChild1Room2.value  ;
			 else	
			 	var Age2Child1  = "-";
			 		
			 if(!document.flightsPage.str_AgeChild2Room2.value=="" || document.flightsPage.str_AgeChild2Room2.value=="-1")
			 	var Age2Child2 = document.flightsPage.str_AgeChild2Room2.value  ;
			 else
			 	var Age2Child2  = "-";		 		
		 }
		 if(rooms == 3 || rooms == 4){
			 if(!document.flightsPage.str_AdultsRoom3.value=="" || document.flightsPage.str_AdultsRoom3.value=="-1")
				 var adult3     = document.flightsPage.str_AdultsRoom3.value    ;
			 else	  
			 	var adult3 = "-";
			 if(!document.flightsPage.str_ChildrenRoom3.value=="" || document.flightsPage.str_ChildrenRoom3.value=="-1")	 
				 var Children3  = document.flightsPage.str_ChildrenRoom3.value  ;
			 else	  
			 	var Children3 = "-";
			 if(!document.flightsPage.str_AgeChild1Room3.value=="" || document.flightsPage.str_AgeChild1Room3.value=="-1")	 
				 var Age3Child1 = document.flightsPage.str_AgeChild1Room3.value ;
			 else
			     var Age3Child1 = "-";
			     
			 if(!document.flightsPage.str_AgeChild2Room3.value=="" || document.flightsPage.str_AgeChild2Room3.value=="-1")	 
				 var Age3Child2 = document.flightsPage.str_AgeChild2Room3.value ; 
			 else
			   	 var Age3Child2 = "-";
		 }
		 if(rooms == 4){
		
		  if(!document.flightsPage.str_AdultsRoom4.value=="" || document.flightsPage.str_AdultsRoom4.value=="-1")
			 var adult4     = document.flightsPage.str_AdultsRoom4.value     ; 
		  else
		   	 var adult4 = "-";
		  if(!document.flightsPage.str_ChildrenRoom4.value=="" || document.flightsPage.str_ChildrenRoom4.value=="-1")	 
			 var Children4  = document.flightsPage.str_ChildrenRoom4.value   ; 
		  else
			 var Children4 = "-";	 
		  if(!document.flightsPage.str_AgeChild1Room4.value=="" || document.flightsPage.str_AgeChild1Room4.value=="-1")	 
			 var Age4Child1 = document.flightsPage.str_AgeChild1Room4.value  ;
		  else
			 var Age4Child1 = "-";	  
		  if(!document.flightsPage.str_AgeChild2Room4.value=="" || document.flightsPage.str_AgeChild2Room4.value=="-1")	 
			 var Age4Child2 = document.flightsPage.str_AgeChild2Room4.value;
		  else
			 var Age4Child2 = "-";	 
		}	    
		
		
		//Setting Cookies Only One Time
		 var MyTDvar  =  partnerid+"&"+CityName+"&"+InTime+"&"+OutTime+"&"+rooms;
		 if(rooms == 1 ||rooms == 2  || rooms == 3 || rooms == 4)
		 	MyTDvar    +="&"+adult1 +"&"+Children1+"&"+Age1Child1 +"&"+Age1Child2;
		 if(rooms == 2  || rooms == 3 || rooms == 4)
	     	MyTDvar    +="&"+adult2 +"&"+Children2+"&"+Age2Child1 +"&"+Age2Child2;
	     if(rooms == 3 || rooms == 4)
	     	MyTDvar    +="&"+adult3 +"&"+Children3+"&"+Age3Child1 +"&"+Age3Child2;
	     if(rooms == 4)
	     	MyTDvar    +="&"+adult4+"&" +Children4+"&"+Age4Child1 +"&"+Age4Child2;
							     	
	     setCookieDomestic("HotelCookies",MyTDvar);
		
		
		
		 var type  ="hotel";
		 var TDvar =partnerid+"&"+CityName+"&"+InTime+"&"+OutTime+"&"+rooms;
		 if(rooms == 1 ||rooms == 2  || rooms == 3 || rooms == 4)
		 	TDvar    +="&"+adult1 +"&"+Children1+"&"+Age1Child1 +"&"+Age1Child2;
		 if(rooms == 2  || rooms == 3 || rooms == 4)
	     	TDvar    +="&"+adult2 +"&"+Children2+"&"+Age2Child1 +"&"+Age2Child2;
	     if(rooms == 3 || rooms == 4)
	     	TDvar    +="&"+adult3 +"&"+Children3+"&"+Age3Child1 +"&"+Age3Child2;
	     if(rooms == 4)
	     	TDvar    +="&"+adult4+"&" +Children4+"&"+Age4Child1 +"&"+Age4Child2;
		 
	     /*
	     var TDvar =partnerid+"&"+CityName+"&"+InTime+"&"+OutTime+"&"+rooms+"&"
	     +adult1 +"&"+Children1+"&"+Age1Child1 +"&"+Age1Child2+"&"
	     +adult2 +"&"+Children2+"&"+Age2Child1 +"&"+Age2Child2+"&"
	     +adult3 +"&"+Children3+"&"+Age3Child1 +"&"+Age3Child2+"&"
	     +adult4+"&" +Children4+"&"+Age4Child1 +"&"+Age4Child2;
	     */
	     
	     var htmlfordom = CityName+","+InTime+","+OutTime;
	     
	   	 HandleCookies(type,TDvar,htmlfordom);
		//End Cookies
		//-----------------------------------------------------------------------
		 		 		
	    
	    document.getElementById("partnerid").value = partnerid;
	    
	    window.document.flightsPage.partnerid.value = partnerid;
	    
	    //alert(document.flightsPage.partnerid.value);
	    if(hoteloptions=='Domestic'){
			document.getElementById("citySearch").value = document.getElementById("cityName").value;
			window.document.flightsPage.action= "/b2c/DomesticHotelsSearchProgress.html";
		}	
		else if(hoteloptions=='International')
		{
			window.document.flightsPage.action= "/b2c/IntHotelOption.html";
	   	}
	   	window.document.flightsPage.submit();
	}
	
	
	
	
	
	
	
	

//============================================================= 
//  Handling Cookies   Mehul 
//============================================================= 
//=============================================================
//  Setting Cookies and Getting Cookies 
//  For Flight Only
//  Source ,Destination , Depart Date
//  Regular expressions
//=============================================================
	// This is used to detect plus sign
	var replus = /\+/;
	// This is used to detect  blank
	var reblank = /\s/;
	// This is used to detect field separator
	var resep = /\<|>/;


//=============================================================
// PlusToBlank(data)
// converts plus (+) signs to blanks
//=============================================================
function PlusToBlank(datain) {
    var dataout = datain;
    var i = 0;
    while (i!=-1) {
           i = dataout.search(replus);
           if (i!=-1) {
               dataout =dataout.replace(replus, " ");
               }
    }
   return dataout;
}
/*============================================================
  BlankToPlus(data)
  converts blanks to plus (+) signs
============================================================*/
function BlankToPlus(datain) {
    var dataout = datain; 
    var i = 0;
    while (i!=-1) {
           i = dataout.search(reblank);
           if (i!=-1) {
               dataout =dataout.replace(reblank, "+");
               }
    }
   return dataout
}
/*============================================================
  Creates a cookie. Expiration date is optional
============================================================*/
function crtCookie(name, value, myPath, expire) {

	var OldCookies,i,x,y,Allcookies=document.cookie.split(";");
	for (i=0;i<Allcookies.length;i++)
	{
	  x=Allcookies[i].substr(0,Allcookies[i].indexOf("="));
	  y=Allcookies[i].substr(Allcookies[i].indexOf("=")+1);
	  x=x.replace(/^\s+|\s+$/g,"");
	  if (x==name)
	    {
	    var z = unescape(y);
	    OldCookies = z.substr(0,z.length);//-9);
	    
	    }
	}
	
	if(OldCookies!= "undefined" && OldCookies != undefined)
	{
		var oldc = OldCookies.split("#");
		OldCookies  = "";
		for (s=0;s < oldc.length;s++)
		{
			if(s > 1)
				break;
			else
			{
				
				if(s >0)
				{
					OldCookies= OldCookies + "#";
				}
				OldCookies= OldCookies + oldc[s];
			}
		}
		value = value+"#"+OldCookies;
	}
	
   document.cookie = name + "=" + escape(value)
   + ((myPath == null) ? "" : ("; path=" + myPath))
   + ((expire == null) ? "" : ("; expires=" + expire.toGMTString()));
}
 
//==========================================================
// Creates cookie "cookie1"
//==========================================================
function crtMyCookie(myCookieData) {
   var today = new Date();
   var expires = new Date();
             //remove previous cookie
    //expires.setTime(today.getTime() - 1000*60*60*24*365);
    //crtCookie("cookie1", myCookieData, "/", expires);
             //set new cookie
   expires.setTime(today.getTime() + 1000*60*60*24*365);
   crtCookie("cookie1", myCookieData, "/", expires);
}

//==========================================================
// Get a cookie of a given name
// If found, returns the cookie value as a string
//==========================================================
function getCookie(Name) {
   var search = Name + "=";
   
   if (document.cookie.length > 0) { // if there are any cookies
      offset = document.cookie.indexOf(search)
      if (offset != -1) { // if cookie exists
         offset += search.length;
         // set index of beginning of value
         end = document.cookie.indexOf(";", offset);
         // set index of end of cookie value
         if (end == -1)
            end = document.cookie.length;
         //alert("Result Of Cookies - "+unescape(document.cookie.substring(offset, end)));   
         return unescape(document.cookie.substring(offset, end));
      }
   }
}
//==========================================================
// getMyCookie()
// returns the "cookie1" and Other cookie value or null
//==========================================================
function getMyCookie() {

   var cookieVal = getCookie("cookie1");
   if (cookieVal != null) {
         cookieVal=PlusToBlank(cookieVal);
      }
      
   return cookieVal;
}
function getMyCookie2(cookie) {

   var cookieVal = getCookie(cookie);
   if (cookieVal != null) {
         cookieVal=PlusToBlank(cookieVal);
      }
   return cookieVal;
}
//==========================================================
// Feed  Form()
// copies data from "cookie1" cookie
// into input fields of form Form()
//==========================================================

function feedMyForm() 
{  

   var i,j,splitedCookies;
   var flightInfoCookies = document.getElementById("flightInfoCookies");
   
   var allCookiesFlight  = getMyCookie();
   var MainCoockies      = new Array(3);
   
   
   if(allCookiesFlight == undefined)
   {
   		
   		document.getElementById("recentSearchMainBox").style.visibility="hidden";
		document.getElementById("recentSearchMainBox").style.display="none";
   		
   		
   	//	document.getElementById("serch_tbl").innerHTML ="<table width='407px' cellspacing='5' cellpadding='0' border='0'><tr valign='top'><td><strong class='az_col_blue'></strong><br /><br /></a></td><td><strong class='az_col_blue'></strong><br /><br /></a></td><td><strong class='az_col_blue'></strong><br /><br /></a></td></tr></table>";
   }
   else
   {
   
   		
   		var lenIndex=0;
   		
   		
   		
	   splitedCookies    = allCookiesFlight.split("#");
	   if(!allCookiesFlight=="")
	   	splitedCookies    = allCookiesFlight.split("#");
	   var LengArr           = splitedCookies.length ;
	   
	    
	   for(i=0;i<LengArr;i++)
	   {
	   
			   if(i>2)break;
		       var myData = splitedCookies[i];
	 	       if (myData.substring(0,9) == "undefined" | myData == null)
	 	       { 
		       		 return false;
	      	   }else{
			        var Type,URLdata,TDdata
	
			        if (myData == null)                         return false;
			        if (myData.substring(0,9) == "undefined")   return false;
			       
			        var l= myData.length;
			        var d= myData.search(resep);
			        if (d !== -1)
			        {
					   Type    = myData.substring(0,d);
				       myData  = myData.substring(d+3,l);
				       // alert(i+" "+"Data In Feed My Form :- "+Type);
			        }
	
			       	l= myData.length;
			       	d= myData.search(resep);
			       	if (d !== -1) {
				       URLdata =	myData.substring(0,d);
				       myData  = myData.substring(d+3,l);
				       //alert(i+" "+"Data In Feed My Form :- "+URLdata);
				    }
	
			       	l= myData.length;
			       	d= myData.search(resep);
				   	if (d !== -1) {
				       TDdata  =  myData.substring(0,d);
				       myData  = myData.substring(d+3,l); 
				        //alert(i+" "+"Data In Feed My Form :- "+TDdata);
				   	} 
								 
			 	/*
	                var Cookie = new Array(4);
	                Cookie[0]  = Type;
	                Cookie[1]  = URLdata;
	                Cookie[2]  = TDdata;
	                Cookie[3]  = "@";
			        MainCoockies[i] = Cookie;
			      */  
			        
			          // Specialy For Check Date * Date Should Not Less then Today Date
				    var deff = mydate(TDdata);
			        
                    if(deff>0)
                    {
		                var Cookie = new Array(4);
		                Cookie[0]  = Type;
		                Cookie[1]  = URLdata;
		                Cookie[2]  = TDdata;
		                Cookie[3]  = "@";
		        		MainCoockies[lenIndex] = Cookie;
		        		lenIndex++;
	        		} 
	               
			        
			        
	               
	          }
						 
		}
		
		
		
		
		document.getElementById("AllCookiesValue").value=MainCoockies;
	 	
	 	var searchopt = "";
	 	var searchString = "";
	 	
		for(j=0;j<MainCoockies.length;j++)
	 	{
	 			
	 	         if(j>2)break;
	 	        
	 	       // alert("j " + j + "," + searchString);
	 	        
	 	         var list     = MainCoockies[j];
	 	        //alert("list " + list);
	 	        
	 	         if(list != undefined)
	 	         {
	 	         
		 	         var TD        = list[2].split(",");
		 	         //	alert("vimal Lad " + TD);
		 	      	 var list_1 = list[1].split("&");  
		 	          
		 	         
		 	         if(list[0]=='domestic')
		 	         {
		 	         	//alert(list_1[12]); 
		 	         	searchopt = "Flights";
		 	         }
		 	         else if(list[0]=='car')
					 {
					 	searchopt = "Cars";
					 	
					 	
					 	
					 	
					 }else if(list[0]=='international')
					 {
					 	
					 	if(list_1[13] == "specialFare")
					 		searchopt = "Round Spl Fare";
					 	else
					 		searchopt = "Int Flight";
					 	
					 	
				 	}else if(list[0]=='hotel')
					  {
					  	searchopt = "Hotels";
				 	         
					  }
					  
					    // Changes For MouseOver Event.
					    
					  if( TD.length > 3)
					  { 
						    
						  var l1 = TD[3].indexOf("(");
						  var l2 = TD[4].indexOf("(");
						  
						  var t1 = TD[3].substring(0,l1-1);
						  var t2 = TD[4].substring(0,l2-1);
					  }
					  else
					  {
					  	var l1 = TD[1];
					  var l2 = TD[2];
					  }
					  if(searchopt == "Hotels" || searchopt == "Cars")
					  	searchString +='<td><a href="#" onclick=CookieNo('+j+')><strong class="az_col_blue">'+searchopt+'</strong><br />'+TD[0]+ "<br/>" + TD[1]+"<br />"+ TD[2]+"</a></td>";
					  else if(searchopt == "Flights")
					  {
					  	if(list_1[12] == "true")
					  	{
					  	
					  	    var text = new Array(searchopt,t1,t2,TD[2],list_1[12]);
					  	  	searchString +="<td><a href=\"#\" onmouseout=hideddrivetip() onclick=CookieNo('"+j+"')><strong class=\"az_col_blue\">"+searchopt+"</strong><br />"+TD[0]+ "-" + TD[1]+"<br />"+ TD[2]+"</a></td>";
					  	}
					  	else
					  	{
					  	 	var text = new Array(searchopt,t1,t2,TD[2],list_1[12],list_1[4]);
					  		searchString +='<td><a href="#" onmouseout=hideddrivetip() onclick=CookieNo('+j+')><strong class="az_col_blue">'+searchopt+'</strong><br />'+TD[0]+ "-" + TD[1]+ "-" + TD[0]+"<br />"+ list_1[3]+"<br/>"+list_1[4]+"</a></td>";
					  	}
					  }
					  else
					  {
					  	var text = new Array(searchopt,TD[0],TD[1],TD[2]);	
					  	searchString +='<td><a href="#" onmouseout=hideddrivetip() onclick=CookieNo('+j+')><strong class="az_col_blue">'+searchopt+'</strong><br />'+TD[0]+ "-" + TD[1]+"<br />"+ TD[2]+"</a></td>";
					  }
				  	}
				  	else
				  	{
				  		break;
				  	}
			}
			//alert(searchString);
			if(MainCoockies.length>0)
			{
				
				if(MainCoockies.length < 3)
				{
					if(MainCoockies.length == 1)
					{
						searchString +='<td><strong class="az_col_blue"></strong><br /><br /></a></td>';
						searchString +='<td><strong class="az_col_blue"></strong><br /><br /></a></td>';
					}
					else if (MainCoockies.length == 2)
					{
						searchString +='<td><strong class="az_col_blue"></strong><br /><br /></a></td>';
					}
				}
				
				
				document.getElementById("serch_tbl").innerHTML ="<table width='427px' cellspacing='5' cellpadding='0' border='0'><tr valign='top'>"+searchString+"</tr></table>";
		 	   
		 	   
		 	   	document.getElementById("recentSearchMainBox").style.visibility="";
				document.getElementById("recentSearchMainBox").style.display="";
   			}
	 	   
		}
		
}
function CookieNo(i)
{
	var j; 
	  var MainCoockies = document.getElementById("AllCookiesValue").value;
	  var my           = MainCoockies.split("@");
	  var list = my[i].split(",");
	  
	  
	  if(list[0]=='domestic' || list[1]=='domestic')
 	  {
		        
		if(list[0]=='domestic'){
			var list2 = list[1].split("&");
		}
		else
		{
		var list2 = list[2].split("&");
		}
		document.flightsPage.partnerid.value        = list2[0];
		document.flightsPage.from_location.value    = list2[1];
		document.flightsPage.to_location.value      = list2[2];
		document.flightsPage.depart_date.value      = list2[3];
		document.flightsPage.return_date.value      = list2[4];
		document.flightsPage.no_adult.value         = list2[5];
		document.flightsPage.no_child.value         = list2[6];
		document.flightsPage.no_infant.value        = list2[7];
		document.flightsPage.cabin_type.value       = list2[8];
		document.flightsPage.prefAirlineSelected.value = list2[10]; 
		document.flightsPage.one_way.value        = list2[12];
		document.getElementById("one_way").value = list2[12];
		document.getElementById("searchType").value ="domestic";
		document.flightsPage.action="/b2c/search-Progress.html";
		document.flightsPage.submit();		         	
	}
	
	
	if(list[0]=='car' || list[1]=='car')
	{
		if(list[0]=='car'){  	        
			var list2 = list[1].split("&");
		}
		else
		{
			var list2 = list[2].split("&");
		}
		document.flightsPage.partnerid.value        = list2[0];
		document.flightsPage.citycar.value          = list2[1];
		document.flightsPage.ttimecar.value         = list2[2];
		document.flightsPage.valdatecar.value       = list2[3];
		document.flightsPage.valdatetocar.value      = list2[4];
		
		document.flightsPage.action="http://www.travlogy.com/carhire/SelectCAR.do";
		document.flightsPage.submit();
	}	  	  
	
	if(list[0]=='international' || list[1]=='international')
	{
		if(list[0]=='international')
		{  	        
			var list2 = list[1].split("&");
		}else{
			var list2 = list[2].split("&");
		}
		
		document.flightsPage.partnerid.value        = list2[0];
		
		
		//var depart = list2[1].replace(",","^^");
		//var arr    = list2[2].replace(",","^^");
		var depart = list2[1].replace("^^",",");
		var arr    = list2[2].replace("^^",",");
		
		
		document.flightsPage.from_location.value    = depart;
		document.flightsPage.to_location.value      = arr;
		document.flightsPage.depart_date.value      = list2[3];
		document.flightsPage.return_date.value      = list2[4];
		document.flightsPage.no_adult_intl.value         = list2[5];
		document.flightsPage.no_child_intl.value         = list2[6];
		document.flightsPage.no_infant_intl.value        = list2[7];
		document.flightsPage.cabin_type_intl.value       = list2[8];
		document.flightsPage.airline_intl.value = list2[10]; 
		document.flightsPage.one_way_intl.value        = list2[12];
		document.getElementById("one_way_intl").value = list2[12];
		document.getElementById("searchType").value ="international";
		document.flightsPage.roundtripfare.value        = list2[13];
		document.flightsPage.action="/b2c/IntlFlightSearchProgress.html";
		document.flightsPage.submit();
	}     
	      	  
	if(list[0]=='hotel' || list[1]=='hotel')
	{
	
		if(list[0]=='hotel')
		{  	        
			var list2 = list[1].split("&");
		}else{
			var list2 = list[2].split("&");
		}
		
		document.flightsPage.partnerid.value        = list2[0];
		document.flightsPage.cityName.value          = list2[1];
		document.flightsPage.check_Inhotel.value         = list2[2];
		document.flightsPage.check_Outhotel.value       = list2[3];
		
		document.flightsPage.strcity.value =list2[1];
		document.flightsPage.depart1.value =list2[2];
		document.flightsPage.return1.value =list2[3];
		document.getElementById("citySearch").value = list2[1];
		document.getElementById("strcity").value = list2[1];
		document.getElementById("depart1").value=list2[2];
		document.getElementById("return1").value=list2[3];
		document.flightsPage.hotelPreference.value ="0";
		document.getElementById("hotelPreference").value = "0";
		
		
		document.flightsPage.login_type.value ="1";
		document.getElementById("login_type").value = "1";
		
		
		
		document.flightsPage.no_ofrooms.value            = list2[4];
		
		
		if(list2[4] ==1)
		{
			document.flightsPage.str_AdultsRoom1.value         = list2[5];
			document.flightsPage.str_ChildrenRoom1.value       = list2[6];
			document.flightsPage.str_AgeChild1Room1.value      = list2[7];
			document.flightsPage.str_AgeChild2Room1.value      = list2[8];
			
			
			document.flightsPage.str_AdultsRoom2.value         = "-1";
			document.flightsPage.str_ChildrenRoom2.value       = "-1";
			document.flightsPage.str_AgeChild1Room2.value      = "-1";
			document.flightsPage.str_AgeChild2Room2.value      = "-1";
			
			document.flightsPage.str_AdultsRoom3.value         = "-1";
			document.flightsPage.str_ChildrenRoom3.value       = "-1";
			document.flightsPage.str_AgeChild1Room3.value      = "-1";
			document.flightsPage.str_AgeChild2Room3.value      = "-1";
			
			document.flightsPage.str_AdultsRoom4.value         = "-1";
			document.flightsPage.str_ChildrenRoom4.value       = "-1";
			document.flightsPage.str_AgeChild1Room4.value      = "-1";
			document.flightsPage.str_AgeChild2Room4.value      = "-1";
		}
		else if(list2[4] ==2)
		{
			document.flightsPage.str_AdultsRoom1.value         = list2[5];
			document.flightsPage.str_ChildrenRoom1.value       = list2[6];
			document.flightsPage.str_AgeChild1Room1.value      = list2[7];
			document.flightsPage.str_AgeChild2Room1.value      = list2[8];
			
			
			document.flightsPage.str_AdultsRoom2.value         = list2[9];
			document.flightsPage.str_ChildrenRoom2.value       = list2[10];
			document.flightsPage.str_AgeChild1Room2.value      = list2[11];
			document.flightsPage.str_AgeChild2Room2.value      = list2[12];
			
			document.flightsPage.str_AdultsRoom3.value         = "-1";
			document.flightsPage.str_ChildrenRoom3.value       = "-1";
			document.flightsPage.str_AgeChild1Room3.value      = "-1";
			document.flightsPage.str_AgeChild2Room3.value      = "-1";
			
			document.flightsPage.str_AdultsRoom4.value         = "-1";
			document.flightsPage.str_ChildrenRoom4.value       = "-1";
			document.flightsPage.str_AgeChild1Room4.value      = "-1";
			document.flightsPage.str_AgeChild2Room4.value      = "-1";
		}
		else if(list2[4] ==3)
		{
			document.flightsPage.str_AdultsRoom1.value         = list2[5];
			document.flightsPage.str_ChildrenRoom1.value       = list2[6];
			document.flightsPage.str_AgeChild1Room1.value      = list2[7];
			document.flightsPage.str_AgeChild2Room1.value      = list2[8];
			
			
			document.flightsPage.str_AdultsRoom2.value         = list2[9];
			document.flightsPage.str_ChildrenRoom2.value       = list2[10];
			document.flightsPage.str_AgeChild1Room2.value      = list2[11];
			document.flightsPage.str_AgeChild2Room2.value      = list2[12];
			
			document.flightsPage.str_AdultsRoom3.value         = list2[12];
			document.flightsPage.str_ChildrenRoom3.value       = list2[14];
			document.flightsPage.str_AgeChild1Room3.value      = list2[15];
			document.flightsPage.str_AgeChild2Room3.value      = list2[16];
			
			document.flightsPage.str_AdultsRoom4.value         = "-1";
			document.flightsPage.str_ChildrenRoom4.value       = "-1";
			document.flightsPage.str_AgeChild1Room4.value      = "-1";
			document.flightsPage.str_AgeChild2Room4.value      = "-1";
		}
		else if(list2[4] ==4)
		{
			document.flightsPage.str_AdultsRoom1.value         = list2[5];
			document.flightsPage.str_ChildrenRoom1.value       = list2[6];
			document.flightsPage.str_AgeChild1Room1.value      = list2[7];
			document.flightsPage.str_AgeChild2Room1.value      = list2[8];
			
			
			document.flightsPage.str_AdultsRoom2.value         = list2[9];
			document.flightsPage.str_ChildrenRoom2.value       = list2[10];
			document.flightsPage.str_AgeChild1Room2.value      = list2[11];
			document.flightsPage.str_AgeChild2Room2.value      = list2[12];
			
		
			document.flightsPage.str_AdultsRoom3.value         = list2[12];
			document.flightsPage.str_ChildrenRoom3.value       = list2[14];
			document.flightsPage.str_AgeChild1Room3.value      = list2[15];
			document.flightsPage.str_AgeChild2Room3.value      = list2[16];
			
			
			
			document.flightsPage.str_AdultsRoom4.value         = list2[17];
			document.flightsPage.str_ChildrenRoom4.value       = list2[18];
			document.flightsPage.str_AgeChild1Room4.value      = list2[19];
			document.flightsPage.str_AgeChild2Room4.value      = list2[20];
		}
		
			
		//document.flightsPage.action="http://www.travlogy.com/hotel/DomesticHotelsSearchProgress.html";
		//document.flightsPage.submit();
	}	 
	      	  
 
}

//=====================================================================
//  HandleCookies 
// -creates cookie "cookie1"
// .data fields are separated by "<|>"
// .imbedded blanks are converted to +
// 
//=====================================================================
function HandleCookies(type,TDvar,htmlfordom){
	   var separator = "<|>"
	   
	   
	   cookieData= type + separator + TDvar + separator + htmlfordom + separator;
	   cookieData= BlankToPlus(cookieData);
	   crtMyCookie(cookieData);
	   
	
}

var expiredays=365;
function getCookieDomestic(c_name)
	{
		if (document.cookie.length>0)
 			{
  				c_start=document.cookie.indexOf(c_name + "=");
 				if (c_start!=-1)
    				{
    					c_start=c_start + c_name.length+1;
    					c_end=document.cookie.indexOf(";",c_start);
    					if (c_end==-1) c_end=document.cookie.length;
    					return unescape(document.cookie.substring(c_start,c_end));
    				}
  			}
	    return "";
}
function setCookieDomestic(c_name,value)
{
		var exdate=new Date();
		exdate.setDate(exdate.getDate()+expiredays);
		document.cookie=c_name+ "=" +escape(value)+
		((expiredays==null) ? "" : ";expires="+exdate.toGMTString());
}

var expiredays=365;
function getCookieDomestic(c_name)
	{
		if (document.cookie.length>0)
 			{
  				c_start=document.cookie.indexOf(c_name + "=");
 				if (c_start!=-1)
    				{
    					c_start=c_start + c_name.length+1;
    					c_end=document.cookie.indexOf(";",c_start);
    					if (c_end==-1) c_end=document.cookie.length;
    					return unescape(document.cookie.substring(c_start,c_end));
    				}
  			}
	    return "";
}
function setCookieDomestic(c_name,value)
{
		var exdate=new Date();
		exdate.setDate(exdate.getDate()+expiredays);
		document.cookie=c_name+ "=" +escape(value)+
		((expiredays==null) ? "" : ";expires="+exdate.toGMTString());
}


 
function mydatesecond(list){

	       var ChkInDate = list.split("-");
	       var months    = new Array("Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec");
	       
	       var ddIn      = ChkInDate[0];
		   var yyIn      = ChkInDate[2];
		   var mmIn      = "";
		   for(i=0; i<months.length; i++){
				if(ChkInDate[1] == months[i]){
					mmIn = i;
					break;
				}
		   }
		   
		   var DateIn = new Date(yyIn,mmIn,ddIn,"23","59","59");
		   var NOW    = new Date();
		   diffr  = DateIn.getTime()-NOW.getTime();
				
		   var month1 = NOW.getMonth();  
		   var date2  = NOW.getDate(); 
		   var year3  = NOW.getFullYear(); 
		   var monthNow; 
		    
		   for(i=0; i<months.length; i++){
				if(month1 == i)
				{
					monthNow = months[i];
					break;
				}
			}
		   var newNow =  date2+"-"+monthNow+"-"+year3; 
		   var ret = diffr+"VAR"+newNow;
		   return ret; 

}
function mydate(TDdata){

			var new1 = TDdata.split(",");
   	        var months    = new Array("Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec");
	        var ChkInDate = new1[2].split("-");
	        var ddIn      = ChkInDate[0];
		    var yyIn      = ChkInDate[2];
		    var mmIn      = "";
		    
			
		    for(i=0; i<months.length; i++){
				if(ChkInDate[1] == months[i]){
					mmIn = i;
					break;
				}
		    }
		    
		    var DateIn = new Date(yyIn,mmIn,ddIn,"23","59","59");
		    var NOW    = new Date();
		    var diffr  = DateIn.getTime()-NOW.getTime();
			return diffr;
} 

 //===================================================================== 
//  End Cookies  End By Mehul 
//=====================================================================
	
	
	
	
