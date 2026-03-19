<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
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
    // Remove session attributes and invalidate the session
    session.removeAttribute("sbean");
    session.removeAttribute("alist");
    session.invalidate();
%>

<!-- Displaying the message in white color on green background -->
<div>
<div class="logout-message">
    Student Logged Out Successfully....
</div>

<%@ include file="home.html" %>
</div>
</body>
</html>
