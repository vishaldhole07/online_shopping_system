<html>
    <head>
        <title>Registration </title>
        <head><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
    </head>
    <body>
        <jsp:include page="Header.jsp"></jsp:include>
        <center><font color="blue" size="5">Registration Form</font><br></center>
        <form action="SaveRegistration.jsp" method="get">
        <table border="1" bordercolor="#D7DBDD" cellspacing="0" cellpadding="4" align="center" >
            <tr> <td>NAME</td>          <td> <input type="text" name="NAME" maxlength="15" size="15" >  </td> </tr>
            <tr> <td>ADDRESS</td>       <td> <textarea rows="4" cols="30" name="ADDRESS"></textarea>  </td> </tr>
            <tr> <td>MEMBERSHIP</td>    <td> <select name="MEMBERSHIP">
                                              <option value="">No Membership</option>
                                              <option value="1">Platinum</option>
                                              <option value="2">Gold</option>
                                              <option value="3">Silver</option>
                                            </select>                  
                                        </td> </tr>
            <tr> <td>GENDER</td>        <td> <input type="radio" name="GENDER" value="M"> Male  <br>
                                             <input type="radio" name="GENDER" value="F"> Female  </td> </tr>
            <tr> <td>SALARY</td>        <td> <input type="text" name="SALARY">  </td> </tr>
            <tr> <td>USERNAME</td>          <td> <input type="text" name="USERNAME" maxlength="8" size="15">  </td> </tr>
            <tr> <td>PASSWORD</td>          <td> <input type="password" name="PASSWORD" maxlength="8" size="15">  </td> </tr>
            <tr> <td colspan="2" align="center">
                    <input type="submit" value="Submit">
                 </td> 
            </tr>             
        </table>
        <br>
        <center> <a href='Menu.jsp'> Menu </a> </center>    
        </form>
        <jsp:include page="Footer.jsp"></jsp:include>        
    </body>
</html>
