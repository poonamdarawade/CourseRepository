<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.entity.Course" %>

<%
    Course course = (Course) request.getAttribute("course");   // Controller sends course object
    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Course Payment</title>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <!-- Razorpay Checkout Script -->
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

    <style>
        body { font-family: Arial; background:#f5f5f5; padding:50px; }
        .box {
            width: 400px; margin: auto; background: white; padding: 25px;
            text-align: center; border-radius: 10px; box-shadow: 0px 0px 10px #ccc;
        }
        .btn-pay {
            background: #007bff; color: #fff; padding: 10px 20px;
            border: none; border-radius: 5px; cursor: pointer; font-size: 18px;
        }
        .btn-pay:hover { background:#0056b3; }
    </style>

</head>

<body>

<div class="box">
    <h2>Pay for <%= course.getName() %></h2>
    <h3>Amount: ₹<%= course.getPrice() %></h3>

    <button class="btn-pay" onclick="startPayment()">Pay Now</button>
</div>


<script>
function startPayment() {

    $.ajax({
        url: "<%=contextPath%>/student/createOrder",
        type: "POST",
        data: {
            amount: <%= course.getPrice() %>
        },
        success: function(order) {

            var options = {
                "key": "YOUR_RAZORPAY_KEY",     // REPLACE with your Razorpay key
                "amount": order.amount,
                "currency": order.currency,
                "name": "Course Enrollment",
                "description": "Payment for <%= course.getName() %>",
                "order_id": order.orderId,
                "handler": function (response) {

                    // On successful payment → redirect
                    window.location.href =
                        "<%=contextPath%>/student/paymentSuccess/<%=course.getId()%>";
                },

                "theme": { "color": "#3399cc" }
            };

            var rzp = new Razorpay(options);
            rzp.open();
        },
        error: function(err) {
            alert("Payment order creation failed. Try again!");
        }
    });

}
</script>

</body>
</html>
