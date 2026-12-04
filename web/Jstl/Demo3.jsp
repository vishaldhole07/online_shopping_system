<%@ taglib uri="http://java.sun.com/jsp/jstl/functions"  prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core"       prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"        prefix="fmt" %>


<%@page contentType="text/html" import="java.util.*" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
<center>        
<hr>
    <a href="<c:url value='A.jsp' />">About Us</a>       <br>
    <a href="<c:url value='B.jsp' />">Contact Us</a>      <br>
   
    <a href="<c:url value='products.jsp'>
               <c:param name='category' value='electronics' />
               <c:param name='sort'     value='price' />
             </c:url>"
    >
        View Electronics
    </a>                                                     <br>
<hr>  
</center>
 </body>
</html>
