<%
try
{
	String url=request.getRequestURL().toString();
	int length=url.lastIndexOf("/");
	String finalurl=url.substring(0,length);
	if(finalurl.endsWith("WEB-INF"))
	{
		finalurl = finalurl.substring(0,finalurl.indexOf("/WEB-INF"));
	}
	if (session.getAttribute("HomeURLString")==null)
		session.removeAttribute("HomeURLString");
	
	session.setAttribute("HomeURLString", finalurl);
	
%>
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean"%>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html"%>
<!doctype html>
<html>
	<head>
		<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
		<title>OariHolidays</title>
		
		
		<script type="text/javascript">
		
		/**
		 * Get the URL parameters
		 * source: https://css-tricks.com/snippets/javascript/get-url-variables/
		 * @param  {String} url The URL
		 * @return {Object}     The URL parameters
		 */
		var getParams = function (url) {
			var params = {};
			var parser = document.createElement('a');
			parser.href = url;
			var query = parser.search.substring(1);
			var vars = query.split('&');
			for (var i = 0; i < vars.length; i++) {
				var pair = vars[i].split('=');
				params[pair[0]] = decodeURIComponent(pair[1]);
			}
			return params;
		};
		
		function doAutomaticLogin(){
			console.log(getParams(window.location.href));
			var username = getParams(window.location.href).username;
			var partnerId = getParams(window.location.href).partnerId;
			
		/* 	window.document.forms[0].action = "automaticLogin.do";
			window.document.forms[0].submit(); */
			
		}
		
		</script>
</head>			
			
		
	<body onload="doAutomaticLogin()">
		<form>
		
		</form>
	</body>
	<div class="">
	<footer class="footer-box">
		<jsp:include page="/WEB-INF/include-scripts.jsp"/>
	</footer>
</div>
</html>

<%
}
catch(Exception t)
{
	t.printStackTrace();
}
%>