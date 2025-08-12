<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ page import="java.util.*,com.DAO.BookDAOImpl, com.entity.BookDtls, com.DB.DBConnect"%>
    
    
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
	<%@include file="all_component/navbar.jsp"%>
	<div class="container-fluid">
        <div class="row p-3">
          
           <%
			BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
			List<BookDtls> list = dao.getAllOldBook();
			for (BookDtls b : list) {
			%>
			<div class="col-md-4">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/<%=b.getPhotoName()%> "
							style="width: 160px; height: 200px" class="img-thumblin">
						<p><%=b.getBookName()%></p>
						<p>
							Author :
							<%=b.getAuthor()%></p>
						<p>
							Categories :
							<%=b.getBookCategory()%></p>
						<div class="row ">
							<a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm ml-5">View Details</a> 
							<a href=""class="btn btn-danger btn-sm ml-1"><%=b.getPrice()%> <i class="fas fa-rupee-sign"></i></a>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			%>
            </div>
            </div>

		<%@include file="all_component/footer.jsp"%>
</body>
</html>