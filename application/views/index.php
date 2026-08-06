<!DOCTYPE html>
<html>
<?php $this->load->view('common/header'); ?>
<body>
	<div id="header" class="container">
		<center><h1> Welcome In My Shop </h1></center>
	</div>
	<div id="main">
     <fieldset>
        <?php if(isset($message)){ ?>
           <div class="alert alert-danger alert-dismissible" role="alert">
              <strong>System Message!</strong> <?= $message ?>
              <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
        <?php } ?>
     	<form action="<?= site_url('User/login') ?>" method="post">
            User Email: <input type = "email" class="form-control" name="email" id="email" placeholder="Enter your Email" required><br />
            Password: <input type = "password" class="form-control" name="password" id="password" placeholder="Enter your password" required><br />
            <center><input type="submit" value="Login" name="login" id="login" class="btn btn-success"></center>
        </form>
     </fieldset></br>
     <div class="container">
     	<form action="<?= site_url('User/register') ?>" method="post">
     		<center><h2> Don't have account? <input type="submit" value="Register Here" name="register" id="register" class="btn btn-success"></h2></center></br>
 		</form>
       <center><a class="btn btn-success" onClick="call_fb()" scope="public_profile,email"><img alt=""  src="<?php echo base_url();?>assets/images/fb-login.png" alt="facebook" /></a></center> 
        <script>
            function call_fb()
                {
                    FB.login(
                        function (response) {
                            checkLoginState(); //This is a call to a different function...
                        },
                        {scope: 'email,public_profile'}
                    );
                }
                // This is called with the results from from FB.getLoginStatus().
                function statusChangeCallback(response)
                {
                    console.log('statusChangeCallback');
                    console.log(response);
                    if (response.status === 'connected') {
                        // Logged into your app and Facebook.
                        testAPI();
                    } else if (response.status === 'not_authorized') {
                        // The person is logged into Facebook, but not your app.
                        document.getElementById('status').innerHTML = 'Please log ' + 'into this app.';
                    } else {
                        // The person is not logged into Facebook, so we're not sure if
                        // they are logged into this app or not.
                        document.getElementById('status').innerHTML = 'Please log ' + 'into Facebook.';

                    }
                }
                // This function is called when someone finishes with the Login
                // Button.  See the onlogin handler attached to it in the sample
                // code below.
                function checkLoginState()
                {
                    FB.getLoginStatus(function (response) {
                        statusChangeCallback(response);
                    });
                }

                window.fbAsyncInit = function ()
                {
                    FB.init({
                        appId: '4385000431527707',
                        cookie: true, // enable cookies to allow the server to access   old app id : 2421423851264024
                        // the session
                        xfbml: true, // parse social plugins on this page
                        version: 'v2.6' // use graph api version 2.5
                    });

                };

                // Load the SDK asynchronously
                (function (d, s, id)
                {
                    var js, fjs = d.getElementsByTagName(s)[0];
                    if (d.getElementById(id))
                        return;
                    js = d.createElement(s);
                    js.id = id;
                    js.src = "//connect.facebook.net/en_US/sdk.js";
                    fjs.parentNode.insertBefore(js, fjs);
                }(document, 'script', 'facebook-jssdk'));

                // Here we run a very simple test of the Graph API after login is
                // successful.  See statusChangeCallback() for when this call is made.
                function testAPI()
                {
                    console.log('Welcome!  Fetching your information.... ');
                    FB.api('/me', {fields: 'email,name,gender'}, function (response) {
                        console.log(response.email);
                        //alert(response.email);
                        //alert(response.name);  by ajax
                       $.post("<?= site_url(); ?>/User/fblogin",{'email':response.email,'name':response.name},function(res){
                           window.location.href="<?= site_url(); ?>";
                       });
                    });
                }
        </script>

     </div>
	</div>
	<?php $this->load->view('common/footer'); ?>

</body>
</html>