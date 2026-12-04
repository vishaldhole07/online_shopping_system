package ciit;
import java.sql.*;
import  java.util.*;
/**
 * @author S.Brahmankar Sir < 9011501192 | ciit_nagpur@yahoo.com >
 */
public class CustomerBlb 
{
   public void deleteCustomers(int  cid) throws SQLException
    {
       int  nid = 0;
       try{ 
            Connection con = MyOracleConnection.getConnection();
            Statement   st   = con.createStatement();
            String sql = "Delete  Customer_Mast  Where Id = " + cid ;
            System.out.println( sql );
            st.execute(sql);
       }catch(SQLException  e) {  e.printStackTrace(); }     
    }     
   public TreeSet  getCustomerData(CustomerReportCriteria1Db     db)
   {
      TreeSet  cdata = new  TreeSet(  new SortingLogic() );
      try{
            Connection  con = MyOracleConnection.getConnection();
            Statement    st   = con.createStatement();
            String sql = "Select cm.ID , cm.Name, cm.address, cm.mtype , "
                         + " mtm.name  membership, cm.gender, cm.salary, " +
                           " cm.username, cm.password " +
                           " From   Customer_Mast  cm, mem_type_mast  mtm" +
                           " Where  cm.mtype = mtm.id(+)     ";
            if( db.getMTYPE() > 0 )
            {
               sql = sql + " And  Mtype = " + db.getMTYPE();
            }
            if( db.getGENDER() != null )
            {
               sql = sql + " And  Gender = '" + db.getGENDER()+"'";
            }
            if( db.getSALARY() > 0)
            {
               sql = sql + " And  Salary >= " + db.getSALARY();
            }
             if( db.getADDRESS() != null )
            {
               sql = sql + " And  Address Like  '%" + db.getADDRESS() +"%' ";
            }
            System.out.println( sql );
            
            ResultSet    rs   =  st.executeQuery(sql);
            while( rs.next()  )
            { // ID NAME ADDRESS MTYPE MEMBERSHIP GENDER SALARY USERNAME PASSWORD
               Customer  c = new Customer();
               c.setId( rs.getInt("ID")  );
               c.setName( rs.getString("NAME") );
               c.setAddress( rs.getString("ADDRESS") );
               c.setMtype( rs.getInt("MTYPE") );
               c.setMembership( rs.getString("MEMBERSHIP"));
               c.setGender( rs.getString("GENDER") );
               c.setSalary( rs.getInt("SALARY"));
               c.setUsername( rs.getString("USERNAME"));
               c.setPassword(rs.getString("PASSWORD"));                             
               cdata.add( c );
            }
           }catch(Exception  e)
            {
              e.printStackTrace();
            }
      return  cdata;
   }    
  public int saveCustomer(CustomerDb  object) throws SQLException
    {
       int  nid = 0;
      // try{ 
            Connection con = MyOracleConnection.getConnection();
            CallableStatement  cs = con.prepareCall("{ ?  =  call SaveRegistration(?,?,?,?,?,?,?) }");
            cs.registerOutParameter(1, Types.INTEGER);   // output
            cs.setString(2, object.getNAME()  );
            cs.setString(3, object.getADDRESS()  );
            cs.setInt(4,      object.getMEMBERSHIP()  );
            cs.setString(5, object.getGENDER()  );
            cs.setInt(6,      object.getSALARY() );
            cs.setString(7, object.getUSERNAME() );
            cs.setString(8, object.getPASSWORD()  );
            cs.executeUpdate();          // stored program execute
            nid = cs.getInt(1);
      // }catch(SQLException  e) {  e.printStackTrace(); }
      return nid;
    }
  public Customer  getCustomerData( int cid ) throws SQLException
    {
       int  eid = 0;
       Customer  c = null;
       try{ 
            Connection con = MyOracleConnection.getConnection();
            Statement  st = con.createStatement();
            String sql =" Select cm.ID , cm.Name, cm.address, cm.mtype , " +
                           " mtm.name  membership, cm.gender, cm.salary, " +
                           " cm.username, cm.password " +
                           " From   Customer_Mast  cm, mem_type_mast  mtm" +
                           " Where  cm.mtype = mtm.id(+)     " +
                           " And  cm.id = " + cid;
            System.out.println( sql );
            ResultSet  rs  =  st.executeQuery( sql );
            rs.next();
               c = new Customer();
               c.setId(               rs.getInt("ID")                  );
               c.setName(           rs.getString("NAME")        );
               c.setAddress(      rs.getString("ADDRESS")    );
               c.setMtype(         rs.getInt("MTYPE")             );
               c.setMembership(rs.getString("MEMBERSHIP"));
               c.setGender(       rs.getString("GENDER")     );
               c.setSalary(        rs.getInt("SALARY")            );
               c.setUsername(   rs.getString("USERNAME")   );
               c.setPassword(    rs.getString("PASSWORD")   );                                            
       }catch(SQLException  e)
        {  
            e.printStackTrace(); 
        }
      return c ;
    }  
  public int updateCustomer(CustomerDb  object) throws SQLException
    {
       int  cid = 0;
       try{ 
            Connection con = MyOracleConnection.getConnection();
            CallableStatement  cs = con.prepareCall("{ ?  =  call UpdateRegistration(?,?,?,?,?,?,?,?) }");
            cs.registerOutParameter(1, Types.INTEGER);   // output
            cs.setInt(2, object.getCID()  );
            cs.setString(3, object.getNAME()  );
            cs.setString(4, object.getADDRESS()  );
            cs.setInt(5,      object.getMEMBERSHIP()  );
            cs.setString(6, object.getGENDER()  );
            cs.setInt(7,      object.getSALARY() );
            cs.setString(8, object.getUSERNAME() );
            cs.setString(9, object.getPASSWORD()  );
            cs.executeUpdate();          // stored program execute
            cid = cs.getInt(1);
            System.out.println("ID from update customer = " + cid );
       }catch(SQLException  e) {  e.printStackTrace(); }
      return cid;
    }
  public static void main(String[] args)  throws SQLException{
        CustomerDb  db = new CustomerDb();
        db.setNAME("rohit");
        db.setADDRESS("laxminagar");
        db.setMEMBERSHIP(2);
        db.setGENDER("M");
        db.setSALARY(2000);
        db.setUSERNAME("rohit");
        db.setPASSWORD("india");
        
        //int i = saveRegistration(db);
        //System.out.println("id = " + i );
    }
}


