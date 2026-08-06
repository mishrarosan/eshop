<!DOCTYPE html>
<html>
<?php $this->load->view('common/header'); ?>
<body>
	<div id="header" class="container">
		<div class="row">
			<div class="col-md-3">
				<img src="<?= base_url('assets/images/1.jpg')?>" height="200px" width="300px">
			</div>
			<div class="col-md-7" >
				<center><h1> Welcome In My Shop </h1></center>
			</div>
			<!-- <div class="col-md-2">
				<h2><a href="<?= site_url('User/logout') ?>"> LOG OUT</a></h2>
			</div> -->
		</div>
	</div>
	<div id="main" class="container">
		<div class="row">
		<?php foreach ($result as $row) { ?>
			<div class='col-md-4'>
				<img src='<?= base_url() ?>assets/images/products/personal/<?= $row['filename'] ?>' height=300 width=330 padding-top=50px/>
				<br/><center><h2>Rs.<?= $row['price']?>/-</h2></center><br/>
				<form action="<?= site_url('User/buynow') ?>" method="post">
					<input type="hidden" value="<?= $row['id'] ?>" name="id">
					<center><input type="submit" value="BUY NOW" name="buy" id="buy" class="btn btn-success" padding-bottom=50px></center>
				</form>
			</div>
		<?php } ?>
		</div>
	</div>
	<?php $this->load->view('common/footer'); ?>
</body>
