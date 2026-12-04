<!DOCTYPE html>
<html>
    <head>
        <title>JSP Welcome Page</title>
        <head><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
    </head>
    <body>
        <jsp:include page="Header.jsp"></jsp:include>
        <marquee hspace="300" bgcolor="#E8DAEF" scrollamount="3"><b>
            Shop the Latest Trends: Unleash Your Style Today! &nbsp;&nbsp;
            Discover Unbeatable Deals: Elevate Your Shopping Experience! </b>
        </marquee>
        <br><br>
        <center>
        <a href="Sample.jsp"><b> Sample Page </b></a>            &nbsp;&nbsp;&nbsp;
        <a href="Login.jsp"><b> Login </b></a>                   &nbsp;&nbsp;&nbsp;
        <a href="Registration.jsp"><b> New Registration </b></a> &nbsp;&nbsp;&nbsp;
        <br><br>
        <img src="./images/banner_1344x544.jpg" height="250">
       </center>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>
