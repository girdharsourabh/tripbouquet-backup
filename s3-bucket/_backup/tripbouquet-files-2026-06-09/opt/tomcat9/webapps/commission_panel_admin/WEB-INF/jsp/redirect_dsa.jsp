<html>
	<head>

	</head>
	<%
		try {
			String w_url = request.getRequestURL().toString();
			String newurl = w_url.substring(7, w_url.length());
			int length = newurl.indexOf("/");
			w_url = "http://" + newurl.substring(0, length);
			//String url_Code = "index.do";
	%>
	<body>
		<form name="frmPyament" method="post"
			action="<%=w_url%>/CorporateAdmin_v5_Cleanup_new/index.do">
			<input type="hidden" value="<%=request.getAttribute("partnerid").toString() %>" name="partnerid"/>
			<input type="hidden" value="<%=request.getAttribute("username").toString() %>" name="Username"/>
			<script>
			document.frmPyament.submit();
		</script>
		</form>
	</body>
	<%
		//session.invalidate();
		} catch (Exception tt) {
			tt.printStackTrace();
		}
	%>
</html>