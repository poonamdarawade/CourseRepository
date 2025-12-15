<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.entity.Course"%>
<%@ page import="com.entity.Student"%>

<%
    Student student = (Student) session.getAttribute("studentSession");
    List<Course> courses = (List<Course>) request.getAttribute("courseList");
    List<Integer> enrolledIds = (List<Integer>) request.getAttribute("enrolledCourseIds");
    String contextPath = request.getContextPath();
    String keyword = request.getParameter("keyword");
%>

<jsp:include page="studentSidebar.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Courses</title>

<style>
    body { font-family: Arial; background: #f5f5f5; }
    .top-right {
        position: fixed; right: 0; top: 0;
        background: #333; color: #fff;
        padding: 10px 20px;
        border-bottom-left-radius: 10px;
        z-index: 900;
    }
    .content { margin-left: 230px; margin-top: 60px; padding: 20px; }
    table { width: 100%; background: #fff; border-collapse: collapse; }
    th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: center; }
    th { background: #333; color: white; }
    tr:hover { background: #f2f2f2; }
    .btn-view { background: green; color: white; padding:6px 12px; border-radius: 4px; }
    .btn-enroll { background: #007bff; color:white; padding:6px 12px; border-radius: 4px; }
</style>

<script>
function handleEnroll(courseId, already, baseUrl) {

    let reenrollFlag = already ? "true" : "false";

    if (already) {
        if (!confirm("You already enrolled in this course.\nDo you want to enroll again?")) {
            return;
        }
    }

    // Redirect to enroll with reenroll flag
    window.location.href = baseUrl + "/student/enroll/" + courseId + "?reenroll=" + reenrollFlag;
}
</script>

</head>
<body>

<div class="top-right">
    Welcome, <%= student.getName() %>
</div>

<div class="content">

<h2 style="text-align:center;">Available Courses</h2>

<!-- SEARCH BAR -->
<div class="search-box">
    <form action="<%=contextPath%>/student/searchCourses" method="get">
        <input type="text" name="keyword" class="search-input"
               placeholder="Search courses..." value="<%= keyword != null ? keyword : "" %>">
        <button type="submit" class="search-btn">Search</button>
    </form>
</div>

<% if (keyword != null && !keyword.trim().isEmpty()) { %>
    <h3 style="text-align:center;">Showing results for: "<%= keyword %>"</h3>
<% } %>

<table>
    <thead>
        <tr>
            <th>ID</th><th>Name</th><th>Duration</th><th>Fees</th><th>Description</th><th>Action</th>
        </tr>
    </thead>

    <tbody>
    <% for (Course c : courses) { %>

        <%
            boolean already = enrolledIds != null && enrolledIds.contains(c.getId());
        %>

        <tr>
            <td><%= c.getId() %></td>
            <td><%= c.getName() %></td>
            <td><%= c.getDuration() %></td>
            <td>₹<%= c.getPrice() %></td>
            <td><%= c.getDescription() %></td>

            <td>
                <a class="btn-view" href="<%=contextPath%>/student/viewCourse/<%=c.getId()%>">View</a>

                <!-- Only One Enroll Button -->
                <a class="btn-enroll"
                   href="javascript:void(0)"
                   onclick="handleEnroll(<%=c.getId()%>, <%=already%>, '<%=contextPath%>')">
                   Enroll
                </a>

            </td>
        </tr>

    <% } %>
    </tbody>
</table>

</div>
</body>
</html>
