package ciit;
import  java.util.Comparator;
/**
 * @author S.Brahmankar Sir < 9011501192 | ciit_nagpur@yahoo.com >
 */
public class SortingLogic   implements Comparator
{
    @Override
    public int compare(Object o1, Object o2) 
    {
       Customer c1 = (Customer) o1;
       Customer c2 = (Customer) o2;
       return (c1.getId() - c2.getId() );
    }
  
}
