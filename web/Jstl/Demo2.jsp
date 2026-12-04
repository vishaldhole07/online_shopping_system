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
        String  process = "success"; 
        request.setAttribute("status", process);
    %>
    <c:choose>
        <c:when test="${status == 'success'}">
            <c:redirect url="../Menu.jsp" />
        </c:when>
        <c:otherwise>
            <c:redirect url="../Login.jsp" />
        </c:otherwise>
    </c:choose>    

 </center>
 </body>
</html>
