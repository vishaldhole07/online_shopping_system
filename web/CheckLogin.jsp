<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies
    
    if ( ! "POST".equalsIgnoreCase( request.getMethod() ) ) 
    {
      response.sendRedirect("Login.jsp?msg=Invalid Access");
    }
%>

<jsp:useBean  class="ciit.LoginDetails" id="ld" scope="request" ></jsp:useBean> 
<jsp:useBean  class="ciit.LoginDb" id="db" scope="request" ></jsp:useBean> 
<jsp:setProperty name="db"   property="*"></jsp:setProperty>
<%           
      int lid = ld.checkLogin( db );  //3
      if( lid > 0 ) 
      {
             request.getSession(true);
             session.setAttribute("lid", new Integer( lid) );
             response.sendRedirect("Menu.jsp");
      }
      else
      {
             response.sendRedirect("Login.jsp?msg=Invalid Username or Password");
      }
%>

