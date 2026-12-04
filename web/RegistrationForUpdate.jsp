<%@ page   import="ciit.*" %>
<jsp:useBean  class="ciit.CustomerBlb"  id="blb" scope="request"></jsp:useBean>
<%
    int  id = Integer.parseInt( request.getParameter("ID")  );
    Customer co =    blb.getCustomerData(id);
    int cid         =   co.getId();
    String cname =   co.getName();
    String addr    =   co.getAddress();
    int mt          =   co.getMtype();
    String gen    =   co.getGender();
    int sal         =   co.getSalary();
    String user   =   co.getUsername();
    String pass   =   co.getPassword();
%>


<html>
    <head>
        <title>Registration </title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    </head>
    <body>
        <jsp:include page="Header.jsp"></jsp:include>
        <center><font color="blue" size="5">Registration Form</font><br></center>
        <form action="UpdateRegistration.jsp" method="post">
        <table border="1" bordercolor="silver" cellpadding="0" cellspacing="0" align="center" >
            <tr> <td colspan="2"> <input type="hidden" name="CID" value="<%= cid %>" >  </td> </tr>
        <tr> <td>NAME</td>          <td> <input type="text" name="NAME" maxlength="15" size="15" value="<%=  cname %>">  </td> </tr>
            <tr> <td>ADDRESS</td>       <td> <textarea rows="4" cols="30" name="ADDRESS"><%= addr %></textarea>  </td> </tr>
            <tr> <td>MEMBERSHIP</td>    <td> <select name="MEMBERSHIP">
                                              <option value="">No Membership</option>
                                              <option value="1">Platinum</option>
                                              <option value="2">Gold</option>
                                              <option value="3">Silver</option>
                                            </select>                  
                                        </td> </tr>
            <tr> <td>GENDER</td>        <td> <input type="radio" name="GENDER" value="M">Male  <br>
                                             <input type="radio" name="GENDER" value="F">Female  </td> </tr>
            <tr> <td>SALARY</td>        <td> <input type="text" name="SALARY" value="<%= sal %>">  </td> </tr>
            <tr> <td>USERNAME</td>          <td> <input type="text" name="USERNAME" maxlength="8" size="15" value="<%= user %>">  </td> </tr>
            <tr> <td>PASSWORD</td>          <td> <input type="password" name="PASSWORD" maxlength="8" size="15" value="<%= pass %>">  </td> </tr>

            <tr> <td colspan="2" align="center">
                    <input type="submit" value="Update">
                 </td> 
            </tr>             
        </table>
            
        </form>
        <jsp:include page="Footer.jsp"></jsp:include>
        
    </body>
</html>
