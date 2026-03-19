<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"
    import="test.*,java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>Student Details</title>
    <style>
        /* Global Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Arial', sans-serif;
            /* Background gradient for the page */
            background: linear-gradient(to right, #6a11cb, #2575fc);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #fff; /* Text color for the body */
            text-align: center;
        }

        .container {
            background-color: rgba(255, 255, 255, 0.9); /* Semi-transparent white */
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            max-width: 600px;
            width: 90%;
            text-align: left;
        }

        h1 {
            color: #333;
            font-size: 36px;
            margin-bottom: 20px;
        }

        p {
            font-size: 18px;
            margin: 15px 0;
            line-height: 1.6;
        }

        .student-info {
            background-color: #fff;
            color: #333;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        a {
            text-decoration: none;
            color: #fff;
            background-color: #4CAF50;
            padding: 12px 30px;
            border-radius: 25px;
            transition: background-color 0.3s, transform 0.3s;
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
                padding: 20px;
            }

            h1 {
                font-size: 30px;
            }

            p, .student-info {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Student Details</h1>
        
        <% 
            // Fetch student information from session
            StudentBean sb = (StudentBean) session.getAttribute("sb");

            // Displaying student info
            out.println("<div class='student-info'>");
            out.println("<p><strong>Student Name: </strong>" + sb.getName() + "</p>");
            out.println("<p><strong>Roll Number: </strong>" + sb.getRollNo() + "</p>");
            out.println("<p><strong>Course: </strong>" + sb.getCourse() + "</p>");
            out.println("<p><strong>Total Marks: </strong>" + sb.getTotMarks() + "</p>");
            out.println("<p><strong>Percentage: </strong>" + sb.getPer() + "%</p>");
            out.println("<p><strong>Result: </strong>" + sb.getResult() + "</p>");
            out.println("</div>");

            // ViewMarks link
            out.println("<a href='viewm1?rollno=" + sb.getRollNo() + "'>View Marks</a>");
        %>
    </div>
</body>
</html>
