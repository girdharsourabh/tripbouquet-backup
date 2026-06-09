<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>

<%

try
{
	String dealIdNotFound="";
	String categoryIdNotFound="";
	
	if(request.getAttribute("dealIdNotFound")!=null)
	{
		dealIdNotFound=request.getAttribute("dealIdNotFound").toString();
	}
	if(request.getAttribute("categoryIdNotFound")!=null)
	{
		categoryIdNotFound=request.getAttribute("categoryIdNotFound").toString();
	}
%>

<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		
        <title>Oari Entry Package - Deal Copy Page</title>
		<link href="./styles/reset.css" rel="stylesheet" type="text/css" />
		<link href="./styles/style.css" rel="stylesheet" type="text/css" />
		<link href="./styles/custom-theme/jquery-ui-1.10.3.custom.min.css" rel="stylesheet" type="text/css" />
		<link href="./styles/package-admin-styles.css" rel="stylesheet" type="text/css" />
		
		<script type="text/javascript" src="scripts/prototype.js"></script>
		<script type="text/javascript" src="scripts/ReusableAjax.js"></script>
				
		<script type="text/javascript" src="scripts/jquery-1.10.2.min.js"></script>
		<script type="text/javascript" src="./scripts/jquery.bpopup.min.js"></script>
		<script type="text/javascript" src="./scripts/tooltop.js"></script>
		
		<script>
			   
			    function validate()
			    {
			    	var regexDealid=/^[0-9]{1,}$/;
			    	var regexPackType=/^[DI]{1}$/;
			    	
			    	if(document.submitForm.deal_id.value=="")
			    	{	
			    		alert("PLEASE ENTER DEAL ID !!")
			    		document.submitForm.deal_id.focus();
			    		return false;
			    	}
			    	if(!regexDealid.test(document.submitForm.deal_id.value))
					{
						alert("DEAL ID CAN BE ONLY NUMBERS !!!");
						document.submitForm.deal_id.focus();
			    		return false;
					}
			    	if(document.submitForm.category_id.value=="")
			    	{	
			    		alert("PLEASE ENTER CATEGORY ID !!")
			    		document.submitForm.category_id.focus();
			    		return false;
			    	}
			    	if(!regexDealid.test(document.submitForm.category_id.value))
					{
						alert("CATEGORY ID CAN BE ONLY NUMBERS !!!");
						document.submitForm.category_id.focus();
			    		return false;
					}
			    	if(document.submitForm.package_type.value=="")
			    	{	
			    		alert("PLEASE ENTER PACKAGE TYPE  !!")
			    		document.submitForm.package_type.focus();
			    		return false;
			    	}
			    	if(!regexPackType.test(document.submitForm.package_type.value))
					{
						alert("PACKAGE TYPE CAN BE ONLY D or I !!!");
						document.submitForm.package_type.focus();
			    		return false;
					}
			    	return true;
			    }
		</script>
		<style type="text/css">
			input[type=text] {
				padding: 5px 7px;
				margin-bottom:7px;
			}
			
			table td {
				padding-right: 10px;
			}
		</style>
		
	</head>
	<body>
		<jsp:include page="/WEB-INF/package_header.jsp"></jsp:include>
		<%
		if (session.getAttribute("logdeIn") == null && !session.getAttribute("logdeIn").toString().equals("lOgdEIn@UsEr")) {
			return;
		}
		%>
		<div class="page-content" style="min-height:60vh">
			<div class="wrapper">
				<br><br>
				<table align="center">
					<tr>
						<td>
							<font style="font-size: 50px;"><strong>Deal Copy</strong></font><br><br><br>
							<%
								if(!dealIdNotFound.isEmpty())
								{
							%>
									<span style="color: red"><strong><%=dealIdNotFound%></strong></span>
							<%
								}
								else if(!categoryIdNotFound.isEmpty())
								{
							%>
									<span style="color: red"><strong><%=categoryIdNotFound%></strong></span>
							<%		
								}
							%>
							<span style="color: red"></span>
							<form id="submitForm" name="submitForm" method="post" action="DealCopy.do" onsubmit="javascript:return validate()">
								<table align="center">
									<tr>
										<td>* DEAL ID :</td>
										<td><input type="text" name="deal_id" id="deal_id"></td>
									</tr>
									<tr>
										<td>* CATEGORY ID : </td>
										<td><input type="text" name="category_id" id="category_id"></td>
									</tr>
									<tr>
										<td>* PACKAGE TYPE ( D or I )</td>
										<td><input type="text" name="package_type" id="package_type"></td>
									</tr>
									<tr>
										<td height="10px">
										</td>
									</tr>
									<tr>
										<td height="10px">
										</td>
									</tr>
									<tr>
										<td><input type="reset" class="button" value="RESET"></td>
										<td><input type="submit" class="button" value="COPY DEAL"></td>
									</tr>
									
								</table>
								
							</form>
						</td>
					</tr>
				</table>
				
					
			</div>
			</div>
			
		
        <jsp:include page="/WEB-INF/footer.jsp" ></jsp:include>
	</body>
</html>
<%
}catch(Exception e){
	e.printStackTrace();
}
%>