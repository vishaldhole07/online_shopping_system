<%@ taglib uri="http://java.sun.com/jsp/jstl/functions"  prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core"       prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"        prefix="fmt" %>


<%@page contentType="text/html" import="java.util.*, java.text.SimpleDateFormat" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP  xdcf,./JspDemoProject
            
    </head>
    <body>

<h2>
<%
    List<String> data = Arrays.asList("Amit", "Dinesh", "Ganesh");
    request.setAttribute("data", data);
%>
<c:set var="myString" value="Hello , World!" ></c:set>

<%-- Length Function --%>
Length of string        : ${fn:length(myString)}<br>

<%-- Substring Functions --%>
Substring (0, 5)        : ${fn:substring(myString, 0, 5)}<br>
Substring After ","     : ${fn:substringAfter(myString, ",")}<br>
Substring Before ","    : ${fn:substringBefore(myString, ",")}<br>

<%-- String Conversion Functions --%>
Uppercase               : ${fn:toUpperCase(myString)}<br>
Lowercase               : ${fn:toLowerCase(myString)}<br>
Trimmed String          : "${fn:trim("  Hello  ")}"<br>

<%-- String Replacement Functions --%>
Replaced String         : ${fn:replace(myString, "World", "Jstl - World!")}<br>
Starts With "Hello"     : ${fn:startsWith(myString, "Hello")}<br>
Ends With "!"           : ${fn:endsWith(myString, "!")}<br>

<%-- String Searching Functions --%>
Contains "World"         : ${fn:contains(myString, "World")}<br>
Index of "W"            : ${fn:indexOf(myString, "W")}<br>

<%-- Collection Functions --%>
List Size               : ${fn:length(data)}<br>
Contains "Ganesh"       : ${fn:contains(data, "Ganesh")}<br>

</h2>         </center>
 </body>
</html>
