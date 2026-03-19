package test;
import java.sql.*;
public class StudentLoginDAO 
{
	public StudentBean sb = null;
    public StudentBean login(String rollno)
    {
    	try {
    		Connection con = DBConnection.getCon();//Accessing Connection reference
    		PreparedStatement ps = con.prepareStatement
    				("select * from Students71 where rollno=?");
    		ps.setString(1, rollno);
    		ps.executeUpdate();
    		ResultSet rs = ps.executeQuery();
    		if(rs.next()) {
    			sb = new StudentBean();//Bean Object
    			sb.setRollNo(rs.getString(1));
    			sb.setName(rs.getString(2));
    			sb.setCourse(rs.getString(3));
    			sb.setTotMarks(rs.getInt(4));
    			sb.setPer(rs.getFloat(5));
    			sb.setResult(rs.getString(6));
    			sb.getMk().setCoreJava(rs.getInt(2));
    			sb.getMk().setAdvJava(rs.getInt(3));
    			sb.getMk().setUi(rs.getInt(4));
    			sb.getMk().setDb(rs.getInt(5));
    			sb.getMk().setTools(rs.getInt(6));
    		}
    	}catch(Exception e) {
    		e.printStackTrace();
    	}
    	return sb;
    }
}
