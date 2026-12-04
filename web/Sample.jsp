<!DOCTYPE html>
<html>
    <head>
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Sample</h1>
        <%!   
              String msg = "ONLINE SHOPPING";
        %>
        <h1>Processing</h1>
        
        <%
              msg = msg.toUpperCase();
        %>
        
        <h1>Output</h1>
        msg = <%=  msg %>
        
    </body>
</html>
