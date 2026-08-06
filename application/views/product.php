<!DOCTYPE html>
<html>
<?php $this->load->view('common/header'); ?>
<body onload="submitPayuForm()">
    <div id="header" class="container">
        <center><h1> Payment Detail </h1></center>
    </div>
    <div id="main" class="container">
        <div class="col-md-4">
            <img src='<?= base_url() ?>assets/images/products/personal/<?= $result['filename'] ?>' height=300 width=330 padding-top=50px/>
            <br/><center><h1><?= $result['price']?></h1></center><br/>
        </div>
        <div class="col-md-8">
            <?php
            // New Merchant credentials
            $MERCHANT_KEY = "668e4c8ce718a34f645067a6";
            $SALT = "298285b742b9ce26312680a6ce2adc8b";

            // PayU base URL for the sandbox environment
            $PAYU_BASE_URL = "https://merchant.paytme.com"; // Sandbox Mode
            // $PAYU_BASE_URL = "https://secure.payu.in"; // Production Mode

            $action = '';

            $posted = array();
            $_POST = $postData;
            if(!empty($_POST)) {
                foreach($_POST as $key => $value) {    
                    $posted[$key] = $value; 
                }
            }

            $formError = 0;

            if(empty($posted['txnid'])) {
                // Generate random transaction id
                $txnid = substr(hash('sha256', mt_rand() . microtime()), 0, 20);
            } else {
                $txnid = $posted['txnid'];
            }
            $hash = '';
            // Hash Sequence
            $hashSequence = "key|txnid|amount|productinfo|firstname|email|udf1|udf2|udf3|udf4|udf5|udf6|udf7|udf8|udf9|udf10";
            if(empty($posted['hash']) && sizeof($posted) > 0) {
                if(
                    empty($posted['key']) ||
                    empty($posted['txnid']) ||
                    empty($posted['amount']) ||
                    empty($posted['firstname']) ||
                    empty($posted['email']) ||
                    empty($posted['phone']) ||
                    empty($posted['productinfo']) ||
                    empty($posted['surl']) ||
                    empty($posted['furl']) ||
                    empty($posted['service_provider'])
                ) {
                    $formError = 1;
                } else {
                    $hashVarsSeq = explode('|', $hashSequence);
                    $hash_string = '';    
                    foreach($hashVarsSeq as $hash_var) {
                        $hash_string .= isset($posted[$hash_var]) ? $posted[$hash_var] : '';
                        $hash_string .= '|';
                    }

                    $hash_string .= $SALT;

                    $hash = strtolower(hash('sha512', $hash_string));
                    $action = $PAYU_BASE_URL . '/_payment';
                }
            } elseif(!empty($posted['hash'])) {
                $hash = $posted['hash'];
                $action = $PAYU_BASE_URL . '/_payment';
            }
            ?>

            <body>
                <center><h2>PayU Form</h2></center>
                <br/>
                <?php if($formError) { ?>
                    <span style="color:red">Please fill all mandatory fields.</span>
                    <br/><br/>
                <?php } ?>
                <form action="<?php echo $action; ?>" method="post" name="payuForm">
                    <input type="hidden" name="key" value="<?php echo $MERCHANT_KEY ?>" />
                    <input type="hidden" name="hash" value="<?php echo $hash ?>"/>
                    <input type="hidden" name="txnid" value="<?php echo $txnid ?>" />
                    <table>
                        <tr>
                            <td><b>Mandatory Parameters</b></td>
                        </tr>
                        <tr>
                            <td>Amount: </td>
                            <td><input name="amount" value="<?php echo (empty($posted['amount'])) ? $result['price'] : $posted['amount'] ?>" /></td>
                            <td>First Name: </td>
                            <td><input name="firstname" id="firstname" value="<?php echo (empty($posted['firstname'])) ? '' : $posted['firstname']; ?>" /></td>
                        </tr>
                        <tr>
                            <td>Email: </td>
                            <td><input name="email" id="email" value="<?php echo (empty($posted['email'])) ? '' : $posted['email']; ?>" /></td>
                            <td>Phone: </td>
                            <td><input name="phone" value="<?php echo (empty($posted['phone'])) ? '' : $posted['phone']; ?>" /></td>
                        </tr>
                        <tr>
                            <td>Product Info: </td>
                            <td colspan="3"><textarea name="productinfo"><?php echo (empty($posted['productinfo'])) ? $result['productinfo'] : $posted['productinfo'] ?></textarea></td>
                        </tr>
                        <tr>
                            <td>Success URI: </td>
                            <td colspan="3"><input type="hidden" name="surl" value="<?php echo (empty($posted['surl'])) ? site_url('User/success') : $posted['surl'] ?>" size="64" /></td>
                        </tr>
                        <tr>
                            <td>Failure URI: </td>
                            <td colspan="3"><input type="hidden" name="furl" value="<?php echo (empty($posted['furl'])) ? site_url('User/failure') : $posted['furl'] ?>" size="64" /></td>
                        </tr>

                        <tr>
                            <td colspan="3"><input type="hidden" name="service_provider" value="payu_paisa" size="64" /></td>
                        </tr>

                        <tr>
                            <?php if(!$hash) { ?>
                                <td colspan="4">
                                    <input type="hidden" name="id" value="<?php echo (empty($posted['id'])) ? $result['id'] : $posted['id'] ?>" size="64" />
                                    <input type="submit" value="Pay Now" class="btn btn-success" />
                                </td>
                            <?php } ?>
                        </tr>
                    </table>
                </form>
            </div>
        </div>
    </div>
    <?php $this->load->view('common/footer'); ?>
<script>
    var hash = '<?php echo $hash ?>';
    function submitPayuForm() {
        if(hash == '') {
            return;
        }
        var payuForm = document.forms.payuForm;
        payuForm.submit();
    }
</script>
</body>
</html>