/*
Create  Or Replace  Function SaveRegistration(name varchar,
                                                                    addr  varchar,
                                                                    mt      number,
                                                                    gen    char,
                                                                    sal     number,
                                                                    user   varchar,
                                                                    pass   varchar)    Return  Number
As
  newid  number(4);
Begin
  Select NVL( Max(ID) , 0) +1  into  newid  From Customer_Mast;

Insert  into  Customer_Mast
     (ID,NAME,ADDRESS,MTYPE,GENDER,SALARY,USERNAME,PASSWORD)
Values
     (newid, name, addr, mt, gen ,sal, user, pass);

If( Sql%Found )  Then
  return newid;
End If;

Exception
  when  others  then
   return 0;
End;
/

Create  Or Replace  Function UpdateRegistration(
                                                                    cid      number,
                                                                    cname varchar,
                                                                    addr  varchar,
                                                                    mt      number,
                                                                    gen    char,
                                                                    sal     number,
                                                                    user   varchar,
                                                                    pass   varchar)    Return  Number
As
  newid  number(4);
Begin
  
Update  Customer_Mast 
Set  Name = cname, Address = addr, Mtype = mt, Gender = gen, Salary = sal,
       Username= user , password = pass 
Where Id = cid;

If( Sql%Found )  Then
  return cid;
Else
  return 0;
End If;

Exception
  when  others  then
   return 0;
End;
/

*/