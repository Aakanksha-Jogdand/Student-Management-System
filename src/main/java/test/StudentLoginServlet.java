package test;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
@SuppressWarnings("serial")
@WebServlet("/student")
public class StudentLoginServlet extends HttpServlet
{

@Override
protected void doPost(HttpServletRequest req,HttpServletResponse res)throws
ServletException,IOException
{
	 String rollNo = req.getParameter("rollno");
	 StudentBean sb = new StudentLoginDAO().login(rollNo);
	 if(sb==null) {
		 req.setAttribute("msg","Invalid Login process...<br>");
		 req.getRequestDispatcher("Msg.jsp").forward(req, res);
	 }else {
		 HttpSession hs = req.getSession();//Creating new Session
		 hs.setAttribute("rollno", rollNo);
		 hs.setAttribute("sbean", sb);//AdminBean is added to Session
		req.getRequestDispatcher("StudentLogin.jsp").forward(req, res);
	 }
}

}
