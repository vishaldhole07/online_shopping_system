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
        
        <%
            String list = "A,B,C";
            request.setAttribute("List", list );
        %>

    <h2>List:</h2>
    <c:forTokens var="let" items="${List}" delims="," >
        <h2> ${ let } </h2>
    </c:forTokens>
    <hr>
        
       
 </center>
 </body>
</html>
