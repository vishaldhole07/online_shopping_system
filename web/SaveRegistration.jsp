<jsp:useBean     class="ciit.CustomerDb"   id="db"  scope="request"></jsp:useBean>
<jsp:setProperty name="db"  property="*"></jsp:setProperty>
<jsp:useBean     class="ciit.CustomerBlb"   id="blb"  scope="request"></jsp:useBean>
<jsp:include     page="Header.jsp"></jsp:include>

<html>
    <head><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
<body>    
<center>
<%
    int id = blb.saveCustomer(db);
    if(id > 0){
       out.println("<h1>Registration Done Successfully with Id <font color='blue'>"+ id +"</font></h1>");
    }else{
        out.println("<h1>Unable to Register Customer</h1>");
    }
%>
<a href='Menu.jsp'> Menu </a>
</center>
<jsp:include page="Footer.jsp"></jsp:include>
</body></html>