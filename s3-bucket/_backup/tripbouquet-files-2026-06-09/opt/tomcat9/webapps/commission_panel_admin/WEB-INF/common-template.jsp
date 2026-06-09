<%@ taglib prefix="bean" uri="/WEB-INF/tlds/struts-bean.tld"%>
<%@ taglib prefix="html" uri="/WEB-INF/tlds/struts-html.tld"%>
<%@ taglib prefix="logic" uri="/WEB-INF/tlds/struts-logic.tld"%>
<%@ taglib prefix="pg" uri="/WEB-INF/tlds/pager-taglib.tld"%>
<%
	String partnerid=session.getAttribute("partnerid").toString();
	String ss=session.getAttribute("keywhitelabel").toString();
%>
<%
String site_title = "";
if(session.getAttribute("site_title")!=null)
{
     site_title = session.getAttribute("site_title").toString();
}
%>
<!doctype html>
<html>
<head>
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<%if(!"".equalsIgnoreCase(site_title)){%>
  	    <title><%= site_title %></title>
	<%}%>
</head>
<body>
<div class="container">
	<header>
		<jsp:include page="/WEB-INF/include-styles.jsp"/>
		<jsp:include page="/WEB-INF/header.jsp"/>
	</header>
</div>
<main>
	<div class="container">
  		<div class="row">
  			<div class="col-md-12">
  				<table class="datatable table table-bordered table-striped">
  					<thead>
  						<tr>
  							<th></th>
  						</tr>
  					</thead>
  					<tbody>
  						<tr>
  							<td></td>
  						</tr>
  					</tbody>
  				</table>
  			</div>
  		</div>
	</div>
</main>
<div class="">
	<footer class="footer-box">
		<jsp:include page="/WEB-INF/footer.jsp"/>
		<jsp:include page="/WEB-INF/include-scripts.jsp"/>
		<%-- <jsp:include page="/WEB-INF/include-scripts-arzoo.jsp"/> --%>
	</footer>
</div>
</body>
</html>