<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"
    import="test.*,java.util.*"%>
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
        background-color: #2196F3; /* Blue background */
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        color: white;
        margin: 0;
    }

    /* Main Container Styling */
    .container {
        background-color: #fff;
        color: #333;
        padding: 30px 50px;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        width: 80%;
        max-width: 900px;
    }

    /* Title */
    h1 {
        text-align: center;
        font-size: 28px;
        color: #2196F3; /* Blue color for the title */
        margin-bottom: 20px;
    }

    /* Admin Welcome Message */
    .welcome-message {
        font-size: 20px;
        color: #4CAF50;
        font-weight: bold;
        margin-bottom: 20px;
    }

    /* Table Styling */
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    table, th, td {
        border: 1px solid #ddd;
    }

    th, td {
        padding: 12px;
        text-align: left;
    }

    th {
        background-color: #2196F3;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    tr:hover {
        background-color: #ddd;
    }

    a {
        color: #2196F3;
        text-decoration: none;
        font-weight: bold;
        transition: color 0.3s ease;
    }

    a:hover {
        color: #0b7dda;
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

    <div>
        <% 
            ArrayList<StudentBean> al = (ArrayList<StudentBean>)session.getAttribute("alist");
            if(al == null || al.size() == 0) {
                out.println("<p>No Students Available...</p>");
            } else {
        %>
            <table>
                <thead>
                    <tr>
                        <th>RollNo</th>
                        <th>Name</th>
                        <th>Course</th>
                        <th>Total Marks</th>
                        <th>Percentage</th>
                        <th>Result</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        Iterator<StudentBean> it = al.iterator();
                        while(it.hasNext()) {
                            StudentBean sb = it.next();
                    %>
                            <tr>
                                <td><%= sb.getRollNo() %></td>
                                <td><%= sb.getName() %></td>
                                <td><%= sb.getCourse() %></td>
                                <td><%= sb.getTotMarks() %></td>
                                <td><%= sb.getPer() %></td>
                                <td><%= sb.getResult() %></td>
                                <td><a href="viewm?rollno=<%= sb.getRollNo() %>">View Marks</a></td>
                            </tr>
                    <%    
                        }
                    %>
                </tbody>
            </table>
        <% 
            }
        %>
    </div>
</div>

</body>
</html>
