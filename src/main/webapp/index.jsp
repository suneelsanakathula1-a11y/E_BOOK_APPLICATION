<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.DAO.BookDAOImpl, com.entity.BookDtls, com.DB.DBConnect" %>
<%@ page import="com.entity.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ebook : Index</title>
<%@include file="all_component/allCss.jsp"%>

<style>
.video-bg-container { position:relative; height:60vh; width:100vw; overflow:hidden; }
#bgVideo { position:absolute; top:50%; left:50%; min-width:100%; min-height:100%; transform:translate(-50%,-50%); object-fit:cover; z-index:-1; }
.overlay-content { position:relative; height:100%; width:100%; display:flex; justify-content:center; align-items:center; background:rgba(0,0,0,0.3); z-index:1; }
.overlay-content h2 { font-size:2.5rem; color:white; text-align:center; }
.crd-ho { transition:0.3s; border-radius:12px; background-color:#87ceeb; box-shadow:0 3px 6px rgba(0,0,0,0.12); }
.crd-ho:hover { background-color:#e3e6e8; transform:translateY(-6px); box-shadow:0 12px 24px rgba(0,0,0,0.18); }
</style>

</head>
<body style="background-color:#f7f7f7">
<%@include file="all_component/navbar.jsp"%>

<div class="video-bg-container">
  <video autoplay muted loop playsinline id="bgVideo">
    <source src="img/1083071689-preview.mp4" type="video/mp4" />
    Your browser does not support the video tag.
  </video>
  
  <div class="overlay-content"><h2>E-Book Management</h2></div>
</div>

<%
User u = (User) session.getAttribute("userobj");
%>

<!-- Start Recent Books -->
<div class="container">
  <h3 class="text-center mt-5">Recent Books</h3>
  <div class="row">
    <%
    BookDAOImpl dao2 = new BookDAOImpl(DBConnect.getConn());
    List<BookDtls> list2 = dao2.getRecentBook();
    for (BookDtls b : list2) {
    %>
    <div class="col-md-4">
      <div class="card crd-ho">
        <div class="card-body text-center">
          <img src="book/<%=b.getPhotoName()%>" style="width:150px;height:200px" class="img-thumblin">
          <p><%=b.getBookName()%></p>
          <p><%=b.getAuthor()%></p>
          <p>Categories : <%=b.getBookCategory()%></p>
          <div class="row">
            <% if (b.getBookCategory().equals("Old")) { %>
              <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm ml-5">View Details</a>
              <a href="#" class="btn btn-danger btn-sm ml-1"><%=b.getPrice()%> <i class="fas fa-rupee-sign"></i></a>
            <% } else { %>
              <% if(u==null) { %>
                <a href="login.jsp" class="btn btn-danger btn-sm ml-3">Add Cart</a>
              <% } else { %>
                <a href="cart?bid=<%=b.getBookId()%>&&uid=<%=u.getId()%>" class="btn btn-danger btn-sm ml-3">Add Cart</a>
              <% } %>
              <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm ml-1">View Details</a>
              <a href="#" class="btn btn-danger btn-sm ml-1"><%=b.getPrice()%> <i class="fas fa-rupee-sign"></i></a>
            <% } %>
          </div>
        </div>
      </div>
    </div>
    <% } %>
  </div>
  <div class="text-center mt-1">
    <a href="all_recent_book.jsp" class="btn btn-danger btn-sm text-white">View All</a>
  </div>
</div>
<!-- End Recent Books -->
<hr>

<!-- Start New Books -->
<div class="container">
  <h3 class="text-center">New Books</h3>
  <div class="row">
    <%
    BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
    List<BookDtls> list = dao.getNewBook();
    for (BookDtls b : list) {
    %>
    <div class="col-md-4">
      <div class="card crd-ho">
        <div class="card-body text-center">
          <img src="book/<%=b.getPhotoName()%>" style="width:150px;height:200px" class="img-thumblin">
          <p><%=b.getBookName()%></p>
          <p>Author : <%=b.getAuthor()%></p>
          <p>Categories : <%=b.getBookCategory()%></p>
          <div class="row">
            <% if(u==null) { %>
              <a href="login.jsp" class="btn btn-danger btn-sm ml-3">Add Cart</a>
            <% } else { %>
              <a href="cart?bid=<%=b.getBookId()%>&&uid=<%=u.getId()%>" class="btn btn-danger btn-sm ml-3">Add Cart</a>
            <% } %>
            <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm ml-1">View Details</a>
            <a href="#" class="btn btn-danger btn-sm ml-1"><%=b.getPrice()%> <i class="fas fa-rupee-sign"></i></a>
          </div>
        </div>
      </div>
    </div>
    <% } %>
  </div>
  <div class="text-center mt-1">
    <a href="all_new_book.jsp" class="btn btn-danger btn-sm text-white">View All</a>
  </div>
</div>
<!-- End New Books -->
<hr>

<!-- Start Old Books -->
<div class="container">
  <h3 class="text-center">Old Books</h3>
  <div class="row">
    <%
    BookDAOImpl dao3 = new BookDAOImpl(DBConnect.getConn());
    List<BookDtls> list3 = dao3.getOldBook();
    for (BookDtls b : list3) {
    %>
    <div class="col-md-4">
      <div class="card crd-ho">
        <div class="card-body text-center">
          <img src="book/<%=b.getPhotoName()%>" style="width:150px;height:200px" class="img-thumblin">
          <p><%=b.getBookName()%></p>
          <p><%=b.getAuthor()%></p>
          <p>Categories : <%=b.getBookCategory()%></p>
          <div class="row">
            <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm ml-5">View Details</a>
            <a href="#" class="btn btn-danger btn-sm ml-1"><%=b.getPrice()%> <i class="fas fa-rupee-sign"></i></a>
          </div>
        </div>
      </div>
    </div>
    <% } %>
  </div>
  <div class="text-center mt-1">
    <a href="all_old_book.jsp" class="btn btn-danger btn-sm text-white">View All</a>
  </div>
</div>
<!-- End Old Books -->

<%@include file="all_component/footer.jsp"%>
</body>
</html>