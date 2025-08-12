<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.DAO.BookDAOImpl, com.entity.BookDtls, com.DB.DBConnect"%>
<%@ page import="com.entity.User"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All_Recent_Books</title>
<%@include file="all_component/allCss.jsp"%>

<style type="text/css">
.crd-ho:hover {
	background-color: #f7f7f7;
}
</style>
</head>

<body style="background-color: #f7f7f7">
<%
	User u = (User) session.getAttribute("userobj");
%>

<%@include file="all_component/navbar.jsp"%>

<div class="container-fluid">
    <div class="row p-3">
    
    <%
    BookDAOImpl dao2 = new BookDAOImpl(DBConnect.getConn());
    List<BookDtls> list2 = dao2.getAllRecentBook();
    for (BookDtls b : list2) {
    %>
    
    <div class="col-md-3 mb-3">
        <div class="card crd-ho h-100">
            <div class="card-body text-center">
                <!-- Fixed image class and src space -->
                <img alt="" src="book/<%=b.getPhotoName()%>" style="width: 150px; height: 200px" class="img-thumbnail">
                <p class="mt-2"><%=b.getBookName()%></p>
                <p><%=b.getAuthor()%></p>

                <p>Categories : <%=b.getBookCategory()%></p>

                <div class="row justify-content-center">
                <%
                if (b.getBookCategory().equals("Old")) {
                %>
                    <a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm m-1">View Details</a>
                    <a href="#" class="btn btn-danger btn-sm m-1">
                        <%=b.getPrice()%> <i class="fas fa-rupee-sign"></i>
                    </a>
                <%
                } else {
                    if (u == null) {
                %>
                    <a href="login.jsp" class="btn btn-danger btn-sm m-1">Add Cart</a>
                <%
                    } else {
                %>
                    <a href="cart?bid=<%=b.getBookId()%>&&uid=<%=u.getId()%>" class="btn btn-danger btn-sm m-1">Add Cart</a>
                <%
                    }
                %>
                    <a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm m-1">View Details</a>
                    <a href="#" class="btn btn-danger btn-sm m-1">
                        <%=b.getPrice()%> <i class="fas fa-rupee-sign"></i>
                    </a>
                <%
                }
                %>
                </div>

            </div>
        </div>
    </div>

    <%
    }
    %>
    
    </div> <!-- End .row -->
</div> <!-- End .container-fluid -->

<%@include file="all_component/footer.jsp"%>
</body>
</html>
