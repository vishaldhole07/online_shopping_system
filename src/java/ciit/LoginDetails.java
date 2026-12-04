package ciit;
import  java.sql.*;
public class LoginDetails 
{
   //public int checkLogin(String u, String p)          
  public int checkLogin(LoginDb  obj)                 
  { 
    int id = 0;  
    //System.out.println( u +" - " + p  );
    Connection con = MyOracleConnection.getConnection();
    try{
    Statement  st = con.createStatement();
    String sql = "Select Id from  customer_mast where username = '" + obj.getUSERNAME() +"'"  +
                    " and password = '"+obj.getPASSWORD()+"'"  ;
    System.out.println( sql );                
    ResultSet  rs = st.executeQuery(sql );
    if( rs.next() )
    {
      id = rs.getInt("Id");
    }
    }catch(SQLException  e) {  e.printStackTrace();  }
    return id;
  }
}
