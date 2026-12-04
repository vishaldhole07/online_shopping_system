<html>
    <head>
        <title>Customer Report Criteria</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    </head>
    <body>
        <jsp:include page="Header.jsp"></jsp:include>
        <center><h1>Criteria</h1>        </center>
        <form  action="CustomerReport1.jsp"  method="post">
            <table border="1" align="center" bordercolor="#D7DBDD" cellspacing='0' cellpadding='3'>
            <tr>    
            <td>Membership </td><td> <select  name="MTYPE">
                                                      <option value="0">Select</option> 
                                                      <option value="1">Platinum</option> 
                                                      <option value="2">Gold</option> 
                                                      <option value="3">Silver</option> 
                                                    </select></td>
            </tr>
            <tr>
                <td>Gender</td>        <td><input type="radio" name="GENDER" value="M"> Male    <br>
                                                      <input type="radio" name="GENDER" value="F">  Female </td>
            </tr>
            <tr>
            <td>Salary</td>          <td> <input type="text" name="SALARY" value=0>  </td>
            </tr>
            <tr>
            <td>Address</td>         <td><input type="text" name="ADDRESS" > </td>
            </tr>
            <tr >
                <td colspan="2" align="center">  <input type="submit" value="Show"> </td>         
            </tr>
            </table>
        </form>
        <br>
        <center> <a href='Menu.jsp'> Menu </a> </center>    
        <br><br>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>


