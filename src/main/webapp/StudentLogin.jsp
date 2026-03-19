
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="test.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>
<style>
    /* Global styling for the body */
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color:green; 
        color: #fff;
        margin: 0;
        padding: 0;
        height: 100vh; /* Full viewport height */
        display: flex;
        justify-content: center;
        align-items: center;
    }

    /* Container for content */
    .container {
        background-color: rgba(0, 0, 0, 0.7); /* Transparent black background */
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3); /* Shadow for depth */
        width: 100%;
        max-width: 500px;
        text-align: center;
    }

    h1 {
        margin-bottom: 30px;
        font-size: 28px;
        font-weight: bold;
        text-transform: uppercase;
    }

    p {
        font-size: 20px;
        margin: 20px 0;
    }

    /* Style the links as buttons */
    a {
        display: inline-block;
        text-decoration: none;
        padding: 12px 30px;
        margin: 15px;
        font-size: 18px;
        color: #fff;
        background-color: #ff6f61; /* Soft coral color */
        border-radius: 25px;
        transition: all 0.3s ease-in-out;
        box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
    }

    /* Hover effect for the links */
    a:hover {
        background-color: #ff4f3a; /* Darker coral color */
        transform: translateY(-5px); /* Slight lifting effect */
        box-shadow: 0 12px 24px rgba(0, 0, 0, 0.2); /* Enhanced shadow on hover */
    }

    /* Focus effect for links (accessibility) */
    a:focus {
        outline: none;
        box-shadow: 0 0 5px 2px rgba(255, 111, 97, 0.7); /* Glow effect */
    }
</style>
</head>
<body>

    <div class="container">
        <h1>Welcome Student</h1>
        <%
            StudentBean sb = (StudentBean) session.getAttribute("sbean");
            out.println("<p>Welcome, " + sb.getName() + "!</p>");
        %>
        <a href="viewdetails?rollno=<%=sb.getRollNo()%>">View All Details</a>
        <a href="logout">Logout</a>
    </div>

</body>
</html>
