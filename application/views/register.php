<!DOCTYPE html>
<html>
<?php $this->load->view('common/header'); ?>
<body>
	<div id="header" class="container">
		<center><h1> Registration Form</h1></center>
	</div>
	<div id="main">
		<fieldset>
			<?php if(isset($message)){ ?>
				<div class="alert alert-success alert-dismissible" role="alert">
              <strong>System Message!</strong> <?= $message ?>
              <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
			<?php } ?>
			<form action="<?= site_url('User/register') ?>" method="post">
				Name :<input type="myinput" name="data[name]" id="name" class="form-control" placeholder="Enter your Name"></br>
				Mobile :<input type="number" name="data[mobile]" id="mobile" class="form-control" placeholder="Enter your number"></br>
				Email :<input type="email" name="data[email]" id="email" class="form-control" placeholder="Enter your email"></br>
				Address :<textarea name="data[address]" id="address" class="form-control" placeholder="Enter your address"></textarea></br>
				State :<select name="data[state]" onchange="loadcity();" id="state" class="form-control" >
					<option>---Select---</option>
					<?php foreach ($this->Usermodel->getstate() as $key => $list) { ?>
						<option value="<?=$list['id'] ?>"><?=$list['name'] ?></option>
					<?php } ?>
				</select></br>
				City :<select name="data[city]" id="city" class="form-control">
					<option>---Select---</option>
				</select>
				Password :<input type="myinput" name="data[password]" id="password" class="form-control" placeholder="Enter your password"></br>
				Gender: </br>
				Male<input type="radio" name="data[gender]" id="gender" value="male">
				Female<input type="radio" name="data[gender]" id="gender" value="female">
				Transgender<input type="radio" name="data[gender]" id="gender" value="transgender"></br>
				Qualification:</br>
				10th :<input type="checkbox" name="qualification[]" id="qualification" value="10th">
				12th :<input type="checkbox" name="qualification[]" id="qualification" value="12th">
				Btech :<input type="checkbox" name="qualification[]" id="qualification" value="Btech">
				<input type="submit" value="Submit" name="submit" id="submit" class="btn btn-success">
			</form>
		</fieldset>
		<center><h2>Already have an account? <a href="<?= site_url("User/index") ?>">Login Here</a></h2></center> 
	</div>
	<?php $this->load->view('common/footer'); ?>
	<script>
		function loadcity(){
				var sid=$('#state').val();
				//alert(sid);
				//exit;
				$.post("<?=site_url('User/getcity')?>",{"state_id":sid},function(res){
					//alert(res);
					$('#city').html(res);
				});
		}
	</script>

</body>
</html>