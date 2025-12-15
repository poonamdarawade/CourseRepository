<%@page import="com.entity.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
    // Get admin session object
    Student student = (Student)session.getAttribute("studentSession");
%>

<jsp:include page="studentSidebar.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
    }

    .content {
        margin-left: 240px; /* sidebar width */
        padding: 30px;
    }

    .header-admin {
        position: fixed;
        top: 10px;
        right: 20px;
        background: #0d6efd;
        color: white;
        padding: 8px 20px;
        border-radius: 25px;
        font-size: 16px;
        font-weight: bold;
        box-shadow: 0px 2px 8px rgba(0,0,0,0.2);
    }

    h1 {
        font-size: 30px;
        color: #333;
        margin-top: 80px; /* so the title doesn't hide behind the header admin badge */
    }
</style>
</head>

<body>

<!-- Display admin name at top-right -->
<div class="header-admin">
    👤 <%= student.getName() %>
</div>

<div class="content">
    <h1>Welcome Student</h1>
</div>

</body>
</html>
