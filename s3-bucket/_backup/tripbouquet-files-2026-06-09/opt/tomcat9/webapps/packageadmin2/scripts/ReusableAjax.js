// Coded By Mahendra Prajapati
// Date : 04/May/2013
//******************* NEW PAGER SCRIPT STARTS HERE ********************************* //
function Pager(tableName, itemsPerPage) 
{
    this.tableName = tableName;
    this.itemsPerPage = itemsPerPage;
    this.currentPage = 1;
    this.pages = 0;
    this.inited = false;
   	var total_records = 0;
    this.showRecords = function(from, to) 
    {
        var rows = document.getElementById(tableName).rows;
        for (var i = 1; i < rows.length; i++) 
        {
            if (i < from || i > to) 
                rows[i].style.display = 'none';
            else
                rows[i].style.display = '';
        }
    }
   
    this.showPage = function(pageNumber) 
    {
     	if (! this.inited) 
     	{
      		alert("not inited");
      		return;
    	}
        //document.getElementById('pg_'+this.currentPage).className = 'pg-normal';
       	
        this.currentPage = pageNumber;
        //var newPageAnchor = document.getElementById('pg'+this.currentPage);
        //newPageAnchor.className = 'pg-selected';
       
        var from = (pageNumber - 1) * itemsPerPage + 1;
        var to = from + itemsPerPage - 1;
        this.showRecords(from, to);
    }  
   
    this.prev = function() 
    {
    	document.getElementById('prev').className = 'pg-selected';
    	document.getElementById('first').className = 'pg-normal';
    	document.getElementById('last').className = 'pg-normal';
    	document.getElementById('next').className = 'pg-normal';
       	
        if (this.currentPage > 1)
        {
            this.showPage(this.currentPage - 1);
            //document.getElementById('next').setAttribute('onclick','pager.next()');
        }
        else
        {
        	document.getElementById('prev').className = 'pg-idle';
        	//document.getElementById('prev').setAttribute('onclick','');
        }
    }
   
    this.next = function() 
    {
    	document.getElementById('prev').className = 'pg-normal';
    	document.getElementById('first').className = 'pg-normal';
    	document.getElementById('last').className = 'pg-normal';
    	document.getElementById('next').className = 'pg-selected';
    	
        if (this.currentPage < this.pages) 
        {
            this.showPage(this.currentPage + 1);
            //document.getElementById('prev').setAttribute('onclick','pager.prev()');
            //document.getElementById('first').setAttribute('onclick','pager.first()');
            //document.getElementById('next').setAttribute('onclick','pager.next()');
        }
        else
        {
        	document.getElementById('next').className = 'pg-idle';
        	//document.getElementById('next').setAttribute('onclick','');
        }
    }  
    this.first = function() 
    {
    	document.getElementById('prev').className = 'pg-idle';
    	document.getElementById('last').className = 'pg-normal';
    	document.getElementById('next').className = 'pg-normal';
    	document.getElementById('first').className = 'pg-idle';
    	
    	//document.getElementById('prev').setAttribute('onclick','');
    	
    	if (this.currentPage > 1)
        	this.showRecords(1, this.itemsPerPage);
        else
        {
        	document.getElementById('first').className = 'pg-idle';
        	//document.getElementById('first').setAttribute('onclick','');
        }	
    }                         
   	this.last = function() 
    {
    	document.getElementById('prev').className = 'pg-normal';
    	document.getElementById('first').className = 'pg-normal';
    	document.getElementById('last').className = 'pg-idle';
    	document.getElementById('next').className = 'pg-idle';
    	//document.getElementById('next').setAttribute('onclick','');
    	this.showPage(this.pages);
        /*
        var rows = document.getElementById(tableName).rows;
    	var last_count = 0;
    	last_count = (rows.length-this.itemsPerPage);
        for (var i = 1; i < rows.length; i++) 
        {
            if (i < last_count || i > rows.length) 
                rows[i].style.display = 'none';
            else
                rows[i].style.display = '';
        }*/
    }
    this.init = function() 
    {
        var rows = document.getElementById(tableName).rows;
        var records = (rows.length - 1);
        this.pages = Math.ceil(records / itemsPerPage);
        this.inited = true;
    }

   	this.showPageNav = function(pagerName, positionId) 
   	{
    	if (! this.inited) 
    	{
      		alert("not inited");
      	return;
     	}
     	var element = document.getElementById(positionId);
     	var pagerHtml = '<span onclick="'+pagerName+'.first();" id="first" class="pg-idle"> First </span>&nbsp;';
        pagerHtml += '<span onclick="' + pagerName + '.prev();" id="prev" class="pg-idle"> Prev </span> &nbsp;';
        
        for (var page = 1; page <= this.pages; page++)
        	pagerHtml += '<span id="pg_' + page + '"></span> ';
        	
        pagerHtml += '<span onclick="'+pagerName+'.next();" id="next" class="pg-normal"> Next </span>&nbsp;';           
        pagerHtml += '<span onclick="'+pagerName+'.last();" id="last" class="pg-normal"> Last </span>&nbsp;';
        
        element.innerHTML = pagerHtml;
    }
}
//******************* NEW PAGER SCRIPT ENDS HERE ********************************* //}
//******************* PAGER SCRIPT STARTS HERE ********************************* //
/*function Pager(tableName, itemsPerPage) 
{
    this.tableName = tableName;
    this.itemsPerPage = itemsPerPage;
    this.currentPage = 1;
    this.pages = 0;
    this.inited = false;
   
    this.showRecords = function(from, to) 
    {
        var rows = $(tableName).rows;
        
        for (var i = 1; i < rows.length; i++) 
        {
            if (i < from || i > to) 
                rows[i].style.display = 'none';
            else
                rows[i].style.display = '';
        }
    }
   
    this.showPage = function(pageNumber) 
    {
     	if (! this.inited) 
     	{
      		alert("not inited");
      		return;
    	}
        $('pg'+this.currentPage).className = 'pg-normal';
       	
        this.currentPage = pageNumber;
        var newPageAnchor = $('pg'+this.currentPage);
        newPageAnchor.className = 'pg-selected';
       
        var from = (pageNumber - 1) * itemsPerPage + 1;
        var to = from + itemsPerPage - 1;
        this.showRecords(from, to);
    }  
   
    this.prev = function() {
        if (this.currentPage > 1)
            this.showPage(this.currentPage - 1);
    }
   
    this.next = function() 
    {
        if (this.currentPage < this.pages) 
        {
            this.showPage(this.currentPage + 1);
        }
    }                       
   
    this.init = function() 
    {
        var rows = $(tableName).rows;
        var records = (rows.length - 1);
        this.pages = Math.ceil(records / itemsPerPage);
        this.inited = true;
    }

   	this.showPageNav = function(pagerName, positionId) 
   	{
    	if (! this.inited) 
    	{
      		alert("not inited");
      	return;
     	}
     	var element = $(positionId);
     	var pagerHtml = '<span onclick="' + pagerName + '.prev();" class="pg-normal"> &#171 Prev </span> &nbsp;';
        
        for (var page = 1; page <= this.pages; page++)
        pagerHtml += '<span id="pg' + page + '" class="pg-normal" onclick="' + pagerName + '.showPage(' + page + ');">' + page + '</span> ';
        pagerHtml += '<span onclick="'+pagerName+'.next();" class="pg-normal"> Next &#187;</span>';           
        
        element.innerHTML = pagerHtml;
    }
}*/
//******************* PAGER SCRIPT ENDS HERE ********************************* //}
var xmlHttp = GetXmlHttpObject();
function GetXmlHttpObject()
{
	try
	{
		if(window.XMLHttpRequest)
		{
			//For Firefox, Safari, Opera
			xmlHttp = new XMLHttpRequest();
		}
		else if(window.ActiveXObject)
		{
			//For IE 5+
			xmlHttp = new ActiveXObject("Microsoft.XMLHTTP");
		}
		else
		{
			//Error for an old browser
			alert('Your browser is not IE 5 or higher, or Firefox or Safari or Opera');
		}
	}
	catch (e)
	{
		//Internet Explorer
		try
		{
			xmlHttp=new ActiveXObject("Msxml2.XMLHTTP");
		}
		catch (e)
		{
			xmlHttp=new ActiveXObject("Microsoft.XMLHTTP");
		}
	}
return xmlHttp;	
}
/*function funUpdateAccPackNo()
{
	var accPackNo = $("accPackNo").value;
 	var RequestId = $("requestID").value;
 
	if(accPackNo != "")
	{
		if (ValidateAlphanumeric(accPackNo) == false)
	   	{
 			alert('Accounting Package Number must be AlphaNumeric');
 			$("accPackNo").focus();
 		}
 		else
 		{
			var xmlHttp = GetXmlHttpObject();
			var url="UpdateDepReqDetails.do?accPackNo="+accPackNo+"&RequestId="+RequestId;
			xmlHttp.onreadystatechange=function()
			{
				if (xmlHttp.readyState==4)
				{
					var showdata = xmlHttp.responseText ;
					if (showdata.match(/true/))
						alert("Accounting Package No has been updated");
					else
						alert("DATABASE ERROR..Please try again later.");
				}
			}
			xmlHttp.open("GET",url,true);
			xmlHttp.send(null);
		}
	}
	else
	{
		alert("Please Enter Accounting Package Number ");
	}		
	
}*/


