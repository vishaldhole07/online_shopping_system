<html>
    <head>
        <title>Login</title>
        <head>
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <script>
            function validateForm() 
            {
              const username = document.getElementById('USERNAME').value;
              const password = document.getElementById('PASSWORD').value;

              if (username.trim() === "") {
                alert("Username is required.");
                document.LOGIN.USERNAME.focus();
                return false;
              }
              if (username.length < 2 || username.length > 20) {
                alert(username.length);
                alert("Username must be between 2 and 12 characters long.");
                document.LOGIN.USERNAME.focus();
                return false;
              }
              if (password.trim() === "") {
                alert("Password is required.");
                document.LOGIN.PASSWORD.focus();
                return false;
              }
              if (password.length < 2 || password.length > 20) {
                alert("Password must be between 2 and 12 characters long.");
                document.LOGIN.PASSWORD.focus();
                return false;
              }
            return true; // Form is valid
        }
        </script>
        </head>
        
    </head>
    <body>
        <jsp:include page="Header.jsp"></jsp:include>
        <center>
        <h1>Login Details</h1>        
        <form name="LOGIN" action="CheckLogin.jsp"  method="post" onsubmit="return validateForm()">
            <table border="1" bordercolor="#D7DBDD" cellspacing="0" cellpadding="4">
                <tr> <td> Username </td>
                        <td><input id="USERNAME" type="text"          name="USERNAME" required>  </td>
                </tr>
                <tr> <td> Password </td>
                        <td><input id="PASSWORD" type="password"  name="PASSWORD" >  </td>
                </tr>
                <tr> <td colspan="2" align="center">  
                           <input type="submit" value="Login">  
                     </td>                        
                </tr>
            </table>        
            <%
                String msg = request.getParameter("msg");
                if (msg != null)
                {
            %>
                  <p style="color: red;">  <%= msg %>   </p>
            <%
                }
            %>
        </form>        
        <br>
        <a href='index.jsp'> Home Page </a>
        <br><br><br>
        </center>    
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>
