<%@ page import="ciit.*" %>
<%
    String  ids[]  =  request.getParameterValues("ID");
    CustomerBlb  obj = new CustomerBlb();
    for(String  id  :  ids)
    {
       int cid = Integer.parseInt( id ); 
       obj.deleteCustomers( cid );
    }
%>
<html>
<head><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
<body>
<jsp:include page="Header.jsp"></jsp:include>
  <br><br>
    <center>
      <h2> Customer's data Deleted - <%= ids.length %> </h2>
      <a href='Menu.jsp'> Menu </a>
    </center>
  <br><br>  
<jsp:include page="Footer.jsp"></jsp:include>
</body></html>