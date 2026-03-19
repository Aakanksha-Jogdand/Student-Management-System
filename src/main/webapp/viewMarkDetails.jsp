<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="test.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Marks Details</title>
    <style>
        /* Global styles */
        body {
            font-family: 'Helvetica Neue', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #FF7F50, #FFD700); /* Gradient orange background */
            color: #333; /* Dark text for readability */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            flex-direction: column;
        }

        header {
            color: white;
            padding: 20px;
            width: 100%;
            border-bottom: 5px solid #ff6347; /* A small border for separation */
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            text-align: center;
            margin-bottom: 0; /* Remove any margin below the header */
        }

        header h1 {
            font-size: 30px;
            margin: 0;
            letter-spacing: 2px;
            font-weight: bold;
        }

        .content {
            background: white;
            padding: 30px;
            width: 80%;
            max-width: 600px;
            border-radius: 10px;
            box-shadow: 0 6px 10px rgba(0, 0, 0, 0.1);
            margin-top: 0; /* Remove any space between header and content */
            opacity: 0;
            animation: fadeIn 1.5s forwards; /* Fade in animation */
        }

        /* Keyframe for fadeIn animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }

        .marks {
            font-size: 18px;
            margin: 15px 0;
            padding: 10px;
            background-color: #f8f8f8;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            font-weight: 600;
        }

        .marks span {
            font-weight: 400;
        }

        a {
            display: inline-block;
            background-color: #FF6347; /* Tomato red for the button */
            color: white;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 30px;
            margin-top: 20px;
            font-size: 18px;
            transition: background-color 0.3s ease;
        }

        a:hover {
            background-color: #FF4500; /* Darker red on hover */
        }

        /* Responsive styling */
        @media (max-width: 768px) {
            .content {
                width: 90%;
                padding: 20px;
            }

            header h1 {
                font-size: 32px;
            }

            .marks {
                font-size: 16px;
            }

            a {
                font-size: 16px;
                padding: 10px 20px;
            }
        }
    </style>
</head>
<body>
    
        <h1>Student Marks Details</h1>
    

    <div class="content">
        <% 
            MarkBean mb = (MarkBean) request.getAttribute("mb");
   
            out.println("<div class='marks'><span>CoreJava:</span> " + mb.getCoreJava() + "</div>");
            out.println("<div class='marks'><span>AdvJava:</span> " + mb.getAdvJava() + "</div>");
            out.println("<div class='marks'><span>UI:</span> " + mb.getUi() + "</div>");
            out.println("<div class='marks'><span>DB:</span> " + mb.getDb() + "</div>");
            out.println("<div class='marks'><span>Tools:</span> " + mb.getTools() + "</div>");
        %>
        
        <a href="logout">Logout</a>
    </div>
</body>
</html>
