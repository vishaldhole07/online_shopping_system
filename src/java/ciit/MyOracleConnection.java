package ciit;
import java.sql.*;
public class MyOracleConnection 
{
  public static Connection getConnection() 
  {
    Connection  con =  null;
    try{  
          Class.forName("oracle.jdbc.driver.OracleDriver");
          String url = "jdbc:oracle:thin:@127.0.0.1:1521:XE";
          con = DriverManager.getConnection(url,"vishal", "v");
       }catch(Exception  e)
        {
          e.printStackTrace();
        }
    return con;       
   }
}