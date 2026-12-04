<jsp:useBean  class="ciit.CustomerDb"   id="db"  scope="request"></jsp:useBean>
<jsp:setProperty name="db"  property="*"></jsp:setProperty>
<jsp:useBean  class="ciit.CustomerBlb"   id="blb"  scope="request"></jsp:useBean>
<jsp:include page="Header.jsp"></jsp:include>

<html>
    <head>
        <title>Registration </title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    </head>
    <body>
<center>
<%  /*
    System.out.println("UpdateRegistion   id = " + db.getCID()   );
    System.out.println("UpdateRegistion   id = " + db.getNAME()   );
    System.out.println("UpdateRegistion   id = " + db.getADDRESS()  );
    System.out.println("UpdateRegistion   id = " + db.getMEMBERSHIP()  );
    System.out.println("UpdateRegistion   id = " + db.getGENDER()  );
    System.out.println("UpdateRegistion   id = " + db.getSALARY()  );
    System.out.println("UpdateRegistion   id = " + db.getUSERNAME()  );
    System.out.println("UpdateRegistion   id = " + db.getPASSWORD()   );   */
    
    int id = blb.updateCustomer(db);
    if(id > 0){
       out.println("<h1>Registration Details Updated Successfully</h1>");       
    }else{
        out.println("<h1>Unable to Update Registration Details</h1>");
    }
%>
<a href='Menu.jsp'> Menu </a>"
</center>
<jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>

