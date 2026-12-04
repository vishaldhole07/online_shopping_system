<jsp:useBean       id="cdb"      class="ciit.CustomerReportCriteria1Db"   scope="request"></jsp:useBean>
<jsp:setProperty  name="cdb"  property="*"></jsp:setProperty>   
<jsp:useBean  class="ciit.CustomerBlb"  id="cblb" scope="request"></jsp:useBean>

<html>
    <head><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
<body>
<jsp:include page="Header.jsp"></jsp:include>
<center><h1> Customer Report </h1></center>
<form action="RegistrationForUpdate.jsp"  method="post">
<table  bordercolor="#D7DBDD" border="1" cellspacing="0" cellpadding="2" align="center"> 
   <tr bgcolor="yellow"><td>Select</td><td>ID</td><td>NAME</td><td>ADDRESS</td><td>MEMBERSHIP</td><td>GENDER</td><td>SALARY</td>
                        <td>USERNAME</td><td>PASSWORD</td></tr>    
<%
    java.util.TreeSet  data = cblb.getCustomerData( cdb );
    for(Object obj  :  data)
    {
       ciit.Customer c = (ciit.Customer)  obj;
       out.println("<tr>"
                 + "<td> <input type='radio'  name='ID' value='"+c.getId()+"'> </td>    "
                 + "<td>"+c.getId()+"</td> <td><font color='navy'><b>"+c.getName()+"</b></font></td> <td>"+c.getAddress()+"</td>"
                 + "<td>"+c.getMembership()+"</td> <td>"+c.getGender()+"</td> <td>"+c.getSalary()+"</td>"
                 + "<td>"+c.getUsername()+"</td> <td>"+c.getPassword()+"</td>  </tr>");
    }
%>
<tr><td colspan="9" align="center">  
              <input type="submit"  value="Show">
       </td></tr>
</table>
</form>
<br>
    <center><a href='Menu.jsp'> Menu </a> </center>
<br><br>
<jsp:include page="Footer.jsp"></jsp:include>