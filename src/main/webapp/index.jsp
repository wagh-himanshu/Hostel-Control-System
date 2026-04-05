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
	<link rel="icon" type="image/x-icon" href="assets/images/hostel.png">
	<!-- fevicon -->
	<link rel="icon" href="assets/images/fevicon.png" type="image/gif" />
	<!-- Scrollbar Custom CSS -->
	<link rel="stylesheet" href="assets/css/jquery.mCustomScrollbar.min.css">
	<!-- Tweaks for older IEs-->
	<link rel="stylesheet" href="https://netdna.bootstrapcdn.com/font-awesome/4.0.3/css/font-awesome.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/fancybox/2.1.5/jquery.fancybox.min.css"
		media="screen">
	<!--[if lt IE 9]>
      <script src="https://oss.maxcdn.com/html5shiv/3.7.3/html5shiv.min.js"></script>
      <script src="https://oss.maxcdn.com/respond/1.4.2/respond.min.js"></script><![endif]-->
	<style>
		#facultyForm {
			display: none;
		}
		
       .container
		@media (max-width : 500px) {
			#signin {
				display: block;
				width: 100%;
				height: 417px;
				margin-top: 137px;
				margin-left: -48px;
			}
		}

		@media (max-width : 500px) {
			#news {
				display: block;
				width: 100%;
				height: 362px;
				margin-top: 16px;
				margin-left: -2px;
			}
		}

		@media (max-width : 500px) {
			#banner {
				display: block;
				width: 100%;
				height: 802px;
			}
		}

		@media (max-width : 500px) {
			#homeimg {
				display: block;
				width: 100%;
				height: 802px;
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
	<%@include file="includes/header.jsp" %>
	<div class="back_re">
		<div class="container">
			<div class="row">
				<div class="col-md-12">
					<div class="title">
						<h2>Home</h2>
					</div>
				</div>
			</div>
		</div>
	</div>
		<!-- banner -->
		<section class="banner_main">

			<div class="carousel-inner">
				<div class="carousel-item active">
					<img class="first-slide" id="banner" src="assets/images/image2.jpg" alt="First slide"
						style="width: 100%; height: 620px;">
					<div class="container"></div>
				</div>

				<div class="booking_ocline">
					<div class="container">
						<div class="row">
							<div class="col-md-5">

								<div class="book_room" id="signin">

									<h1>Sign In</h1>
									<label> <input type="radio" name="registrationType" id="studentRadio" checked> Student
									</label> <label> <input type="radio" name="registrationType" id="facultyRadio"> Faculty
									</label>
									<form class="book_now" id="studentForm">
										<div class="row">
											<div class="col-md-12">
												<span>Email/Username :</span> <input class="online_book" placeholder="abc@gmail.com"
													type="email" name="email">

											</div>
											<br>
											<div class="col-md-12">
												<span>Password : </span> <input class="online_book" placeholder="*****" type="password"
													name="password">
											</div>
											<div class="col-md-12">
												<button class="book_btn">Sign In</button>
											</div>
											<div class="col-md-12">
												<a href="registration.jsp" style="color: black; padding-left: 87px;">Don't have
													account? Register here </a>
											</div>
										</div>
									</form>

									<form class="book_now" id="facultyForm">
										<div class="row">
											<div class="col-md-12">
												<span>Email/Username :</span> <input class="online_book" placeholder="abc@gmail.com"
													type="email" name="email">

											</div>
											<br>
											<div class="col-md-12">
												<span>Password : </span> <input class="online_book" placeholder="*****" type="password"
													name="password">
											</div>
											<div class="col-md-12">
												<button class="book_btn">Sign In</button>
											</div>
										</div>
									</form>
								</div>
							</div>
							

						</div>
					</div>
				</div>
		</section>
		<!-- end banner -->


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
		<script>
			document.getElementById('facultyRadio').addEventListener('change', function () {
				document.getElementById('studentForm').style.display = 'none';
				document.getElementById('facultyForm').style.display = 'block';
			});

			document.getElementById('studentRadio').addEventListener('change', function () {
				document.getElementById('studentForm').style.display = 'block';
				document.getElementById('facultyForm').style.display = 'none';
			});
		</script>
</body>

</html>