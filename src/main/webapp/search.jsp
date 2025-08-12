<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.DAO.BookDAOImpl, com.entity.BookDtls, com.DB.DBConnect"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Recent Books</title>

    <%@include file="all_component/allCss.jsp" %>

    <style type="text/css">
        .crd-ho:hover {
            background-color: #f7f7f7;
        }
        .card-body img {
            width: 150px;
            height: 200px;
        }
    </style>
</head>
<body style="background-color: #f7f7f7">

    <%@include file="all_component/navbar.jsp" %>

    <div class="container-fluid">
        <div class="row p-3">
            <%
                // Getting search value
                String ch = request.getParameter("ch");

                // Creating DAO object
                BookDAOImpl dao2 = new BookDAOImpl(DBConnect.getConn());

                // Fetching list of books by search
                List<BookDtls> list2 = dao2.getBookBySearch(ch);

                // Iterating through book list
                for (BookDtls b : list2) {
            %>
            <div class="col-md-3">
                <div class="card crd-ho mt-2">
                    <div class="card-body text-center">
                        <!-- Book Image -->
                        <img src="book/<%= b.getPhotoName() %>" class="img-thumbnail" alt="Book Image">

                        <!-- Book Details -->
                        <p><strong><%= b.getBookName() %></strong></p>
                        <p>Author: <%= b.getAuthor() %></p>
                        <p>Category: <%= b.getBookCategory() %></p>

                        <!-- Action Buttons -->
                        <div class="row justify-content-center">
                            <% if ("Old".equalsIgnoreCase(b.getBookCategory())) { %>
                                <a href="view_books.jsp?bid=<%= b.getBookId() %>" class="btn btn-success btn-sm m-1">View Details</a>
                                <a href="#" class="btn btn-danger btn-sm m-1">
                                    ₹<%= b.getPrice() %> <i class="fas fa-rupee-sign"></i>
                                </a>
                            <% } else { %>
                                <a href="#" class="btn btn-danger btn-sm m-1">
                                    <i class="fas fa-cart-plus"></i> Add to Cart
                                </a>
                                <a href="view_books.jsp?bid=<%= b.getBookId() %>" class="btn btn-success btn-sm m-1">View Details</a>
                                <a href="#" class="btn btn-danger btn-sm m-1">
                                    ₹<%= b.getPrice() %> <i class="fas fa-rupee-sign"></i>
                                </a>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
    </div>

    <%@include file="all_component/footer.jsp" %>
</body>
</html>
