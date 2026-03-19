<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"
    import="test.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Update Student Marks</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color:red; /* Light green background */
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        
        .container {
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 500px;
            text-align: left;
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        .form-group {
            display: flex;
            justify-content: space-between; /* Align label and input */
            align-items: center;
            margin-bottom: 15px;
        }

        label {
            text-align: left;
            font-size: 14px;
            color: #555;
            margin-right: 20px; /* Add space between label and input */
            width: 120px; /* Set fixed width for labels */
        }

        input[type="text"] {
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 250px; /* Set fixed width for inputs */
        }

        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 12px;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 15px;
            transition: background-color 0.3s ease;
            width: 100%;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        .info {
            text-align:center;
            margin-bottom: 20px;
            font-size: 16px;
            color: #333;
            font-weight: bold;
        }

        .form-group input {
            flex: 1;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="info">
            <%
                AdminBean ab = (AdminBean)session.getAttribute("abean");
                StudentBean sb = (StudentBean)request.getAttribute("sbean");
                out.println("Page belongs to Admin: " + ab.getfName() + "<br>");
            %>
        </div>
        
        <h2>Update Student Marks</h2>
        
        <form action="update" method="post">
            <input type="hidden" name="rollno" value="<%= sb.getRollNo() %>">
            
            <div class="form-group">
                <label for="corejava">CoreJava:</label>
                <input type="text" id="corejava" name="corejava" value="<%= sb.getMk().getCoreJava() %>">
            </div>
            
            <div class="form-group">
                <label for="advjava">AdvJava:</label>
                <input type="text" id="advjava" name="advjava" value="<%= sb.getMk().getAdvJava() %>">
            </div>
            
            <div class="form-group">
                <label for="ui">UI:</label>
                <input type="text" id="ui" name="ui" value="<%= sb.getMk().getUi() %>">
            </div>
            
            <div class="form-group">
                <label for="db">DB:</label>
                <input type="text" id="db" name="db" value="<%= sb.getMk().getDb() %>">
            </div>
            
            <div class="form-group">
                <label for="tools">Tools:</label>
                <input type="text" id="tools" name="tools" value="<%= sb.getMk().getTools() %>">
            </div>
            
            <input type="submit" value="Update Marks">
        </form>
    </div>
</body>
</html>
