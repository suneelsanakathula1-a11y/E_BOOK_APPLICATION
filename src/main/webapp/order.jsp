<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
	<%@ page
	import="java.util.*,com.DAO.BookOrderImpl, com.entity.BookDtls, com.DB.DBConnect"%>
<%@ page import="com.entity.User"%>
	<%@ page import="com.entity.Book_Order" %>
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Books</title>
<%@include file="all_component/allCss.jsp"%>

</head>
<body style="background-color: #fof1f2">


	
	<%@include file="all_component/navbar.jsp"%>

	<div class="conatiner p-2 ">

		<h3 class="text-center text-primary">Your Orders</h3>
		<table class="table table-striped mt-3">
			<thead class="bg-primary text-white">
				<tr>
					<th scope="col">Order Id</th>
					<th scope="col">Name</th>
					<th scope="col">Book Name</th>
					<th scope="col">Author</th>
					<th scope="col">Price</th>
					<th scope="col">Payment Type</th>
				</tr>
			</thead>
			<tbody>

				<%
				User u = (User) session.getAttribute("userobj");
				BookOrderImpl dao = new BookOrderImpl(DBConnect.getConn());
				List<Book_Order> blist = dao.getBook(u.getEmail());
				for (Book_Order b : blist) {
				%>
				<tr>
					<th scope="row"><%=b.getOrderId()%></th>
					<td><%=b.getUserName()%></td>
					<td><%=b.getBookName()%></td>
					<td><%=b.getAuthor()%></td>
					<td><%=b.getPrice()%></td>
					<td><%=b.getPaymentType()%></td>
				</tr>

				<%
				}
				%>

			</tbody>
		</table>

	</div>
</body>
</html>