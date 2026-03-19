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
            font-family: 'Arial', sans-serif;
            background-color:blue; /* Blue background color */
            color: #fff; /* White text color for contrast */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        /* Container Styling */
        .container {
            text-align: center;
            background-color: #ffffff; /* White background for the content box */
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 600px;
        }

        /* Heading Styling */
        h1 {
            font-size: 28px;
            color: #007BFF; /* Blue color for the heading */
            margin-bottom: 20px;
        }

        /* Paragraph Styling */
        p {
            font-size: 18px;
            color: #333;
            margin-bottom: 20px;
        }

        /* Link Styling */
        a {
            display: inline-block;
            text-decoration: none;
            font-size: 18px;
            color: white;
            background-color: #007BFF;
            padding: 12px 30px;
            border-radius: 25px;
            margin: 10px 0;
            transition: background-color 0.3s ease, transform 0.3s ease;
        }

        a:hover {
            background-color: #0056b3; /* Darker blue when hovered */
            transform: translateY(-3px);
        }

        a:active {
            background-color: #004085; /* Even darker blue when clicked */
        }

        /* Responsive Design */
        @media (max-width: 480px) {
            .container {
                padding: 20px;
            }

            h1 {
                font-size: 24px;
            }

            a {
                font-size: 16px;
                padding: 10px 25px;
            }
        }
    </style>
</head>
<body>

    <!-- Container for content -->
    <div class="container">
        <h1>Admin Dashboard</h1>
        <%
            AdminBean ab = (AdminBean)session.getAttribute("abean");
            String msg = (String)request.getAttribute("msg");
            out.println("<p>Page belongs to Admin: " + ab.getfName() + "</p>");
            out.println("<p>" + msg + "</p>");
        %>

        <!-- Navigation Links -->
        <a href="Student.html">Add Student</a>
        <a href="view">View All Students</a>
        <a href="logout">Logout</a>
    </div>

</body>
</html>
