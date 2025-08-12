<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Address :</title>
<%@include file="all_component/allCss.jsp"%>

</head>
<body style="background-color: #fof1f2">
	<%@include file="all_component/navbar.jsp"%>

<div class="conatiner ">
		<div class="row p-3 mt-3">
			<div class="col-md-6 offset-md-3">
				<div class="card">
					<div class="card-body">
					<h4 class = "text-center text-success">Add Address </h4>
					
					<form>
					
						<div class="form-row">
								<div class="form-group col-md-6">
									<label for="inputPassword4">Adress </label> <input type="text"
										class="form-control" id="inputPassword4">
								</div>
								<div class="form-group col-md-6">
									<label for="inputEmail4">LandMark</label> <input type="text"
										class="form-control" id="inputEmail4" value="">
								</div>
								</div>
								
								<div class="form-row">
								<div class="form-group col-md-4">
									<label for="inputPassword4">City </label> <input type="text"
										class="form-control" id="inputPassword4">
								</div>
							
								<div class="form-group col-md-4">
									<label for="inputEmail4">State</label> <input type="text"
										class="form-control" id="inputEmail4" value="">
								</div>
								
								<div class="form-group col-md-4">
									<label for="inputPassword4">PinCode </label> <input type="text"
										class="form-control" id="inputPassword4">
								</div>
							</div>
					
					
					
					<div class="text-center">
					<button type="submit" class="btn btn-warning ">Add Adress</button>
                       </div>
                       
					</form>
					
					</div>
					</div>
					</div>
					</div>
					</div>
</body>
</html>