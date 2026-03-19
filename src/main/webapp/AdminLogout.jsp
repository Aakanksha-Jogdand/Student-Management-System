<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Logout</title>
    <style>
    /* Style for the logout message */
    .logout-message {
        color:white;               /* White text */
        font-size: 24px;
        padding: 15px;
        text-align: center;
        font-weight: bold;
        border-radius: 5px;
        margin-bottom: 20px;
    }

    /* General body styling */
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f7fc;
        margin: 0;
        padding: 0;
    }
</style>
</head>
<body>

<%
    session.removeAttribute("abean");
    session.removeAttribute("alist");
    session.invalidate();
%>
<div>
<div class="logout-message">
    Admin Logged Out Successfully....
</div>

<%@ include file="home.html" %>
</div>
</body>
</html>
