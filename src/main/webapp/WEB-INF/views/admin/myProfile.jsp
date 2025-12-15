<%@page import="com.entity.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
    Admin admin = (Admin) session.getAttribute("adminSession");
    if(admin == null){
        response.sendRedirect(request.getContextPath() + "/login/login");
        return;
    }
%>

<jsp:include page="adminSidebar.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f4f4f4;
    }

    .content {
        margin-left: 240px;
        padding: 30px;
    }

    .top-right {
        position: absolute;
        top: 15px;
        right: 20px;
        font-size: 16px;
        font-weight: bold;
        color: #333;
    }

    .profile-container {
        width: 450px;
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 0 12px rgba(0,0,0,0.15);
    }

    .profile-title {
        font-size: 24px;
        font-weight: bold;
        margin-bottom: 25px;
        text-align: center;
    }

    .profile-row {
        margin-bottom: 15px;
    }

    .label {
        font-weight: bold;
        color: #555;
    }

    .value {
        color: #222;
        margin-left: 5px;
    }

    .divider {
        border-bottom: 1px solid #ddd;
        margin: 15px 0;
    }

</style>
</head>

<body>

<div class="content">

    <!-- Admin Name (Top-right) -->
    <div class="top-right">
        Welcome Admin, <%= admin.getName() %>
    </div>

    <!-- PROFILE CARD -->
    <div class="profile-container">

        <div class="profile-title">My Profile</div>

        <div class="profile-row">
            <span class="label">Admin ID:</span>
            <span class="value"><%= admin.getId() %></span>
        </div>

        <div class="divider"></div>

        <div class="profile-row">
            <span class="label">Name:</span>
            <span class="value"><%= admin.getName() %></span>
        </div>

        <div class="profile-row">
            <span class="label">Email:</span>
            <span class="value"><%= admin.getEmail() %></span>
        </div>

        <div class="divider"></div>

    </div>

</div>

</body>
</html>
