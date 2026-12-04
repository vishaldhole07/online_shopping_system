<%@ page language="java" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies
    
    Integer lid = (Integer) session.getAttribute("lid");
    if (lid == null) {
        response.sendRedirect("Login.jsp?msg=Please login first");
        return;
    }
%>

<html>
    <head>
        <title>Menu</title>
        <head><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
    </head>
    <body>
        <jsp:include page="Header.jsp"></jsp:include>
        <center><font color="navy" size="5"><b> Menu </b></font></center>
        <table border="1" align="center" bordercolor="#D7DBDD" cellspacing="0">
            <tr><td> <a href="Registration.jsp">New Customer</a> </td></tr>
            <tr><td> <a href="CustomerReportCriteriaForUpdate.jsp">Update Customer</a> </td></tr>
            <tr><td> <a href="CustomerReportCriteriaForDelete.jsp">Delete Customer</a> </td></tr>
            <tr><td> <a href="CustomerReportCriteria1.jsp">Customer Report</a> </td></tr>
            <tr><td> <a href="Logout.jsp">Logout</a> </td></tr>            
        </table>
        <br>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>
