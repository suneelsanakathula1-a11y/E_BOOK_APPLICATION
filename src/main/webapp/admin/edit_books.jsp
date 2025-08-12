<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
	<%@ page import="com.DAO.BookDAOImpl, com.entity.BookDtls, com.DB.DBConnect" %>

	
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored="false" %>
	
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin : edit_books</title>
<%@ include file="allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">

	<%@ include file="navbar.jsp"%>

	<div class="container p-2">
		<div class="row">
			<div class="col-md-4  offset-md-4 ">
				<div class="card">
					<div class="card-body">

						<h4 class="text-cener">Edit Books</h4>
						
						
                        
                        <%
                        int id = Integer.parseInt(request.getParameter("id"));
                        BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
                       BookDtls b=  dao.getBookById(id);
                        %>
                        
						
						<form action="../editbooks" method="post">
						
							<input type="hidden" name="id" value="<%=b.getBookId()%>">
							<div class="form-group">
								<label for="exampleInputEmail1">Book Name</label> <input
									name="bname" type="text" class="form-control"
									id="exampleInputEmail1" aria-describedby="emailHelp"  value="<%=b.getBookName() %> ">
							</div>

							<div class="form-group">
								<label for="exampleInputEmail1">Author Name*</label> <input
									name="author" type="text" class="form-control"
									id="exampleInputEmoill" aria-describedby="emailHelp" value="<%= b.getAuthor()%>">
							</div>

							<div class="form-group">
								<label for="exampleInputPassword1">Price*</label> <input
									name="price" type="number" class="form-control"
									Ad="exampleInputPassword1" value="<%= b.getPrice()%>">
							</div>

							

							<div class="form-group">
								<label for="inputState">Book Status</label> <select
									id="inputState" name="status" class="form-control">
									<%
									if("Active".equals(b.getStatus())){
										%>
											<option value="Active">Active</option>
											<option value="Inactive">Inactive</option>
										<%
									}else{
										%>
									<option value="Active">Active</option>
										<option value="Inactive">Inactive</option>
								<%
								}
								%>
								</select>
							</div>
							
							<div class="form-group">
                                <label>Current Book Image</label><br>
                                <img src="../book/<%=b.getPhotoName()%>" width="100" height="120" alt="Book Image"/>
                            </div>

                            <div class="form-group">
                                <label>Upload New Image (Optional)</label>
                                <input type="file" name="bimg" class="form-control-file">
                            </div>

							<button type="submit" class="btn btn-primary">Add</button>
							 

						</form>


					</div>
				</div>
			</div>
		</div>
	</div>

<div style = "margin-top : 20px;">
	<%@ include file="footer.jsp"%>
</div>

</body>
</html>