function funCancelCarrierDetails(index)
{
	$('tollfree'+index).disabled=true;
	$('website'+index).disabled=true;
	$('baggage'+index).disabled=true;
	$('carrierDesc'+index).disabled=true;
	$('activeFlag'+index).disabled=true;
	$('webservice'+index).disabled=true;
	$('updateID'+index).style.display = 'none';
	$('cancelID'+index).style.display = 'none';
	$('loader'+index).style.display = "none";
	$('editID'+index).style.display = '';
}
function funEditCarrierDetails(index)
{
	$('tollfree'+index).disabled=false;
	$('website'+index).disabled=false;
	$('baggage'+index).disabled=false;
	$('carrierDesc'+index).disabled=false;
	$('activeFlag'+index).disabled=false;
	$('updateID'+index).style.display = '';
	$('cancelID'+index).style.display = '';
	$('editID'+index).style.display = 'none';
}
function funEditOCTaxDetails(index)
{
	$('carrier'+index).disabled=false;
	$('validFrom'+index).disabled=false;
	$('validTo'+index).disabled=false;
	$('oc_tax'+index).disabled=false;
	$('classType'+index).disabled=false;
	$('editID'+index).style.display = 'none';
	$('updateID'+index).style.display = '';
}
function isCarrierNameExist(index,flag)
{
	var carrierName;
	if (flag == "add")
		carrierName =  $('carrierNameAdd').value; 
	
	if (carrierName != "" && flag == "add")
	{
		var url="getServerData.do?param=checkCarrNameExist&carrierName="+carrierName;
		xmlHttp.onreadystatechange=function()
		{
			if (xmlHttp.readyState==4)
			{
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					alert("Carrier Name ( "+carrierName+" ) already Exist");
					return false;
				}
				else if (showdata.match(/false/))
				{
					funAddUpdateCarrierDetails(index,flag);
				}
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
	else if (carrierName == "" && flag == "add")
	{
		alert("Please Enter Carrier Name !");
		return false;
	}	
	else if (flag == "update")
	{
		funAddUpdateCarrierDetails(index,flag);
	}
}
function funAddUpdateCarrierDetails(index,flag)
{
	var carrierName; 
	var carrierDesc; 
	var tollfree; 
	var website; 
	var baggage;
	var activeFlag;
	var webservice;
	var i = 1;
	var error = "";
	var returnFlag = false;
	var isExistFlag = false;
	if (flag == "add")
	{
		carrierName =  $('carrierNameAdd').value; 
		carrierDesc =  $('carrierDescAdd').value; 
		tollfree    =  $('tollfreeAdd').value; 
		website     =  $('websiteAdd').value; 
		baggage     =  $('baggageAdd').value; 
		activeFlag  =  $('activeFlagAdd').value;
		webservice  =  $('webserviceAdd').value;
		
		if (carrierDesc=="")
			error += "["+(i++)+"] Carrier Description \n";	

		if (error != "")
		{
			alert("Please check out below fields.\n"+error);
			returnFlag = false;
		}	
		else
		{
			returnFlag = true;
			var url="getServerData.do?flag="+flag+"&param=addCarrDetails&carrierName="+carrierName+"&carrierDesc="+carrierDesc+"&tollfree="+tollfree+"&website="+website+"&baggage="+baggage+"&activeFlag="+activeFlag+"&webservice="+webservice;
		}
	}
	else
	{
		carrierName =  $('carrierName'+index).value;
		carrierDesc =  $('carrierDesc'+index).value; 
		tollfree    =  $('tollfree'+index).value; 
		website     =  $('website'+index).value; 
		baggage     =  $('baggage'+index).value; 
		activeFlag  =  $('activeFlag'+index).value;
		webservice  =  $('webservice'+index).value;
		
		if (carrierDesc=="")
			error += "["+(i++)+"] Carrier Description \n";	

		if (error != "")
		{
			alert("Please check out below fields.\n"+error);
			returnFlag = false;
		}	
		else
		{
			returnFlag = true;
		}
	}
	
	if (flag == "add")
		var url="getServerData.do?flag="+flag+"&param=addCarrDetails&carrierName="+carrierName+"&carrierDesc="+carrierDesc+"&tollfree="+tollfree+"&website="+website+"&baggage="+baggage+"&activeFlag="+activeFlag+"&webservice="+webservice;		
	else	
		var url="getServerData.do?flag="+flag+"&param=updtCarrDetails&carrierName="+carrierName+"&carrierDesc="+carrierDesc+"&tollfree="+tollfree+"&website="+website+"&baggage="+baggage+"&activeFlag="+activeFlag+"&webservice="+webservice;

	if (returnFlag == true)		
	{
		xmlHttp.onreadystatechange=function()
		{
			if(xmlHttp.readyState < 4)
			{
				if (flag == "update")
				{
					$('loader'+index).style.display = "";
					$('updateID'+index).style.display = "none";
				}
			}
			else if (xmlHttp.readyState==4)
			{
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					if (flag == "update")
					{
						alert("Details updated for "+carrierName);
						$('tollfree'+index).disabled=true;
						$('website'+index).disabled=true;
						$('baggage'+index).disabled=true;
						$('carrierDesc'+index).disabled=true;
						$('activeFlag'+index).disabled=true;
						$('webservice'+index).disabled=true;
						$('updateID'+index).style.display = 'none';
						$('cancelID'+index).style.display = 'none';
						$('loader'+index).style.display = "none";
						$('editID'+index).style.display = '';
					}
					else
					{
						alert("Carrier Details Added");
						window.document.forms[0].action="CarrierDetailsAction.do";	
						window.document.forms[0].submit();
					}
				}	
				else
				{
					if (flag == "update")
						alert("Updatation failed for "+carrierName);
					else	
						alert("Addition Failed");
				}	
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
	else
		return false;
}
function funEditBankDetails(index)
{
	$('bankName'+index).disabled=false;
	$('bankBranch'+index).disabled=false;
	$('bankAddress'+index).disabled=false;
	
	$('accName'+index).disabled=false;
	$('accNo'+index).disabled=false;
	$('ifscCode'+index).disabled=false;
	$('activeInactive'+index).disabled=false;
	$('updateID'+index).style.display = '';
	$('editID'+index).style.display = 'none';
}



function funUpdateBankDetails(index,id,bankNameAdd,accName,accNo,ifscCode,activeflag,bankBranchAdd,bankAddressAdd)
{
	var i = 1;
	var error = "";
	
	if (bankNameAdd=="")
		error += "["+(i++)+"] Bank Name \n";
	if (bankBranchAdd=="")
		error += "["+(i++)+"] Bank Branch \n";
			
	if (accName=="")
		error += "["+(i++)+"] Account Name \n";	
	if (accNo=="")
		error += "["+(i++)+"] Account Number \n";
	if (ifscCode=="")
		error += "["+(i++)+"] IFSC Code \n";

	if (error != "")
	{
		alert("Please check out below fields.\n"+error);
		return false;
	}	
	else
	{	
		var url="getServerData.do?param=updtBankDetails&id="+id+"&bankNameAdd="+bankNameAdd+"&accName="+accName+"&accNo="+accNo+"&ifscCode="+ifscCode+"&activeFlag="+activeflag+"&bankBranchAdd="+bankBranchAdd+"&bankAddressAdd="+bankAddressAdd;
		xmlHttp.onreadystatechange=function()
		{
			if(xmlHttp.readyState < 4)
			{
				$('loader'+index).style.display = "";
				$('updateID'+index).style.display = "none";
			}
			else if (xmlHttp.readyState==4)
			{
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					alert("Bank Details updated");
					$('bankName'+index).disabled=true;
					$('bankBranch'+index).disabled=true;
					$('bankAddress'+index).disabled=true;
					
					$('accName'+index).disabled=true;
					$('accNo'+index).disabled=true;
					$('ifscCode'+index).disabled=true;
					$('activeInactive'+index).disabled=true;
					$('updateID'+index).style.display = 'none';
					$('loader'+index).style.display = "none";
					$('editID'+index).style.display = '';
					window.document.forms[0].action="BankDetailsAction.do";	
					window.document.forms[0].submit();
				}	
				else
					alert("Updatation failed");
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
}
function funAddBankDetails()
{
	var bankNameAdd =  $('bankNameAdd').value;
	var bankBranchAdd =  $('bankBranchAdd').value;
	var bankAddressAdd = $('bankAddressAdd').value;
	
	var accName     =  $('accNameAdd').value;
	var accNo       =  $('accNoAdd').value;
	var ifscCode    =  $('ifscCodeAdd').value;
	var activeFlag  =  $('activeInactiveAdd').value;
	
	var i = 1;
	var error = "";
	
	if (bankNameAdd=="")
		error += "["+(i++)+"] Bank Name \n";
	if (bankBranchAdd=="")
		error += "["+(i++)+"] Bank Branch \n";	
	if (accName=="")
		error += "["+(i++)+"] Account Name \n";	
	if (accNo=="")
		error += "["+(i++)+"] Account Number \n";
	if (ifscCode=="")
		error += "["+(i++)+"] IFSC Code \n";

	if (error != "")
	{
		alert("Please check out below fields.\n"+error);
		return false;
	}	
	else
	{
		var url="getServerData.do?param=addBankDetails&bankNameAdd="+bankNameAdd+"&accName="+accName+"&accNo="+accNo+"&ifscCode="+ifscCode+"&activeFlag="+activeFlag+"&bankBranchAdd="+bankBranchAdd+"&bankAddressAdd="+bankAddressAdd;
		xmlHttp.onreadystatechange=function()
		{
			if(xmlHttp.readyState < 4)
			{
				$('addLink').style.display = "none";
				$('loaderImg').style.display = "";
			}
			else if (xmlHttp.readyState==4)
			{
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					alert("Bank Details Added");
					$('addLink').style.display = "";
					$('loaderImg').style.display = "none";
					window.document.forms[0].action="BankDetailsAction.do";	
					window.document.forms[0].submit();
				}	
				else
					alert("Addition failed");
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
}
function funActDeactBankDetails(id,flag)
{
	var r=confirm("Are you sure want to "+flag+" this record ?");
	if (r==true)
	{
		var url="getServerData.do?param=deactBankDetails&id="+id+"&flag="+flag;
		xmlHttp.onreadystatechange=function()
		{
			if (xmlHttp.readyState==4)
			{
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					if (flag == "deactive")
						alert("Bank Details Deactivated");
					else	
						alert("Bank Details Activated");
					window.document.forms[0].action="BankDetailsAction.do";	
					window.document.forms[0].submit();
				}	
				else
					alert("Deactivation failed");
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
	else
	{
		return false;
	} 
}
function updateuser(event)
{
	if (event == "DeleteUser")
	{
		var r=confirm("Are you sure want to delete this user ?");
		if (r==true)
		{
			document.getElementById('event').value = event;
			window.document.forms[0].action ="updateUserDtls.do";
			window.document.forms[0].submit();
		}
		else
			return false;
	}
	else if (event == "AddUser")
	{
		var first_name = $('first_name').value;
		var last_name = $('last_name').value;
		var user_pass = $('user_pass').value;
		
		var i = 1;
		var error = "";
	
		if (first_name == "")
			error += "["+(i++)+"] First Name Required \n";	
		
		if (last_name == "")
			error += "["+(i++)+"] Last Name Required \n";	
			
		if (user_pass == "")
			error += "["+(i++)+"] User Name Required \n";			
			
		if (error != "")
		{
			alert("Please check out below fields :\n\n"+error);
		}
		else
		{
			$('HDepartment').value = $('department').options[$('department').selectedIndex].text;
		
			document.getElementById('event').value = event;
			window.document.forms[0].action ="updateUserDtls.do";
			window.document.forms[0].submit();
		}
	}
	else if (event == "UpdateUser")
	{
		if ($('_user_pass') == "")
		{
			alert("Please enter Password !");
		}
		else
		{
			$('HDepartment').value = $('_department').options[$('_department').selectedIndex].text;
			document.getElementById('event').value = event;
			window.document.forms[0].action ="updateUserDtls.do";
			window.document.forms[0].submit();
		}
	}
	else
	{
		document.getElementById('event').value = event;
		window.document.forms[0].action ="updateUserDtls.do";
		window.document.forms[0].submit();
	}
	
}

function modifyuser(id,name)
{
	document.getElementById('user_id').value = id;
	document.getElementById('user_name').value = name;
	window.document.forms[0].action ="updateUserDtls.do";
	window.document.forms[0].submit();
}
function funAddUserDetails()
{
	var user_name    		=  $('user_name').value;
	var user_pass    		=  $('user_pass').value;
	var user_role    		=  $('user_role').value;
	var department   		=  $('department').value;
	var show_cancellation;
	
	if ($('is_canc_yes').checked)
		show_cancellation = 'Y';
	else
		show_cancellation = 'N';
		
	
	var show_refund;
	
	if ($('is_refund_yes').checked)
		show_refund = 'Y';
	else
		show_refund = 'N';
	
	var deposit_req;
	
	if ($('is_dep_yes').checked)
		deposit_req = 'Y';
	else
		deposit_req = 'N';
	
	var active;
	
	if ($('is_active_yes').checked)
		active = 'Y';
	else
		active = 'N';
	
	var url="getServerData.do?param=addUserDetails&user_name="+user_name+"&user_pass="+user_pass+"&user_role="+user_role+"&department="+department+"&show_cancellation="+show_cancellation+"&show_refund="+show_refund+"&deposit_req="+deposit_req+"&active="+active;
	
	xmlHttp.onreadystatechange=function()
	{
		if (xmlHttp.readyState==4)
		{
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				alert("User ("+user_name+") Added");
				//window.document.forms[0].action="BankDetailsAction.do";	
				//window.document.forms[0].submit();
			}	
			else
				alert("Addition failed");
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function getPartnerFromType()
{
	$('msg').style.display = "none";
	var belongs_to = $('partnerType').value;
	
	if (belongs_to == "safal")
		$('partnerID').disabled = true;
	else
		$('partnerID').disabled = false;	
		
	var url="getServerData.do"
	url=url+"?param=partners&belongs_to="+belongs_to;
	var partner = $('partnerID');
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			$('loading').style.display = "";
		}
		else if (xmlHttp.readyState==4)
		{
			$('loading').style.display = "none";
			var showdata = xmlHttp.responseXML ;
			var pLen = showdata.getElementsByTagName('PartnerID').length;
			if(pLen == 1)
	        {
	        	$('msg').style.display = "none";
	         	partner.options.length = 1;
	            partner.options[0].text = showdata.getElementsByTagName('PartnerName').item(0).firstChild.data;
	            partner.options[0].value = showdata.getElementsByTagName('PartnerID').item(0).firstChild.data;
	        }
	        else if(pLen > 1)
	        {
	        	$('msg').style.display = "none";
	        	partner.options.length = pLen;

	            for(var i=0;i<pLen;i++)
	            {
	            	partner.options[i].text = showdata.getElementsByTagName('PartnerName').item(i).firstChild.data;
	                partner.options[i].value = showdata.getElementsByTagName('PartnerID').item(i).firstChild.data;
	            }
			}
			else if(pLen == 0)
	        {
	         	partner.options.length = 1;
	            partner.options[0].text = "None";
	            partner.options[0].value = "0";
	            $('msg').style.display = "";
	        }
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}


function getPartnerFromTypes()
{

	//alert($('partnerType').value);
	var str = $('partnerType').value.split("|"); 

	//alert(str.length);
	var partner = $('userClass');
	

	var str_in = str[1].split(":"); 
   	if(str_in[0]=="NA")
   	{
   		partner.options.length = 1;
		partner.options[0].text = "Discount";
		partner.options[0].value = "0";
	}
	else
	{
		partner.options.length = str.length;
		
		for(var i=0;i<str.length;i++)
	    {
	    	if(i > 0)
	    	{
	    		var str_in = str[i].split(":"); 
		    	partner.options[i].text = str_in[0];
		        partner.options[i].value = str_in[1];
		    }
		    else
		    {
		    	partner.options[i].text = "Select Commission Category";
		        partner.options[i].value = "-";
		    }
		}
	}
}

function checkOCTaxExist()
{
	var tr_type = "";
	var carrier = $('carrier').value;
	var validFrom = $('validFrom').value;
	var validTo = $('validTo').value;
	var oc_tax = $('oc_tax').value;
	var classType = $('class').value;
	var type = $("tr_type").value;
	var partnerId = $("partnerType").value;
	var userClass = $("userClass").value;
	if(type == "I" || type == "S" )
	{
		carrier = $("icarrier").value;
	}
	
	if(partnerId == "-")
	{
		alert("Please Select Belongs To");
		$("partnerType").focus();
		return false;
	}
	if(userClass == "-")
	{
		alert("Please Select Agency Commission Category");
		$("userClass").focus();
		return false;
	}
	if(carrier == "-")
	{
		alert("Please select carrier");
		$("carrier").focus();
		return false;
	}
	
	if(oc_tax == "")
	{
		alert("Please Enter Value for octax");
		$("oc_tax").focus();
		return false;
	}
	
	if(isNaN(oc_tax))
	{
		alert("Please Enter Number Value for octax");
		$("oc_tax").focus();
		return false;
	}
	var partnerId = partnerId.substring(0,partnerId.indexOf(":"));
	//alert(partnerId);
	var numbers = /^[0-9]+$/;  
	if(type == "D")
		tr_type = 'D';
	else if(type == "S")
		tr_type = 'S';
	else	
		tr_type = 'I';
		
	if (type == "D" && carrier == "")	
	{
		alert("Please select atleast one Carrier !");
		return false;
	}	
	
	if (oc_tax != "")
	{
		if(!oc_tax.match(numbers)) 
		{
			alert("Please Enter Numerical Value only !");
			$('oc_tax').focus();
			return false;
		}
		else
		{
			var url="getServerData.do?param=checkOcTax&tr_type="+tr_type+"&carrier="+carrier+"&validFrom="+validFrom+"&validTo="+validTo+"&oc_tax="+oc_tax+"&class="+classType+"&partnerId="+partnerId+"&userClass="+userClass;
			xmlHttp.onreadystatechange=function()
			{
				if(xmlHttp.readyState < 4)
				{
					$('btnCreate').style.disabled = true;
					$('msg').style.display = "";
				}
				else if (xmlHttp.readyState==4)
				{
					$('btnCreate').style.disabled = false;
					$('msg').style.display = "none";
					
					var showdata = xmlHttp.responseText ;
					if (showdata.match(/true/))
					{
						alert("OC Tax entry already exists. Click on Search/Modify OC Tax to update the Tax Amount.");
						return false;
					}	
					else
					{
						funAddOCTax();
					}
				}
			}
			xmlHttp.open("GET",url,true);
			xmlHttp.send(null);
		}
	}
	else
	{
		alert("Please Enter OC Tax !");
	}
}

function funAddOCTax()
{
	$('msg').style.display = "none";
	var tr_type = "";
	var carrier = $('carrier').value;
	var validFrom = $('validFrom').value;
	var validTo = $('validTo').value;
	var oc_tax = $('oc_tax').value;
	var classType = $('class').value;
	var type = $("tr_type").value;
	var partnerId = $("partnerType").value;
	var userClass = $("userClass").value;
	if(type == "I" || type == "S" )
	{
		carrier = $("icarrier").value;
	}
	
	if(partnerId == "-")
	{
		alert("Please Select Belongs To");
		$("partnerType").focus();
		return false;
	}
	if(userClass == "-")
	{
		alert("Please Select Agency Commission Category");
		$("userClass").focus();
		return false;
	}
	if(carrier == "-")
	{
		alert("Please select carrier");
		$("carrier").focus();
		return false;
	}
	
	if(oc_tax == "")
	{
		alert("Please Enter Value for octax");
		$("oc_tax").focus();
		return false;
	}
	
	if(isNaN(oc_tax))
	{
		alert("Please Enter Number Value for octax");
		$("oc_tax").focus();
		return false;
	}
	var partnerId = partnerId.substring(0,partnerId.indexOf(":"));
	//alert(partnerId);
	var numbers = /^[0-9]+$/;  
	if(type == "D")
		tr_type = 'D';
	else if(type == "S")
		tr_type = 'S';
	else	
		tr_type = 'I';
		
	if (type == "D" && carrier == "")	
	{
		alert("Please select atleast one Carrier !");
		return false;
	}	
	
	if (oc_tax != "")
	{
		if(!oc_tax.match(numbers)) 
		{
			alert("Please Enter Numerical Value only !");
			$('oc_tax').focus();
			return false;
		}
		else
		{
			var url="getServerData.do?param=addOcTax&tr_type="+tr_type+"&carrier="+carrier+"&validFrom="+validFrom+"&validTo="+validTo+"&oc_tax="+oc_tax+"&class="+classType+"&partnerId="+partnerId+"&userClass="+userClass;
			xmlHttp.onreadystatechange=function()
			{
				if(xmlHttp.readyState < 4)
				{
					$('btnCreate').style.disabled = true;
					$('msg').style.display = "";
				}
				else if (xmlHttp.readyState==4)
				{
					$('btnCreate').style.disabled = false;
					$('msg').style.display = "none";
					
					var showdata = xmlHttp.responseText ;
					if (showdata.match(/true/))
					{
						alert("OC Tax Inserted !!");
						document.getElementById("ocTaxForm").reset();
					}	
					else
						alert("OC Tax Insertion failed. Please Try Again Later !!");
				}
			}
			xmlHttp.open("GET",url,true);
			xmlHttp.send(null);
		}
	}
	else
	{
		alert("Please Enter OC Tax !");
	}
}
function funUpdateOCTaxDetails(index)
{
	var uid = $('uid'+index).value;
	var carrier = $('carrier'+index).value;
	var validFrom = $('validFrom'+index).value;
	var validTo = $('validTo'+index).value;
	var oc_tax = $('oc_tax'+index).value;
	var classType = $('classType'+index).value;
	
	var tr_type = "";
	
	var i = 1;
	var error = "";
	var returnFlag = false;
	
	
	var numbers = /^[0-9]+$/; 
	
	tr_type = $('trType'+index).value;
		
	if (oc_tax != "")
	{
		if(!oc_tax.match(numbers)) 
		{
			alert("Please Enter Numerical Value only !");
			$('oc_tax'+index).focus();
			return false;
		}
		else
		{
			var url="getServerData.do?param=updtOCTaxDetails&tr_type="+tr_type+"&carrier="+carrier+"&validFrom="+validFrom+"&validTo="+validTo+"&oc_tax="+oc_tax+"&classType="+classType+"&index="+uid;
			xmlHttp.onreadystatechange=function()
			{
				if(xmlHttp.readyState < 4)
				{
					$('loader'+index).style.display = "";
					$('updateID'+index).style.display = "none";
				}
				else if (xmlHttp.readyState==4)
				{
					$('loader'+index).style.display = "none";
					var showdata = xmlHttp.responseText ;
					if (showdata.match(/true/))
					{
						alert("Details Updated !");
						$('carrier'+index).disabled=true;
						$('validFrom'+index).disabled=true;
						$('validTo'+index).disabled=true;
						$('oc_tax'+index).disabled=true;
						$('classType'+index).disabled=true;
						$('editID'+index).style.display = '';
						$('updateID'+index).style.display = 'none';
					}	
					else
					{
							alert("Updatation failed. Please try again later!");
					}	
				}
			}
			xmlHttp.open("GET",url,true);
			xmlHttp.send(null);
		}	
	}	
	else
	{
		alert("Please Enter OC TAX !");
		$('oc_tax'+index).focus();
		return false;
	}
}
function funDeleteOCTaxDetails(index)
{
	var uid = $('uid'+index).value;
	var r=confirm("Do you want to delete the OC Tax? Click OK to confirm");
	if (r==true)
	{
		var url="getServerData.do?param=deleteOCTaxDetails&index="+uid;
		xmlHttp.onreadystatechange=function()
		{
			if(xmlHttp.readyState < 4)
			{
				$('loader'+index).style.display = "";
			}
			else if (xmlHttp.readyState==4)
			{
				$('loader'+index).style.display = "none";
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					alert("Details Deleted !");
					$("param").value = "";
					window.document.forms[0].action="OCTAxDetailsAction.do";	
					window.document.forms[0].submit();
				}	
				else
				{
					alert("Deletion failed. Please try again later!");
				}	
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
}
function updateFinalRefundAmount(seq_no,can_id,Tid,tpl_cancellation_charges,ref_amt,final_refund_amount,remarks,refund_type)
{
	var url="getServerData.do?param=updtFinalRefundAmnt&can_id="+can_id+"&Tid="+Tid+"&tpl_cancellation_charges="+tpl_cancellation_charges+"&ref_amt="+ref_amt+"&final_refund_amount="+final_refund_amount+"&final_refund_remarks="+remarks+"&refund_type="+refund_type+"&seq_no="+seq_no;
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			//$('loader'+seq_no).style.display = "";
		}
		else 
		if (xmlHttp.readyState==4)
		{
			//$('loader'+seq_no).style.display = "none";
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				alert("Details Updated !");
				window.document.forms[0].action="pnrDetails.do?tid="+Tid;	
				window.document.forms[0].submit();
			}	
			else
			{
					alert("Updatation failed. Please try again later!");
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function updateFinalRefundAmountMan(seq_no,can_id,Tid,tpl_cancellation_charges,ref_amt,final_refund_amount,remarks,refund_type)
{
	var url="getServerData.do?param=updtFinalRefundAmnt&can_id="+can_id+"&Tid="+Tid+"&tpl_cancellation_charges="+tpl_cancellation_charges+"&ref_amt="+ref_amt+"&final_refund_amount="+final_refund_amount+"&final_refund_remarks="+remarks+"&refund_type="+refund_type+"&seq_no="+seq_no;
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			//$('loader'+seq_no).style.display = "";
		}
		else 
		if (xmlHttp.readyState==4)
		{
			//$('loader'+seq_no).style.display = "none";
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				alert("Details Updated !");
				window.document.forms[0].action="pnrDetails.do?tid="+Tid;	
				window.document.forms[0].submit();
			}	
			else
			{
					alert("Updatation failed. Please try again later!");
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function updateFinalRefundReject(seq_no,can_id,Tid,remarks)
{
	var url="getServerData.do?param=updtFinalRefundReject&can_id="+can_id+"&Tid="+Tid+"&final_refund_remarks="+remarks+"&seq_no="+seq_no;
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			//$('loader'+seq_no).style.display = "";
		}
		else 
		if (xmlHttp.readyState==4)
		{
			//$('loader'+seq_no).style.display = "none";
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				alert("Details Updated !");
				window.document.forms[0].action="pnrDetails.do?tid="+Tid;	
				window.document.forms[0].submit();
			}	
			else
			{
					alert("Updatation failed. Please try again later!");
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function updateFinalRefundAmountPartial(seq_no,can_id,Tid,base_tax,air_can,tpl_can_ch_val,disc_recalled,stax_rev,tds_rev,ref_amt,remarks,refund_type)
{
	
	var url="getServerData.do?param=updtFinalRefundAmntPart&can_id="+can_id+"&Tid="+Tid+"&base_tax="+base_tax+"&air_can="+air_can+"&tpl_can_ch_val="+tpl_can_ch_val+"&disc_recalled="+disc_recalled+"&stax_rev="+stax_rev+"&tds_rev="+tds_rev+"&ref_amt="+ref_amt+"&remarks="+remarks+"&refund_type="+refund_type+"&seq_no="+seq_no;
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			//$('loader'+seq_no).style.display = "";
		}
		else 
		if (xmlHttp.readyState==4)
		{
			//$('loader'+seq_no).style.display = "none";
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				alert("Details Updated !");
				window.document.forms[0].action="pnrDetails.do?tid="+Tid;	
				window.document.forms[0].submit();
			}	
			else
			{
					alert("Updatation failed. Please try again later!");
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}



function calcRefAmnt(seq_no)
{
	var can_id = document.getElementById('can_id_'+seq_no).value;
	var Tid = document.getElementById("Tid").value;
	var tpl_cancellation_charges = document.getElementById('tpl_cancellation_charges'+seq_no).value;
	var ref_amt = document.getElementById('ref_amt'+seq_no).value;
	
	/*alert("can_id : "+can_id);
	alert("tpl_cancellation_charges : "+tpl_cancellation_charges);
	alert("ref_amt : "+ref_amt);*/
	
	if (tpl_cancellation_charges == "")
		alert("Please Enter TPL Cancellation Charges !");
	
	var final_refund_amount = parseFloat(ref_amt)-parseFloat(tpl_cancellation_charges);
	//alert("final_refund_amount : "+final_refund_amount);
	
	var url="getServerData.do?param=updtFinalRefundAmnt&can_id="+can_id+"&Tid="+Tid+"&tpl_cancellation_charges="+tpl_cancellation_charges+"&ref_amt="+ref_amt+"&final_refund_amount="+final_refund_amount;
	xmlHttp.onreadystatechange=function()
	{
		/*if(xmlHttp.readyState < 4)
		{
			$('loader'+index).style.display = "";
			$('updateID'+index).style.display = "none";
		}
		else */
		if (xmlHttp.readyState==4)
		{
			//$('loader'+index).style.display = "none";
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				alert("Details Updated !");
				window.document.forms[0].action="pnrDetails.do?tid="+Tid;	
				window.document.forms[0].submit();
			}	
			else
			{
					alert("Updatation failed. Please try again later!");
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function sendActivationLink(userID,email)
{
	var url="getServerData.do?param=sendActivationLink&userID="+userID+"&email="+email;
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			$('successMsg').innerHTML = "Sending Activation Link....";
		}
		else
		if (xmlHttp.readyState==4)
		{
			$('successMsg').innerHTML = "(Send Re-activation Link)";
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				alert("Activation Link has been sent to "+email+" !");
			}	
			else
			{
				alert("Sending failed. Please try again later!");
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function funActivateAgency(agencyID,index)
{
	var url="getServerData.do?param=activateAgency&agencyID="+agencyID;
	
	xmlHttp.onreadystatechange=function()
	{
		if (xmlHttp.readyState < 4)
		{
			$('msg'+index).innerHTML = "<img src='images/updateLoader.gif'>";
		}
		else if (xmlHttp.readyState==4)
		{
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				$('msg'+index).innerHTML = "-";
				alert("Agency ID # "+agencyID+" has been activated");
			}	
			else
				alert("Activation failed");
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function getBankDetails(cat)
{
	var bankName = $('dep_bank').value;
	var branchName = $('branch').value;
	var acc=$("acc_no");
	var branch=$("branch");
	
	if($("dep_bank").value!="-1")
	{
		var xmlHttp = GetXmlHttpObject();
		
		var url="getServerData.do"
		url=url+"?bankName="+bankName+"&branchName="+branchName+"&param=bankDetails&cat="+cat+"&acc="+acc.value;
		
		xmlHttp.onreadystatechange=function()
		{
			if (xmlHttp.readyState < 4)
			{
				$('loader').innerHTML = "<img src='images/updateLoader.gif'>";
			}
			else if (xmlHttp.readyState==4)
			{ 
				$('loader').innerHTML = "&nbsp;";
				var showdata = xmlHttp.responseXML ;
				if (cat == "branch")
				{
					var pLen = showdata.getElementsByTagName('BranchName').length;
					 if(pLen == 1)
			         {
			         	branch.options.length = 2;
			         	branch.options[0].text="SELECT";
			            branch.options[0].value="";
			            
			            branch.options[1].text=showdata.getElementsByTagName('BranchName').item(0).firstChild.data;
			            branch.options[1].value=showdata.getElementsByTagName('BranchName').item(0).firstChild.data;
			            getBankDetails('accountNo');
			         }
			         else
			         {
			         	//added
			         	branch.options.length = pLen+1;
			         	branch.options[0].text="SELECT";
			            branch.options[0].value="";
			            
			            for(var i=0;i<pLen;i++)
			            {
			            	branch.options[i+1].text = showdata.getElementsByTagName('BranchName').item(i).firstChild.data;
			                branch.options[i+1].value = showdata.getElementsByTagName('BranchName').item(i).firstChild.data;
			            }
			            getBankDetails('accountNo');
					}
				}
				else if (cat == "accountNo")
				{
						var pLen = showdata.getElementsByTagName('AccNo').length;
						 if(pLen == 1)
				         {
				         	acc.options.length = 2;
				         	acc.options[0].text="SELECT";
			            	acc.options[0].value="";
			            
				            acc.options[1].text=showdata.getElementsByTagName('AccNo').item(0).firstChild.data;
				            acc.options[1].value=showdata.getElementsByTagName('AccNo').item(0).firstChild.data;;
				         }
				         else
				         {
				         	acc.options.length = pLen+1;
				         	
				         	acc.options[0].text="SELECT";
			            	acc.options[0].value="";
			            	
				            for(var i=0;i<pLen;i++)
				            {
				            	acc.options[i+1].text = showdata.getElementsByTagName('AccNo').item(i).firstChild.data;
				                acc.options[i+1].value = showdata.getElementsByTagName('AccNo').item(i).firstChild.data;
				            }
						}
						getBankDetails('bankID');
				}
				else if (cat == "bankID")
				{
						var pLen = showdata.getElementsByTagName('BankID').length;
						$("bankID").value = showdata.getElementsByTagName('BankID').item(0).firstChild.data;
				}
			 } 
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
	else
	{
		 alert("Please Select Beneficiary Bank");
	}
}
function funSearchAgency(agencyID,param)
{
	if ($("corp_id").value == "")
	{
		alert("Please Enter Agency ID !!");
		return false;
	}
	else
	{
		var url="getServerData.do?param=searchAgency&agencyID="+agencyID;
	
		xmlHttp.onreadystatechange=function()
		{
			if (xmlHttp.readyState < 4)
			{
				$('msg').innerHTML = "<img src='images/updateLoader.gif'>&nbsp;Searching agency. Please wait...";
			}
			else if (xmlHttp.readyState==4)
			{
				$('msg').innerHTML = "&nbsp;";
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					if (param == "credit_req")
					{
						window.document.forms[0].action="PsaCreditLimitAddrequest.do";
					}
					else
					{
						window.document.forms[0].action="AgencyNewDepositReq.do";
					}
					window.document.forms[0].submit();
				}	
				else
					alert("Agency not found !!");
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
}
function checkIfOtherCity()
{
	if($('company_city').value == 'Other')
	{
		$('TROtherCity').style.visibility = '';
		$('TROtherCity').style.display = '';
	}
	else
	{
		$('TROtherCity').style.visibility = 'hidden';
		$('TROtherCity').style.display = 'none';
	}
}
function getCity(state)
{
	if($("company_state").value!="-1")
	{
		var xmlHttp3 = GetXmlHttpObject();
		
		var url="getServerData.do?state="+state+"&param=city_town";
		xmlHttp3.onreadystatechange=function()
		{
			var city=$("company_city");
			if(xmlHttp3.readyState < 4)
			{
				$('msg').style.display = "";
			}
			else if (xmlHttp3.readyState==4)
			{ 
				$('msg').style.display = "none";
				var showdata = xmlHttp3.responseXML ;
				var pLen = showdata.getElementsByTagName('CityName').length;
				 if(pLen == 1) // if one city , then it will be default selection
		         {
		         	city.options.length = 1;
		         	//city.options[0].text="Select";
		            //city.options[0].value="";
		            
		            city.options[0].text=showdata.getElementsByTagName('CityName').item(0).firstChild.data;
		            city.options[0].value=showdata.getElementsByTagName('CityName').item(0).firstChild.data;;
		         }
		         else
		         {
		         	city.options.length = pLen;
		            //city.options[0].text="Select";
		            //city.options[0].value="";
		           
		            for(var i=0;i<pLen;i++)
		            {
		            	//alert(showdata.getElementsByTagName('city_name').item(i).firstChild.data);
		            	city.options[i].text = showdata.getElementsByTagName('CityName').item(i).firstChild.data;
		                city.options[i].value = showdata.getElementsByTagName('CityName').item(i).firstChild.data;
		            }
		            //city.options[0].selected = true;
				}
			 } 
			 checkIfOtherCity();
		
		}
		xmlHttp3.open("GET",url,true);
		xmlHttp3.send(null);
	}
	else
	{
		 alert("Please Select State");
	}
}
function EnableDisableFields(param)
{
	$('f_name').disabled = param;
	$('l_name').disabled = param;
	$('password').disabled = param;
	$('c_password').disabled = param;
	$('email').disabled = param;
	$('mob').disabled = param;
	$('d_no').disabled = param;
	$('ext').disabled = param;
	$('address').disabled = param;
	$('city').disabled = param;
	$('state').disabled = param;
	$('pincode').disabled = param;
	$('branch').disabled = param;
	$('designation').disabled = param;
	$('department').disabled = param;
	$('role').disabled = param;
	$('btnCreate').disabled = param;
}
function isUserNameExist()
{
	var uName;
	
	uName =  $('u_name').value; 
	
	if (uName != "")
	{
		var url="getServerData.do?param=checkEmaployeeNameExist&u_name="+uName;
		xmlHttp.onreadystatechange=function()
		{
			
			if (xmlHttp.readyState < 4)
			{
				$('check_avail').innerHTML = "<img src='images/updateLoader.gif'>&nbsp;Checking availibility.";
				$('u_name').disabled = true;
				EnableDisableFields(true);
			}
			else if (xmlHttp.readyState==4)
			{
				$('check_avail').innerHTML = "<a href='#' class='fnt_12 col_blue txt_decore_l' onclick='isUserNameExist()'>Check Availability</a>";
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					alert("User Name ( "+uName+" ) already Exist. Please try other Username");
					$('u_name').disabled = false;
					EnableDisableFields(true);
					$('btnCreate').setAttribute('style','background-color:#c7c7c7');
				}
				else if (showdata.match(/false/))
				{
					$('btnCreate').setAttribute('onclick','AddUser()');
					$('u_name').disabled = true;
					$('btnCreate').setAttribute('style','background-color:#2094d1');
					EnableDisableFields(false);
					alert("Congratulations !! You may proceed with User Name ( "+uName+" ) !");
				}
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
	else
	{
		alert("Please enter User Name !!");
	}
}
function AddUser()
{
	var f_name = $('f_name').value;
	var l_name = $('l_name').value;
	var u_name = $('u_name').value;
	var password = $('password').value;
	var c_password = $('c_password').value;
	var email = $('email').value;
	var mob = $('mob').value;
	var d_no = $('d_no').value;
	var ext = $('ext').value;
	var address = $('address').value;
	var city = $('city').value;
	var state = $('state').value;
	var pincode = $('pincode').value;
	var branch = $('branch').value;
	var designation = $('designation').value;
	var department = $('department').value;
	var role = $('role').value;
	var status = "1";
	
	var i = 1;
	var error = "";
	var numbers = /^[0-9]+$/;  

	if (f_name == "") error += "["+(i++)+"] First Name\n";	
	if (l_name == "") error += "["+(i++)+"] Last Name\n";	
	if (u_name == "") error += "["+(i++)+"] User Name\n";
	if (password == "") error += "["+(i++)+"] Password\n";
	if (c_password == "") error += "["+(i++)+"] Confirm Password\n";
	if (email == "") error += "["+(i++)+"] Email\n";
	if (c_password != "" && password != "" && (password != c_password)) error += "["+(i++)+"] Confirm Password doesn't match with Password\n";
	if (mob == "") error += "["+(i++)+"] Mobile Number\n";
	if (mob != "" && !mob.match(numbers))  error += "["+(i++)+"] Enter Numbers only in Mobile\n";
	if (d_no == "") error += "["+(i++)+"] Direct No\n";
	if (d_no != "" && !d_no.match(numbers))  error += "["+(i++)+"] Enter Numbers only in Direct No\n";
	if (ext == "") error += "["+(i++)+"] Extension\n";
	if (ext != "" && !ext.match(numbers))  error += "["+(i++)+"] Enter Numbers only in Extension\n";
	if (address == "") error += "["+(i++)+"] Address\n";
	if (city == "") error += "["+(i++)+"] City\n";
	if (state == "") error += "["+(i++)+"] State\n";
	if (pincode == "") error += "["+(i++)+"] Pincode\n";
    if (pincode != "" && !pincode.match(numbers))  error += "["+(i++)+"] Enter Numbers only in Pincode\n";
	if (branch == "") error += "["+(i++)+"] Branch\n";
	
	if (designation == "") error += "["+(i++)+"] Designation\n";
	if (department == "") error += "["+(i++)+"] Department\n";
	if (role == "") error += "["+(i++)+"] Role\n";
	if (status == "") error += "["+(i++)+"] Status\n";
	
	if (error != "")
	{
		alert("Below fields are required  :\n\n"+error);
	}
	else
	{
		isUserNameExist();
		var url="getServerData.do?param=addEmployee&f_name="+f_name+"&l_name="+l_name+"&u_name="+u_name+"&password="+password+"&email="+email+"&mob="+mob+"&d_no="+d_no+"&ext="+ext+"&address="+address+"&city="+city+"&state="+state+"&pincode="+pincode+"&branch="+branch+"&designation="+designation+"&department="+department+"&role="+role+"&status="+status;
		
		xmlHttp.onreadystatechange=function()
		{
			if(xmlHttp.readyState < 4)
			{
				$('u_name').disabled = true;
				EnableDisableFields(true);
			}
			else if (xmlHttp.readyState==4)
			{
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					alert("New user ("+u_name+") has been created !");
					window.document.forms[0].action="usercreation.do";
					window.document.forms[0].submit();
				}
				else
				{
					//alert("Process failed. Please try again later!");
					$('u_name').disabled = false;
					EnableDisableFields(false);
				}	
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
}
function UpdateUserDetails()
{
	var f_name = $('f_name').value;
	var l_name = $('l_name').value;
	var u_name = $('u_name').value;
	var password = $('password').value;
	var c_password = $('c_password').value;
	var email = $('email').value;
	var mob = $('mob').value;
	var d_no = $('d_no').value;
	var ext = $('ext').value;
	var address = $('address').value;
	var city = $('city').value;
	var state = $('state').value;
	var pincode = $('pincode').value;
	var branch = $('branch').value;
	var designation = $('designation').value;
	var department = $('department').value;
	var role = $('role').value;
	var status = $('status').value;
	var UID = $('UID').value;
		
	var url="getServerData.do?param=updateEmployee&f_name="+f_name+"&l_name="+l_name+"&u_name="+u_name+"&password="+password+"&email="+email+"&mob="+mob+"&d_no="+d_no+"&ext="+ext+"&address="+address+"&city="+city+"&state="+state+"&pincode="+pincode+"&branch="+branch+"&designation="+designation+"&department="+department+"&role="+role+"&status="+status+"&UID="+UID;
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			$('u_name').disabled = true;
			EnableDisableFields(true);
			$('btnCreate').innerHTML = "Updating..";
		}
		else if (xmlHttp.readyState==4)
		{
			$('btnCreate').innerHTML = "Update";
			var showdata = xmlHttp.responseText ;
			
			if (showdata.match(/true/))
			{
				alert("Details has been updated for User ("+u_name+") !");
				window.document.forms[0].action="usercreation.do";
				window.document.forms[0].submit();
			}
			else
			{
				alert("Process failed. Please try again later!");
				$('u_name').disabled = false;
				EnableDisableFields(false);
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function funAddDepartment(str)
{
	var department = $("department").value;
	
	if (department != "")
	{
		var url="getServerData.do?param=checkDepartmentExist&dName="+department;
		xmlHttp.onreadystatechange=function()
		{
			if (xmlHttp.readyState < 4)
			{
				$('check_dept').innerHTML = "<img src='images/updateLoader.gif'>Checking department name in database.";
			}
			else if (xmlHttp.readyState==4)
			{
				var showdata = xmlHttp.responseText ;
				if (showdata.match(/true/))
				{
					$('check_dept').innerHTML = "<span style='color:red;font-weight:bold'>Department ( "+department+" ) already Exist. Please try with other Department Name</span>";
					return false;
				}
				else if (showdata.match(/false/))
				{
					var url1="getServerData.do?param=addDepartment&str="+str+"&department="+department;		
					xmlHttp.onreadystatechange=function()
					{
						if(xmlHttp.readyState < 4)
						{
							$('btnAssign').innerHTML = "<img src='images/updateLoader.gif'>";
						}
						else if (xmlHttp.readyState==4)
						{
							$('btnAssign').innerHTML = "Assign";
							var showdata = xmlHttp.responseText ;
							if (showdata.match(/true/))
							{
								alert("Department Created");
								window.document.forms[0].action ="department.do";
								window.document.forms[0].submit();
							}	
							else
							{
								$('check_dept').innerHTML = "";
								alert("Technical Problem Occured. Please try again later !!");
							}	
						}
					}
					xmlHttp.open("GET",url1,true);
					xmlHttp.send(null);
				}
			}
		}
		xmlHttp.open("GET",url,true);
		xmlHttp.send(null);
	}
	else
	{
		alert("Kindly enter Department Name !");
	}
}
function funUpdateDepartment(str)
{
	var dep_id = $("dept_id").value;
	var dept_name = $("department").value;
	
	var url="getServerData.do?param=updateDepartment&str="+str+"&dept_id="+dep_id+"&dept_name="+dept_name;
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			$('btnUpdate').innerHTML = "<img src='images/updateLoader.gif'>";
		}
		else if (xmlHttp.readyState==4)
		{
			$('btnUpdate').innerHTML = "Update";
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				alert("Department Updated");
				window.document.forms[0].action ="department.do?param=update&dep_id="+dep_id;
				window.document.forms[0].submit();
			}	
			else
			{
				alert("Technical Problem Occured. Please try again later !!");
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function isDepartmentExist(dName)
{
	var url="getServerData.do?param=checkDepartmentExist&dName="+dName;
	xmlHttp.onreadystatechange=function()
	{
		if (xmlHttp.readyState < 4)
		{
			$('check_dept2').style.display = "";
			$('check_dept').innerHTML = "<img src='images/updateLoader.gif'>Checking department name in database.";
		}
		else if (xmlHttp.readyState==4)
		{
			$('check_dept').innerHTML = "";
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				$('check_dept').innerHTML = "<span style='color:red;font-weight:bold'>Department ( "+dName+" ) already Exist. Please try with other Department Name</span>";
				return false;
			}
			else if (showdata.match(/false/))
			{
				$('check_dept2').style.display = "none";
				$('check_dept').innerHTML = "<span style='color:green;font-weight:bold'>Congratulations !! You may proceed with Department Name ( "+dName+" ) !</span>";
				return true;
			}
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function getUsersData(userID,session_user_role,user_role)
{
	jq('#tr_status').show('slow');
	jq('#mainDIV').show('slow');
	jq('#viewDIV').hide('slow');
	jq('#conf_pass').hide();
	$("UID").value = userID;
	var state = $('state');
	var role = $('role');
	var department = $('department');
	var status = $('status');
	var sText= "";
	var sValue= "";
	
	var f_name = $('f_name');
	var l_name = $('l_name');
	var u_name = $('u_name');
	var password = $('password');
	var email = $('email');
	
	var mob = $('mob');
	var d_no = $('d_no');
	var ext = $('ext');
	var address = $('address');
	
	var city = $('city');
	var pincode = $('pincode');
	var branch = $('branch');
	
	var designation = $('designation');
	
	var url="getServerData.do?param=getUsersDetails&u_id="+userID;
	xmlHttp.onreadystatechange=function()
	{
		if (xmlHttp.readyState < 4)
		{
			/*for (var i=1;i<=15;i++)
			{
				$('loader'+i).innerHTML = "<img src='images/updateLoader.gif'>Fetching Data...";
			}*/
		}
		else 
		if (xmlHttp.readyState==4)
		{
			/*for (var i=1;i<=15;i++)
			{
				$('loader'+i).innerHTML = "";
			}*/
			var showdata = xmlHttp.responseXML ;
			
			var UsersDetailLen = showdata.getElementsByTagName('UsersDetails').length;
			
			if (UsersDetailLen > 0)
			{
				u_name.disabled = true;
				$('label').innerHTML = "Update User Details";
				$('td_password').innerHTML = "Reset Password";
				jq("#tr_status").after(jq("#tr_password"));
				$('btnCreate').innerHTML = "Update";
				$('btnCreate').setAttribute('style','background-color:#2094d1');
				$('btnCreate').setAttribute('onclick','UpdateUserDetails()');
				$('u_name').disabled = true;
				EnableDisableFields(false);
				if (session_user_role == "super_admin" && session_user_role == user_role)
				{
					$("role").disabled = true;
					$("status").disabled = true;
				}
				else
				{
					$("role").disabled = false;
					$("status").disabled = false;
				}
				$('check_avail').innerHTML = "";
				
				f_name.value = showdata.getElementsByTagName('f_name').item(0).firstChild==null?"":showdata.getElementsByTagName('f_name').item(0).firstChild.data;
				l_name.value = showdata.getElementsByTagName('l_name').item(0).firstChild==null?"":showdata.getElementsByTagName('l_name').item(0).firstChild.data;
				//password.value = showdata.getElementsByTagName('password').item(0).firstChild==null?"":showdata.getElementsByTagName('password').item(0).firstChild.data;
				email.value = showdata.getElementsByTagName('email').item(0).firstChild==null?"":showdata.getElementsByTagName('email').item(0).firstChild.data;
				u_name.value = showdata.getElementsByTagName('u_name').item(0).firstChild==null?"":showdata.getElementsByTagName('u_name').item(0).firstChild.data;
				
				mob.value = showdata.getElementsByTagName('mob').item(0).firstChild==null?"":showdata.getElementsByTagName('mob').item(0).firstChild.data;
				d_no.value = showdata.getElementsByTagName('d_no').item(0).firstChild==null?"":showdata.getElementsByTagName('d_no').item(0).firstChild.data;
				ext.value = showdata.getElementsByTagName('ext').item(0).firstChild==null?"":showdata.getElementsByTagName('ext').item(0).firstChild.data;
				address.value = showdata.getElementsByTagName('address').item(0).firstChild==null?"":showdata.getElementsByTagName('address').item(0).firstChild.data;
				
				city.value = showdata.getElementsByTagName('city').item(0).firstChild==null?"":showdata.getElementsByTagName('city').item(0).firstChild.data;
				pincode.value = showdata.getElementsByTagName('pincode').item(0).firstChild==null?"":showdata.getElementsByTagName('pincode').item(0).firstChild.data;
				branch.value = showdata.getElementsByTagName('branch').item(0).firstChild==null?"":showdata.getElementsByTagName('branch').item(0).firstChild.data;
				designation.value = showdata.getElementsByTagName('designation').item(0).firstChild==null?"":showdata.getElementsByTagName('designation').item(0).firstChild.data;
				
				if (showdata.getElementsByTagName('state').item(0).firstChild != null)
				{
					state.options[0].disabled = true;
					state.options[state.selectedIndex].text = showdata.getElementsByTagName('state').item(0).firstChild.data;
					state.options[state.selectedIndex].value = showdata.getElementsByTagName('state').item(0).firstChild.data;
				}
				
				if (showdata.getElementsByTagName('role').item(0).firstChild != null)
				{
					role.options[0].disabled = true;
					
					if (showdata.getElementsByTagName('role').item(0).firstChild.data == "super_admin")
						role.options[role.selectedIndex].text = "Super Admin";
					else
						role.options[role.selectedIndex].text = showdata.getElementsByTagName('role').item(0).firstChild.data;
						
					role.options[role.selectedIndex].value = showdata.getElementsByTagName('role').item(0).firstChild.data;	
				}
				
				if (showdata.getElementsByTagName('department').item(0).firstChild != null)
				{
					department.options[0].disabled = true;
					department.options[department.selectedIndex].text = showdata.getElementsByTagName('department').item(0).firstChild.data;
					department.options[department.selectedIndex].value = showdata.getElementsByTagName('department').item(0).firstChild.data;
				}
				
				if (showdata.getElementsByTagName('status').item(0).firstChild != null)
				{
					status.options[0].disabled = true;
					if (showdata.getElementsByTagName('status').item(0).firstChild.data == "Y")
						sText = "Active";
					else
						sText = "InActive";
						
					if (showdata.getElementsByTagName('status').item(0).firstChild.data == "Y")
						sValue = "1";
					else	
						sValue = "0";
					
					status.options[status.selectedIndex].text = sText;
					status.options[status.selectedIndex].value = sValue;
				}
			}
		}
	}	
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function getAssignedCatagory(userName,userID,userRole,deptName)
{
	window.document.forms[0].action="UserRights.do?userName="+userName+"&userID="+userID+"&userRole="+userRole+"&deptName="+deptName;
	window.document.forms[0].submit();
	/*
	jq("#rightsDIV").show("slow");
	jq("#viewDIV").hide("slow");
	$('msg_user').innerHTML = " To : "+userName;
	$('UID').value = userID;
	$('user_name').value = userName;
	
	var url="getServerData.do?param=getUsersAssignRights&userID="+userID+"&userRole="+userRole;
	xmlHttp.onreadystatechange=function()
	{
		if (xmlHttp.readyState==4)
		{
			var showdata = xmlHttp.responseXML ;
			
			// Agency Management Rights
			if(showdata.getElementsByTagName('am_update_agency_dtls').item(0).firstChild.data=="Y") $('am_upd_agency_det').checked = true; else $('am_upd_agency_det').checked = false;
			if(showdata.getElementsByTagName('am_register_new_agency').item(0).firstChild.data=="Y") $('am_reg_agency').checked = true; else $('am_reg_agency').checked = false;
			if(showdata.getElementsByTagName('am_agency_activation').item(0).firstChild.data=="Y") $('am_agency_act').checked = true; else $('am_agency_act').checked = false;
			if(showdata.getElementsByTagName('am_charge_account').item(0).firstChild.data=="Y") $('am_charge_acc').checked = true; else $('am_charge_acc').checked = false;
			if(showdata.getElementsByTagName('am_update_balance').item(0).firstChild.data=="Y") $('am_upd_bal').checked = true; else $('am_upd_bal').checked = false;
			
			// Carrier Management Rights
			if(showdata.getElementsByTagName('cm_add_mod_airline_info').item(0).firstChild.data=="Y") $('cm_add_mod_airline_info').checked = true; else $('cm_add_mod_airline_info').checked = false;
			
			//Account Management Rights
			if(showdata.getElementsByTagName('acm_add_bank').item(0).firstChild.data=="Y") $('acm_add_bank').checked = true; else $('acm_add_bank').checked = false;
			if(showdata.getElementsByTagName('acm_octax_add').item(0).firstChild.data=="Y") $('acm_octax_add').checked = true; else $('acm_octax_add').checked = false;
			if(showdata.getElementsByTagName('acm_dep_req').item(0).firstChild.data=="Y") $('acm_dep_req').checked = true; else $('acm_dep_req').checked = false;
			if(showdata.getElementsByTagName('acm_app_dep_req').item(0).firstChild.data=="Y") $('acm_app_dep_req').checked = true; else $('acm_app_dep_req').checked = false;
			if(showdata.getElementsByTagName('acm_credit_req').item(0).firstChild.data=="Y") $('acm_credit_req').checked = true; else $('acm_credit_req').checked = false;
			if(showdata.getElementsByTagName('acm_app_credit_req').item(0).firstChild.data=="Y") $('acm_app_credit_req').checked = true; else $('acm_app_credit_req').checked = false;
			
			// staff management
			if(showdata.getElementsByTagName('sf_add_emp').item(0).firstChild.data=="Y") $('sf_add_emp').checked = true; else $('sf_add_emp').checked = false;
			if(showdata.getElementsByTagName('sf_mod_emp').item(0).firstChild.data=="Y") $('sf_mod_emp').checked = true; else $('sf_mod_emp').checked = false;
			
			// discount management
			if(showdata.getElementsByTagName('dm_add').item(0).firstChild.data=="Y") $('dm_add').checked = true; else $('dm_add').checked = false;
			if(showdata.getElementsByTagName('dm_update').item(0).firstChild.data=="Y") $('dm_update').checked = true; else $('dm_update').checked = false;
			
			// booking management
			if(showdata.getElementsByTagName('bm_cancellation').item(0).firstChild.data=="Y") $('bkm_cancellation').checked = true; else $('bkm_cancellation').checked = false;
			if(showdata.getElementsByTagName('bm_refund').item(0).firstChild.data=="Y") $('bkm_refund').checked = true; else $('bkm_refund').checked = false;
			if(showdata.getElementsByTagName('bm_upd_bill_det').item(0).firstChild.data=="Y") $('bkm_upd_bill_det').checked = true; else $('bkm_upd_bill_det').checked = false;
			if(showdata.getElementsByTagName('bm_off_trans').item(0).firstChild.data=="Y") $('bkm_off_trans').checked = true; else $('bkm_off_trans').checked = false;
			if(showdata.getElementsByTagName('bm_payment_appr').item(0).firstChild.data=="Y") $('bkm_payment_appr').checked = true; else $('bkm_payment_appr').checked = false;
			if(showdata.getElementsByTagName('bm_charge_agency').item(0).firstChild.data=="Y") $('bkm_charge_agency').checked = true; else $('bkm_charge_agency').checked = false;
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
	*/
}
function funAssignRights(userID,userName)
{
	//Agency Management Parameters
	var am_upd_agency_det = "N";
	if ($('am_upd_agency_det') != null && $('am_upd_agency_det').checked==true) am_upd_agency_det = "Y";
		
	var am_reg_agency 	  = "N";
	if ($('am_reg_agency') != null && $('am_reg_agency').checked==true) am_reg_agency = "Y";
	
	var am_agency_act     = "N";
	if ($('am_agency_act') != null && $('am_agency_act').checked==true) am_agency_act = "Y";
	
	var am_charge_acc     = "N";
	if ($('am_charge_acc') != null && $('am_charge_acc').checked==true) am_charge_acc = "Y";
	
	var am_upd_bal     = "N";
	if ($('am_upd_bal') != null && $('am_upd_bal').checked==true) am_upd_bal = "Y";
	
	// Carrier Management parameters
	var cm_add_mod_airline_info     = "N";
	if ($('cm_add_mod_airline_info') != null && $('cm_add_mod_airline_info').checked==true) cm_add_mod_airline_info = "Y";
	
	// Account Management parameters
	var acm_add_bank     = "N";
	if ($('acm_add_bank') != null && $('acm_add_bank').checked==true) acm_add_bank = "Y";
	
	var acm_octax_add     = "N";
	if ($('acm_octax_add') != null && $('acm_octax_add').checked==true) acm_octax_add = "Y";
	
	var acm_dep_req     = "N";
	if ($('acm_dep_req') != null && $('acm_dep_req').checked==true) acm_dep_req = "Y";
	
	var acm_app_dep_req     = "N";
	if ($('acm_app_dep_req') != null && $('acm_app_dep_req').checked==true) acm_app_dep_req = "Y";
	
	var acm_credit_req     = "N";
	if ($('acm_credit_req') != null && $('acm_credit_req').checked==true) acm_credit_req = "Y";
	
	var acm_app_credit_req     = "N";
	if ($('acm_app_credit_req') != null && $('acm_app_credit_req').checked==true) acm_app_credit_req = "Y";
	
	
	// staff management
	var sf_add_emp = "N";
	if ($('sf_add_emp') != null && $('sf_add_emp').checked==true) sf_add_emp = "Y";
	
	var sf_mod_emp = "N";
	if ($('sf_mod_emp') != null && $('sf_mod_emp').checked==true) sf_mod_emp = "Y";
	
	// Discount management
	var dm_add = "N";
	if ($('dm_add') != null && $('dm_add').checked==true) dm_add = "Y";
	
	var dm_update = "N";
	if ($('dm_update') != null && $('dm_update').checked==true) dm_update = "Y";
	
	// Booking Management
	var bm_cancellation  = "N";
	if ($('bm_cancellation') != null && $('bm_cancellation').checked==true) bm_cancellation = "Y";
	
	var bm_refund        = "N";
	if ($('bm_refund') != null && $('bm_refund').checked==true) bm_refund = "Y";
	
	var bm_upd_bill_det  = "N";
	if ($('bm_upd_bill_det') != null && $('bm_upd_bill_det').checked==true) bm_upd_bill_det = "Y";
	
	var bm_off_trans     = "N";
	if ($('bm_off_trans') != null && $('bm_off_trans').checked==true) bm_off_trans = "Y";
	
	var bm_payment_appr  = "N";
	if ($('bm_payment_appr') != null && $('bm_payment_appr').checked==true) bm_payment_appr = "Y";
	
	var bm_charge_agency = "N";
	if ($('bm_charge_agency') != null && $('bm_charge_agency').checked==true) bm_charge_agency = "Y";
	
	var agncy_mgmt_parameters = "";
	var carrier_mgmt_parameters = "";
	var account_mgmt_parameters = "";
	var staff_mgmt_parameters = "";
	var disc_mgmt_parameters = "";
	var booking_mgmt_parameters = "";
	
	agncy_mgmt_parameters += "&am_upd_agency_det="+am_upd_agency_det+"&am_reg_agency="+am_reg_agency+"&am_agency_act="+am_agency_act+"&am_charge_acc="+am_charge_acc+"&am_upd_bal="+am_upd_bal;
	carrier_mgmt_parameters += "&cm_add_mod_airline_info="+cm_add_mod_airline_info;
	account_mgmt_parameters += "&acm_add_bank="+acm_add_bank+"&acm_octax_add="+acm_octax_add+"&acm_dep_req="+acm_dep_req+"&acm_app_dep_req="+acm_app_dep_req+"&acm_credit_req="+acm_credit_req+"&acm_app_credit_req="+acm_app_credit_req;
	staff_mgmt_parameters += "&sf_add_emp="+sf_add_emp+"&sf_mod_emp="+sf_mod_emp;
	disc_mgmt_parameters += "&dm_add="+dm_add+"&dm_update="+dm_update;
	booking_mgmt_parameters += "&bm_cancellation="+bm_cancellation+"&bm_refund="+bm_refund+"&bm_upd_bill_det="+bm_upd_bill_det+"&bm_off_trans="+bm_off_trans+"&bm_payment_appr="+bm_payment_appr+"&bm_charge_agency="+bm_charge_agency;
	
	var url="getServerData.do?param=assignUserRights&userID="+userID+agncy_mgmt_parameters+carrier_mgmt_parameters+account_mgmt_parameters+staff_mgmt_parameters+disc_mgmt_parameters+booking_mgmt_parameters;
	xmlHttp.onreadystatechange=function()
	{
		if (xmlHttp.readyState < 4)
		{
			$('btnAssign').value = "Assigning Rights...";
		}
		else if (xmlHttp.readyState==4)
		{
			$('btnAssign').value = "Assign Right";
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
				alert("Rights have been assigned to "+userName+" !!");
			else if (showdata.match(/false/))
				alert("Technical problem occured !! Please try again later.");
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function updateDepReq(task)
{	
	document.getElementById('task').value = task;
	
	if(task =="add")
	{
		var remarks = document.getElementById('remarks').value;
		var deposit_amt = document.getElementById('dep_amt').value;
		var mop = document.getElementById('mop').value;
		
		if(mop != "Others")
		{
			var bankName = $('dep_bank').value;
			var branchName = $('branch').value;
			var acc=$("acc_no").value;
		}
		if(mop == "Others" || mop=="Credit")
		{
			remarks =document.getElementById('mop_remarks').value;
		}
		if(deposit_amt.length > 0)
		{ 
			var Char;
			   var ValidChars = ".0123456789";
			   for (i = 0; i < deposit_amt.length; i++) 
               {
	                Char = deposit_amt.charAt(i); 
	                if (ValidChars.indexOf(Char) == -1) 
        		    {
						alert("Enter valid Deposit amount !!!! "); 
						document.forms[0].dep_amt.value="";
				        return false;
       	  			}
       		} 
		}
		if(deposit_amt == "")
		{
			alert("Please Enter Deposited Amount !!! ")
			return false;
		}
		else if(mop == "Cheque")	{
			var chq_num = document.getElementById('chq_num').value;
			var chq_bank_name = document.getElementById('bank_name').value;
			var chk_issuance_date = document.getElementById('issuance_date').value;
			var acc_number = document.getElementById('account_no').value;
			if(chq_num =="" || chq_bank_name =="" || chk_issuance_date =="" || acc_number =="")
			{
				alert("Please Enter Cheque Details  !!!! ");
				return false;
			}
		}
		else if(mop =="Cash")
		{
			var branch_name = document.getElementById('branch_name').value
			if(branch_name == "")
			{
				alert("Please Enter Deposit Branch name !!! ");
				return false;
			}
			
		}
		else if (mop == "Inter-Bank Transfers" || mop == "Intra-Bank Transfers")
		{
			if(document.getElementById('account_no').value ==""){
				alert("Please Enter Account Number !!! ")
				return false;
			}
			if(document.getElementById('acc_holder_name').value ==""){
				alert("Please Enter Account Holder Name !!! ")
				return false;
			}
			if(document.getElementById('tid').value ==""){
				alert("Please Enter Transaction ID !!! ")
				return false;
			}
		}
		if(mop =="Others" && remarks == "")
		{
			alert("Please Enter Remarks !!! ")
			return false;
		}
	}
	else if(document.getElementById('proc_remarks').value == "")
	{
		alert("Please Enter Remarks !!! ")
		return false;
	}
	if(mop != "Others")
	{
		if (bankName == "")
		{
			alert("Please select Beneficiary Bank !!");
			return false;
		}	
		if (branchName == "")	
		{
			alert("Please select Beneficiary Bank Branch !!");
			return false;
		}
			
		if (acc == "")	
		{
			alert("Please select Beneficiary Bank Account Number !!");
			return false;
		}	
	}
		
	var r=confirm("Are you sure want to "+task+" this request ?");
	
	if (r==true)
	{
		window.document.forms[0].action="PsaDepositReqUpdate.do";
		window.document.forms[0].submit();
	}
	else
	{
		return false;
	}
}



function createDepReq()
{	
	var remarks = document.getElementById('remarks').value;
	var deposit_amt = document.getElementById('dep_amt').value;
	var mop = document.getElementById('mop').value;
	
	if(mop != "Others")
	{
		var bankName = $('dep_bank').value;
		var branchName = $('branch').value;
		var acc=$("acc_no").value;
	}
	if(mop == "Others" || mop=="Credit")
	{
		remarks =document.getElementById('mop_remarks').value;
	}
	if(deposit_amt.length > 0)
	{ 
		var Char;
		   var ValidChars = ".0123456789";
		   for (i = 0; i < deposit_amt.length; i++) 
              {
                Char = deposit_amt.charAt(i); 
                if (ValidChars.indexOf(Char) == -1) 
       		    {
					alert("Enter valid Deposit amount !!!! "); 
					document.forms[0].dep_amt.value="";
			        return false;
      	  			}
      		} 
	}
	if(deposit_amt == "")
	{
		alert("Please Enter Deposited Amount !!! ")
		return false;
	}
	else if(mop == "Cheque")	{
		var chq_num = document.getElementById('chq_num').value;
		var chq_bank_name = document.getElementById('bank_name').value;
		var chk_issuance_date = document.getElementById('issuance_date').value;
		var acc_number = document.getElementById('account_no').value;
		if(chq_num =="" || chq_bank_name =="" || chk_issuance_date =="" || acc_number =="")
		{
			alert("Please Enter Cheque Details  !!!! ");
			return false;
		}
	}
	else if(mop =="Cash")
	{
		var branch_name = document.getElementById('branch_name').value
		if(branch_name == "")
		{
			alert("Please Enter Deposit Branch name !!! ");
			return false;
		}
		
	}
	else if (mop == "Inter-Bank Transfers" || mop == "Intra-Bank Transfers")
	{
		if(document.getElementById('account_no').value ==""){
			alert("Please Enter Account Number !!! ")
			return false;
		}
		if(document.getElementById('acc_holder_name').value ==""){
			alert("Please Enter Account Holder Name !!! ")
			return false;
		}
		if(document.getElementById('tid').value ==""){
			alert("Please Enter Transaction ID !!! ")
			return false;
		}
	}
	if(mop =="Others" && remarks == "")
	{
		alert("Please Enter Remarks !!! ")
		return false;
	}
	
	if(mop != "Others")
	{
		if (bankName == "")
		{
			alert("Please select Beneficiary Bank !!");
			return false;
		}	
		if (branchName == "")	
		{
			alert("Please select Beneficiary Bank Branch !!");
			return false;
		}
			
		if (acc == "")	
		{
			alert("Please select Beneficiary Bank Account Number !!");
			return false;
		}	
	}
	var r=confirm("Are you sure want to create request ?");	
	
	if (r==true)
	{
		window.document.forms[0].action="AgencyDepositReqAdd.do";
		window.document.forms[0].submit();
	}
	else
	{
		return false;
	}
}
function funUpdateWebUserDetails()
{
	var userID = $("hUID").value;
	var firstname = $("firstName").value;
	var lastName = $("lastName").value;
	var email = $("email").value;
	var contactNo = $("contactNo").value;
	var password = $("password").value;
	
	var gender = $("gender").value;
	var address = $("address").value;
	var state = $("company_state").value;
	var city = $("company_city").value;
	var country = $("country").value;
	var pincode = $("pincode").value;
	var altEmail = $("altEmail").value;
	var altMobile = $("altMobile").value;
	var landline = $("landline").value;

	
	var url="getServerData.do?param=updateWebUserDetails&userID="+userID+"&firstname="+firstname+"&lastName="+lastName+"&email="+email+"&contactNo="+contactNo+"&password="+password;
		url += "&gender="+gender+"&address="+address+"&state="+state+"&city="+city+"&country="+country+"&pincode="+pincode;
		url += "&altEmail="+altEmail+"&altMobile="+altMobile+"&landline="+landline;
		
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			$('btnUpdate').value = "Updating..";
		}
		else if (xmlHttp.readyState==4)
		{
			$('btnUpdate').value = "Update";
			
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				alert("User Details have been Updated");
				document.getElementById('Huid').value=userID;
			 	document.getElementById('event').value="view";
				window.document.forms[0].action ="WebUsersUpdate.do";
				window.document.forms[0].submit();
			}	
			else
			{
				alert("Technical Problem Occured. Please try again later !!");
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}
function funActiveInactiveWebUser(status)
{
	var userID = $("hUID").value;
	
	var url="getServerData.do?param=ActiveInactiveWebUser&userID="+userID+"&status="+status;
	xmlHttp.onreadystatechange=function()
	{
		if(xmlHttp.readyState < 4)
		{
			$('btn').value = "Processing..";
		}
		else if (xmlHttp.readyState==4)
		{
			var showdata = xmlHttp.responseText ;
			if (showdata.match(/true/))
			{
				if (status == 0)
					alert("User Details have been Inactivated");
				else
					alert("User Details have been Activated");
					
				window.document.forms[0].action ="WebUsersSearchForm.do";
				window.document.forms[0].submit();
			}	
			else
			{
				alert("Technical Problem Occured. Please try again later !!");
			}	
		}
	}
	xmlHttp.open("GET",url,true);
	xmlHttp.send(null);
}

/********* Start CategoryName Update functions *********/
			function funUpdateCategoryName(index,category_id,catname)
			{
				var i = 1;
				var error = "";
				
				if (catname=="")
					error += "["+(i++)+"] Category Name \n";
				if (error != "")
				{
					alert("Please check out below fields.\n"+error);
					return false;
				}	
				else
				{	
					
					var url="getServerData.do?param=UpdateCategoryName&category_id="+category_id+"&catname_="+catname;
					xmlHttp.onreadystatechange=function()
					{
						if (xmlHttp.readyState==4)
						{
							
							var showdata = xmlHttp.responseText;
							
							if (showdata.match(/true/))
							{
								//alert("Category Name updated");
								window.document.forms[0].action="categoryadmin.do";	
								window.document.forms[0].submit();
							}	
							else
								alert("Updatation failed");
						}
					}
					xmlHttp.open("GET",url,true);
					xmlHttp.send(null);
				}
			}
			/********* CategoryName Update functions End *********/


/********* Start Active Deactive CategoryName Update functions *********/

	function funActDactCategory(index,category_id,active)
			{
				var url="getServerData.do?param=ActiveInactiveCategory&category_id="+category_id+"&active="+active;
				xmlHttp.onreadystatechange=function()
				{
					if (xmlHttp.readyState==4)
					{
						var showdata = xmlHttp.responseText;
						if (showdata.match(/true/))
						{
							if (active == 0)
								alert("Category have been Inactivated");
							else
								alert("Category Details have been Activated");
								
						window.document.forms[0].action="categoryadmin.do";	
							window.document.forms[0].submit();
						}	
					}
				}
				xmlHttp.open("GET",url,true);
				xmlHttp.send(null);
				
			}
			
			
/***** Start of active  selected for display*******/

   function activeFiveSelected(index,category_id,active_for_display)
  
			{
			console.log("Enter in active Five Selected");
				var url="getServerData.do?param=ActiveInactiveFiveCategory&category_id="+category_id+"&active_for_display="+active_for_display;
				xmlHttp.onreadystatechange=function()
				{
					if (xmlHttp.readyState==4)
					{
						var showdata = xmlHttp.responseText;
						if (showdata.match(/true/))
						{
							if (active_for_display == 0)
								alert("Category have been removed from advertisement group list");
								
							else
								alert("Category have been addded to advertisement group list");
								
						window.document.forms[0].action="categoryadmin.do";	
							window.document.forms[0].submit();
						}	
					}
				}
				xmlHttp.open("GET",url,true);
				xmlHttp.send(null);
				
			}
			
			
/***** Start of active  selected for advertisment*******/

   function activeForAdvertisment(index,category_id,active_for_advertisment)
  
			{
			console.log("Enter in active Five Selected");
				var url="getServerData.do?param=activeForAdvertisment&category_id="+category_id+"&active_for_advertisment="+active_for_advertisment;
				xmlHttp.onreadystatechange=function()
				{
					if (xmlHttp.readyState==4)
					{
						var showdata = xmlHttp.responseText;
						if (showdata.match(/true/))
						{
							if (active_for_advertisment == 0)
								alert("Category have been removed from advertisment category list");
								
							else
								alert("Category have been add to advertisment category list");
								
						window.document.forms[0].action="categoryadmin.do";	
							window.document.forms[0].submit();
						}	
					}
				}
				xmlHttp.open("GET",url,true);
				xmlHttp.send(null);
				
			}
			


function funActDactPackage(dealId,index,category_id,active)
			{
				var url="getServerData.do?param=ActiveInactivePackage&category_id="+category_id+"&active="+active+"&dealId="+dealId;
				xmlHttp.onreadystatechange=function()
				{
					if (xmlHttp.readyState==4)
					{
						var showdata = xmlHttp.responseText;
						if (showdata.match(/true/))
						{
							if (active == 0)
								alert("Package have been Inactivated");
							else
								alert("Package Details have been Activated");
								
						window.document.forms[0].action="categoryadmin.do";	
							window.document.forms[0].submit();
						}	
					}
				}
				xmlHttp.open("GET",url,true);
				xmlHttp.send(null);
				
			}


/********* End Active Deactive CategoryName Update functions *********/
/********* Start Image Upload functions *********/

	function funImageUpload(dom_int,category_id,dealid)
			{
				document.submitForm.dealId.value = dealid;
		    		document.submitForm.categoryId.value = category_id;
		    		document.submitForm.Dom_Int.value=dom_int;
		    		document.submitForm.action="requestdisplay.do";
		            document.submitForm.submit();
				
			}


/********* End Image Upload functions *********/

