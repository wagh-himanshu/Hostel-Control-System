
<!DOCTYPE html>
<html lang="en">
<head>
<!-- basic -->
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<!-- mobile metas -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="viewport" content="initial-scale=1, maximum-scale=1">
<!-- site metas -->
<title>Hostel Management</title>
<meta name="keywords" content="">
<meta name="description" content="">
<meta name="author" content="">
<!-- bootstrap css -->
<link rel="stylesheet" href="assets/css/bootstrap.min.css">
<!-- style css -->
<link rel="stylesheet" href="assets/css/style.css">
<!-- Responsive-->
<link rel="stylesheet" href="assets/css/responsive.css">
<!-- fevicon -->
<link rel="icon" href="assets/images/fevicon.png" type="image/gif" />
<!-- Scrollbar Custom CSS -->
<link rel="stylesheet" href="assets/css/jquery.mCustomScrollbar.min.css">
<!-- Tweaks for older IEs-->
<link rel="stylesheet"
	href="https://netdna.bootstrapcdn.com/font-awesome/4.0.3/css/font-awesome.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/fancybox/2.1.5/jquery.fancybox.min.css"
	media="screen">
<!--[if lt IE 9]>
      <script src="https://oss.maxcdn.com/html5shiv/3.7.3/html5shiv.min.js"></script>
      <script src="https://oss.maxcdn.com/respond/1.4.2/respond.min.js"></script><![endif]-->
<style>
@media ( max-width : 500px) {
	#register {
		display: block;
		width: 100%;
		height: 27px;
		margin-top: -67px;
		margin-left: -61px;
		padding-top: 0px;
	}
	@media ( max-width : 500px) {
		#imgg {
			margin-top: 500px;
		}
	}
}
</style>
</head>
<!-- body -->
<body class="main-layout">
	<!-- loader  -->
	<div class="loader_bg">
		<div class="loader">
			<img src="assets/images/loading.gif" alt="#" />
		</div>
	</div>
	<!-- end loader -->
	<!-- header -->
	<%@include file="includes/header.jsp"%>
	<!-- end header inner -->
	<!-- end header -->
	<div class="back_re">
		<div class="container">
			<div class="row">
				<div class="col-md-12">
					<div class="title">
						<h2>Registration</h2>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- about -->
	<div class="about">
		<div class="container-fluid">
			<div class="row">
				<div class="col-md-5">
					<div class="booking_ocline">
						<div class="container">
							<div class="row">
								<div class="col-md-11">
									<div class="book_room" id="register">
										<h1>Registration</h1>
										<form id="studentForm" class="book-now">
											<div class="col-md-12">
												<table>
													<thead>
														<tr>
															<th><span>Full Name</span></th>
															<td><input class="online_book"
																placeholder="Full Name" type="text" name="name"
																style="width: 296px; background-color: #efe4e4; border-top: 0; border-bottom: black 1px solid; border-left: 0; border-right: 0;">
															</td>
														</tr>
														<tr>
															<th><span>Mobile No </span></th>
															<td><input class="online_book"
																placeholder="Mobile No" type="text" name="mobile_no"
																style="width: 296px; background-color: #efe4e4; border-top: 0; border-bottom: black 1px solid; border-left: 0; border-right: 0;">
															</td>
														</tr>
														<tr>
															<th><span>Date of Birth</span></th>
															<td><input class="online_book"
																placeholder="Date of birth" type="date" name="dob"
																style="width: 296px; background-color: #efe4e4; border-top: 0; border-bottom: black 1px solid; border-left: 0; border-right: 0;"></td>
														</tr>
														<tr>
															<th><span>Address</span></th>
															<td><input class="online_book" placeholder="Address"
																type="text" name="Address"
																style="width: 296px; background-color: #efe4e4; border-top: 0; border-bottom: black 1px solid; border-left: 0; border-right: 0;">
															</td>
														</tr>
														<tr>
															<th><span>Email </span></th>
															<td><input class="online_book" placeholder="Email"
																type="email" name="email"
																style="width: 296px; background-color: #efe4e4; border-top: 0; border-bottom: black 1px solid; border-left: 0; border-right: 0;"></td>
														</tr>
														<tr>
															<th><span>Aadhar card No</span></th>
															<td><input class="online_book"
																placeholder="AdharCard No." type="text" name="adhar_no"
																style="width: 296px; background-color: #efe4e4; border-top: 0; border-bottom: black 1px solid; border-left: 0; border-right: 0;"></td>
														</tr>
														<tr>
															<th><span>Gender</span></th>
															<td><label> <input type="radio"
																	name="gender" value="male" required> Male
															</label> <label> <input type="radio" name="gender"
																	value="female" required> Female
															</label></td>
														</tr>
														<tr>
															<th><span>Caste </span></th>
															<td><label> <input type="radio" name="caste"
																	value="Genral/OBC/EWS" required> Genral/OBC/EWS
															</label> <label> <input type="radio" name="caste"
																	value=" SC/ST/NT/VJNT" required> SC/ST/NT/VJNT
															</label> <label> <input type="radio" name="caste"
																	value=" Other" required> Other
															</label></td>
														</tr>
														<tr>
															<th><span> Marksheet </span></th>
															<td><input class="online_book"
																placeholder="Marksheet" type="file" name="marksheet"></td>
														</tr>
														<tr>
															<th><span> Passport</span></th>
															<td><input class="online_book"
																placeholder="Passport" type="file" name="passport"></td>
														</tr>
														<tr>
															<th><span> Password</span></th>
															<td><input class="online_book" placeholder="******"
																type="password" name="password"
																style="width: 296px; background-color: #efe4e4; border-top: 0; border-bottom: 1px solid black; border-left: 0; border-right: 0;"></td>
														</tr>
														<tr>
															<th><span> Confirm Paasword</span></th>
															<td><input class="online_book" placeholder="*******"
																type="password" name="name"
																style="width: 296px; background-color: #efe4e4; border-top: 0; border-bottom: 1px solid black; border-left: 0; border-right: 0;"></td>
														</tr>
													</thead>
												</table>

											</div>
										</form>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="col-md-7">
					<div class="about_img">
						<figure>
							<img src="assets/images/campus3.jpg" alt="#" id="imgg" />
						</figure>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- end about -->


	<!--  footer -->
	<%@include file="includes/footer.jsp"%>
	<!-- end footer -->
	<!-- Javascript files-->
	<script src="assets/js/jquery.min.js"></script>
	<script src="assets/js/bootstrap.bundle.min.js"></script>
	<script src="assets/js/jquery-3.0.0.min.js"></script>
	<!-- sidebar -->
	<script src="assets/js/jquery.mCustomScrollbar.concat.min.js"></script>
	<script src="assets/js/custom.js"></script>

</body>
</html>