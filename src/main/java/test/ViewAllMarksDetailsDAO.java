package test;

import java.sql.*;

public class ViewAllMarksDetailsDAO 
{
    public MarkBean retrieve(String rollno) 
    {
        MarkBean mark = null;
 
        String dbUrl = "jdbc:oracle:thin:@localhost:1521:xe"; 
        String dbUsername = "system"; 
        String dbPassword = "M1"; 
        
        String query = "SELECT COREJAVA, ADVJAVA, UI, DB, TOOLS FROM mark71 WHERE ROLLNO = ?";
        
        try (Connection conn = DriverManager.getConnection(dbUrl, dbUsername, dbPassword);
             PreparedStatement stmt = conn.prepareStatement(query)) {
             
            stmt.setString(1, rollno);
           
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next())
            {        
            	mark = new MarkBean();
            	mark.setRollNo(rollno);
            	mark.setCoreJava(rs.getInt("COREJAVA"));
            	mark.setAdvJava(rs.getInt("ADVJAVA"));
            	mark.setUi(rs.getInt("UI"));
            	mark.setDb(rs.getInt("DB"));
            	mark.setTools(rs.getInt("TOOLS"));
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace(); 
        }     
        return mark; 
    }
}
