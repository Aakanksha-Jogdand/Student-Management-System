    <%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"
    import="test.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>
<style>
    /* Global Reset */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    /* Body Styling */
    body {
        font-family: Arial, sans-serif;
        background-color: #FFA500; /* Orange background */
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        color: #fff;
        margin: 0;
    }

    /* Main Content Container */
    .container {
        background-color: #ffffff; /* White background for the content */
        color: #333;
        padding: 40px 60px;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        width: 80%;
        max-width: 900px;
    }

    /* Title */
    h1 {
        text-align: center;
        font-size: 30px;
        color: #FF8C00; /* Dark Orange color */
        margin-bottom: 20px;
    }

    /* Admin Welcome Message */
    .welcome-message {
        font-size: 20px;
        color: #4CAF50;
        font-weight: bold;
        margin-bottom: 20px;
    }

    /* Info Display */
    .info {
        margin-bottom: 20px;
    }

    .info p {
        font-size: 18px;
        margin-bottom: 8px;
    }

    /* Links Styling */
    a {
        display: inline-block;
        text-decoration: none;
        font-size: 18px;
        color: #fff;
        background-color: #FF8C00; /* Dark Orange color */
        padding: 12px 30px;
        border-radius: 25px;
        margin: 10px 0;
        text-align: center;
        transition: background-color 0.3s ease, transform 0.3s ease;
    }

    a:hover {
        background-color: #FF7F00; /* Lighter Orange on hover */
        transform: translateY(-3px);
    }

    a:active {
        background-color: #E67E00; /* Even darker Orange on click */
    }

    /* Responsive Design for smaller screens */
    @media (max-width: 480px) {
        .container {
            padding: 20px 30px;
        }

        h1 {
            font-size: 26px;
        }

        a {
            font-size: 16px;
            padding: 10px 20px;
        }
    }
</style>
</head>
<body>

<div class="container">
    <h1>Admin Dashboard</h1>
    <div class="welcome-message">
        <% 
            AdminBean ab = (AdminBean)session.getAttribute("abean");
            out.println("Welcome Admin: " + ab.getfName() + "<br>");
        %>
    </div>

    <div class="info">
        <% 
            StudentBean sb = (StudentBean)request.getAttribute("sbean");
            out.println("RollNo: " + sb.getRollNo() + "<br>");
            out.println("CoreJava: " + sb.getMk().getCoreJava() + "<br>");
            out.println("AdvJava: " + sb.getMk().getAdvJava() + "<br>");
            out.println("UI: " + sb.getMk().getUi() + "<br>");
            out.println("DB: " + sb.getMk().getDb() + "<br>");
            out.println("Tools: " + sb.getMk().getTools() + "<br>");
        %>
    </div>

    <!-- Links for admin actions -->
    <a href="edit?rollno=<%= sb.getRollNo() %>">Edit Marks</a>
    <a href="Student.html">Add Student</a>
    <a href="view">View All Students</a>
    <a href="logout">Logout</a>
</div>

</body>
</html>
