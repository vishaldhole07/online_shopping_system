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
<hr>

<c:set var="a" value="1234567.89" scope="request"/>
<c:set var="b" value="50" />

<fmt:formatNumber value="${a}" type="currency" currencySymbol="$"/>      <br>
<fmt:formatNumber value="${a}" type="currency" currencySymbol="£"/>      <br>
<fmt:formatNumber value="${a}" type="currency" currencySymbol="₹"/>      <br>

${b} = <fmt:formatNumber value="${b}" type="number"   /> % 

<hr>        
<%  
    java.util.Date today = new java.util.Date();  request.setAttribute("today" , today );
%>

1 : <fmt:formatNumber value="1234567.89" pattern="#,##0.00" />                        <br>
    <fmt:parseNumber  var="parsedNumber" value="1,234,567.89" pattern="#,##0.00" />   <br>
    
2 : Parsed number: ${parsedNumber}                                                    <br><br>

3 : <fmt:formatDate value="${ today }" pattern="yyyy-MM-dd" />                        <br><br>

    <fmt:setTimeZone value="GMT" />
4 : <fmt:formatDate value="${today}" pattern="yyyy-MM-dd HH:mm:ss" />                   <br>
    <fmt:parseDate var="parsedDate" value="2024-10-10" pattern="yyyy-MM-dd" />          <br>
    
5 : Parsed date: ${parsedDate}                                                          <br><br>

Note : you have messages.properties with entry   message = Welcome to CiiT               <br>
      <fmt:setBundle basename="ciit.messages" />
6 :   <fmt:message key="message" />   <br><br>

<hr>        
 </center>
 </body>
</html>
