<%@page import="java.util.*"%>
<%@page import="com.entity.Student"%>
<%@page import="com.entity.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
    String contextPath = request.getContextPath();
    Admin admin = (Admin) session.getAttribute("adminSession");

    List<Student> students = (List<Student>) request.getAttribute("studentList");

    // Map: studentId → list of courseIds
    Map<Integer, List<Integer>> studentCourseIds =
            (Map<Integer, List<Integer>>) request.getAttribute("studentCourseMap");
%>

<jsp:include page="adminSidebar.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Students</title>

<style>
    body { font-family: Arial, sans-serif; background: #f4f4f4; }
    .content { margin-left: 240px; padding: 30px; }

    .top-right {
        position: absolute; top: 15px; right: 20px;
        font-size: 16px; font-weight: bold;
    }

    table {
        width: 100%; border-collapse: collapse; background: white;
        border-radius: 8px; overflow: hidden;
        box-shadow: 0 0 12px rgba(0,0,0,0.1);
    }

    th { background: #222; color: white; padding: 12px; text-align: left; }
    td { padding: 10px; border-bottom: 1px solid #ddd; }
    tr:hover { background: #f1f1f1; }

    .enrolled { color: green; font-weight: bold; }
    .not-enrolled { color: red; font-weight: bold; }

</style>
</head>

<body>

<div class="content">

    <div class="top-right">
        Welcome Admin, <%= admin.getName() %>
    </div>

    <h2>All Students</h2>

    <% if (students == null || students.isEmpty()) { %>

        <div style="text-align:center; color:red; font-weight:bold; margin-top:25px;">
            No Students Available
        </div>

    <% } else { %>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Student Name</th>
                <th>Gender</th>
                <th>College</th>
                <th>Email</th>
                <th>Enrollment Status</th>
            </tr>
        </thead>

        <tbody>

        <% for (Student s : students) { 
                List<Integer> enrolledCourses = studentCourseIds.get(s.getId());
                boolean isEnrolled = (enrolledCourses != null && !enrolledCourses.isEmpty());
        %>

            <tr>
                <td><%= s.getId() %></td>
                <td><%= s.getName() %></td>
                <td><%= s.getGender() %></td>
                <td><%= s.getCollegeName() %></td>
                <td><%= s.getEmail() %></td>

                <td>
                    <% if (isEnrolled) { %>
                        <span class="enrolled">Enrolled</span>
                    <% } else { %>
                        <span class="not-enrolled">Not Enrolled</span>
                    <% } %>
                </td>
            </tr>

        <% } %>

        </tbody>
    </table>

    <% } %>

</div>

</body>
</html>
