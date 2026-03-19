package test;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@SuppressWarnings("serial")
@WebServlet("/viewm1")
public class ViewMarkDetailsServlet extends HttpServlet {
	
protected void doGet(HttpServletRequest req,HttpServletResponse res)throws
  ServletException,IOException
  {
	  HttpSession hs = req.getSession(false);
	  if(hs==null) 
	  {
		  req.setAttribute("msg","Session Expired...<br>");
		  req.getRequestDispatcher("Msg.jsp").forward(req, res);
	  }
	  else 
	  {
		 String rNo = req.getParameter("rollno");
		 MarkBean mb = new ViewAllMarksDetailsDAO().retrieve(rNo);
		 req.setAttribute("mb", mb);
		 req.getRequestDispatcher("viewMarkDetails.jsp").forward(req, res);
  }
  }
}

