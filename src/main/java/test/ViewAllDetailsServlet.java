package test;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
@SuppressWarnings("serial")
@WebServlet("/viewdetails")
public class ViewAllDetailsServlet extends HttpServlet
{
   protected void doGet(HttpServletRequest req,HttpServletResponse res)throws
   ServletException,IOException
   {
	   ViewAllDetailsDAO.hs=req;
	   HttpSession hs = req.getSession(false);
	   if(hs==null) {
		   req.setAttribute("msg","Session Expired...<br>");
		   req.getRequestDispatcher("Msg.jsp").forward(req, res);
	   }else {
		   
		   int parameter = Integer.parseInt(req.getParameter("rollno"));
		   StudentBean al = new ViewAllDetailsDAO().retrieve(parameter);
		   hs.setAttribute("sb",al);
		   req.getRequestDispatcher("ViewAllDetails.jsp").forward(req, res);
	   }
   }
}
