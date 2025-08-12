<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>E-Book : register</title>
    <%@include file="all_component/allCss.jsp" %>
</head>
<body style="background-color: #f0f1f2;">
    <%@include file="all_component/navbar.jsp" %>

    <div class="container p-2">
        <div class="row">
            <div class="col-md-4 offset-md-4">
                <div class="card">
                    <div class="card-body">

                        <h4 class="text-center text">Registration Page</h4>

                        <c:if test="${not empty succMsg}">
                            <h2 class="text-center text-success">${succMsg}</h2>
                            <c:remove var="succMsg" scope="session"/>
                        </c:if>

                        <c:if test="${not empty failedMsg}">
                            <h2 class="text-center text-danger">${failedMsg}</h2>
                            <c:remove var="failedMsg" scope="session"/>
                        </c:if>

                        <form action="register" method="post">
                            <div class="form-group">
                                <label for="name">Enter Full Name</label>
                                <input type="text" class="form-control" id="name" name="fname" required>
                            </div>

                            <div class="form-group">
                                <label for="email">Enter Email Address</label>
                                <input type="email" class="form-control" id="email" name="email" required>
                            </div>

                            <div class="form-group">
                                <label for="phno">Phone No</label>
                                <input type="number" class="form-control" id="phno" name="phno" required>
                            </div>

                            <div class="form-group">
                                <label for="password">Password</label>
                                <input type="password" class="form-control" id="password" name="password" required>
                            </div>

                            <div class="form-check">
                                <input type="checkbox" class="form-check-input" name="check" id="check" required>
                                <label class="form-check-label" for="check">Agree Terms & Condition</label>
                            </div>

                            <button type="submit" class="btn btn-primary">Submit</button>
                        </form>

                    </div>
                </div>
            </div>
        </div>
    </div>

    <%@include file="all_component/footer.jsp" %>
</body>
</html>
