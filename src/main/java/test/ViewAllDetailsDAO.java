package test;
import java.util.*;
import jakarta.servlet.http.HttpServletRequest;
import java.sql.*;

public class ViewAllDetailsDAO 
{
	static HttpServletRequest hs;
    public ArrayList<StudentBean> al = new ArrayList<StudentBean>();
    public StudentBean retrieve(Integer rollno)
    {
    	StudentBean sb =null;
    	try {
    		Connection con = DBConnection.getCon();//Accessing Connection Object
    		PreparedStatement ps1 = con.prepareStatement
    				("select * from Students71 where ROLLNO=?");
    		PreparedStatement ps2 = con.prepareStatement
    				("Select * from Mark71 where rollno=?");
    		
    	 
    	   ps1.setInt(1, rollno);
    	   ps2.setInt(1, rollno);
    	   ps1.executeUpdate();
    		ResultSet rs1 = ps1.executeQuery();
    		ResultSet rs2 = ps2.executeQuery();
    		if(rs1.next() && rs2.next())
    		{
    			sb = new StudentBean();//Bean Object
    			sb.setRollNo(rs1.getString(1));
    			sb.setName(rs1.getString(2));
    			sb.setCourse(rs1.getString(3));
    			sb.setTotMarks(rs1.getInt(4));
    			sb.setPer(rs1.getFloat(5));
    			sb.setResult(rs1.getString(6));
    			
    			sb.getMk().setCoreJava(rs2.getInt(2));
    			sb.getMk().setAdvJava(rs2.getInt(3));
    			sb.getMk().setUi(rs2.getInt(4));
    			sb.getMk().setDb(rs2.getInt(5));
    			sb.getMk().setTools(rs2.getInt(6));
    			
    		}//end of loop
    	}catch(Exception e) {
    		e.printStackTrace();
    	}
    	return sb;
    }
}
