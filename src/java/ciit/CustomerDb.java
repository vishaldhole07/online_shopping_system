package ciit;
/**
 * @author S.Brahmankar Sir < 9011501192 | ciit_nagpur@yahoo.com >
 */
public class CustomerDb 
{
    private int     CID; 
    private String NAME;
    private String ADDRESS;
    private int     MEMBERSHIP;
    private String GENDER;
    private int     SALARY;
    private String USERNAME;
    private String PASSWORD;

    public int getCID() {
        return CID;
    }

    public void setCID(int CID) {
        this.CID = CID;
    }    
    
    public String getNAME() {
        return NAME;
    }

    public void setNAME(String NAME) {
        this.NAME = NAME;
    }

    public String getADDRESS() {
        return ADDRESS;
    }

    public void setADDRESS(String ADDRESS) {
        this.ADDRESS = ADDRESS;
    }

    public int getMEMBERSHIP() {
        return MEMBERSHIP;
    }

    public void setMEMBERSHIP(int MEMBERSHIP) {
        this.MEMBERSHIP = MEMBERSHIP;
    }

    public String getGENDER() {
        return GENDER;
    }

    public void setGENDER(String GENDER) {
        this.GENDER = GENDER;
    }

    public int getSALARY() {
        return SALARY;
    }

    public void setSALARY(int SALARY) {
        this.SALARY = SALARY;
    }

    public String getUSERNAME() {
        return USERNAME;
    }

    public void setUSERNAME(String USERNAME) {
        this.USERNAME = USERNAME;
    }

    public String getPASSWORD() {
        return PASSWORD;
    }

    public void setPASSWORD(String PASSWORD) {
        this.PASSWORD = PASSWORD;
    }
    
    
}
