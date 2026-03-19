<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"
    import="test.AdminBean"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>
<style>
    /* Global reset for consistency */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    /* Body Styling */
    body {
        font-family: 'Arial', sans-serif;
        background-color:purple; /* Light blue background for the page */
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    /* Container for the content */
    .container {
        text-align: center;
        background-color: #ffffff; /* White background for the form container */
        padding: 40px 60px;
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        max-width: 500px;
        width: 100%;
    }

    /* Heading */
    h1 {
        font-size: 32px;
        color: #2e3a59;
        margin-bottom: 20px;
    }

    /* Admin Welcome message */
    .welcome-message {
        font-size: 20px;
        color: #4CAF50;
        font-weight: bold;
        margin-bottom: 30px;
    }

    /* Navigation Links Styling */
    a {
        display: inline-block;
        text-decoration: none;
        font-size: 18px;
        color: #fff;
        background-color: #4CAF50;
        padding: 12px 30px;
        border-radius: 25px;
        margin: 10px 0;
        transition: background-color 0.3s ease, transform 0.3s ease;
    }

    a:hover {
        background-color: #45a049;
        transform: translateY(-3px);
    }

    a:active {
        background-color: #388e3c;
    }

    /* Responsive Design for smaller screens */
    @media (max-width: 480px) {
        .container {
            padding: 20px 30px;
        }

        h1 {
            font-size: 28px;
        }

        .welcome-message {
            font-size: 18px;
        }

        a {
            font-size: 16px;
            padding: 10px 25px;
        }
    }
</style>
</head>
<body>

<!-- Main container -->
<div class="container">
    <h1>Admin Dashboard</h1>
    <div class="welcome-message">
        <% 
            AdminBean ab = (AdminBean)session.getAttribute("abean");
            out.println("Welcome Admin: " + ab.getfName() + "<br>");
        %>
    </div>

    <!-- Navigation Links -->
    <a href="Student.html">Add Student</a>
    <a href="view">View All Students</a>
    <a href="logout1">Logout</a>
</div>

</body>
</html>
