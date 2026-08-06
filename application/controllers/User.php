<?php

class User extends CI_Controller {

    public function __construct() {
        parent::__construct();
        $this->load->database();
        $this->load->model('Usermodel');
        $this->load->helper(array('url', 'file', 'form'));
        $this->load->library('form_validation');
        $this->load->library("pagination");
        $this->config->load('myconfig');
    }

    public function index()
    {
      // Setting the session data correctly using set_userdata()
      $this->session->set_userdata('userid', 'user1');
      if(!isset($this->session->userdata['userid'])){
          $this->load->view('index');
      }else{
          $dataset['result']=$this->Usermodel->product();
          $this->load->view('myshop',$dataset);
      }
    }

    public function logout(){
        $this->session->unset_userdata('userid');
        $this->index();
    }

    public function fblogin(){
      if(isset($_POST['email'])){
        $this->db->where(['email'=>$_POST['email']]);
        $result=$this->db->get('register');
        $row=$result->row_array();
        if(count($row)){
          $this->session->set_userdata(['userid'=>$row['id']]);
        }else{
          $this->db->insert('register',['email'=>$_POST['email'],'name'=>$_POST['name']]);
          $id=$this->db->insert_id();
          $this->session->set_userdata(['userid'=>$id]);
        }
        $dataset['result']=$this->Usermodel->product();
        $this->load->view('myshop',$dataset);
      }else{
        $this->index();
      }
    }

    public function login(){
        if(!isset($this->session->userdata['userid'])){
                $dataset=[];
            if (isset($_POST['login'])) {
                $name=$_POST['email'];
                $password=$_POST['password'];
                $data=$this->Usermodel->login($name,$password);
                if ($data) {
                    $this->session->set_userdata(['userid'=>$data['id']]);
                    $dataset['result']=$this->Usermodel->product();
                    $this->load->view('myshop',$dataset);
                }else{
                    $data['message'] = "Invalid username or password";
                    $this->load->view('index',$data);
                }
            }else{
                $this->load->view('index');
            }
        }else{
            $this->index();
        }
    }

    public function register(){
        if (!isset($this->session->userdata['userid'])) {
            $dataset=[];
           if (isset($_POST['submit'])) {
              $data=$_POST['data'];
              $data['qualification']=implode(',',$_POST['qualification']);
              $res=$this->Usermodel->register($data);
              $dataset['message']="Register successfuly";
           }
           $this->load->view('register',$dataset);
        }else{
            $this->index();
        }
    }

    public function buynow(){
       if (isset($this->session->userdata['userid'])) {
           $dataset=[];
           if (isset($_POST['id'])) {
            $id=$_POST['id'];
            $dataset['result']=$this->Usermodel->buynow($id);
            $dataset['postData']=$_POST;
            $this->load->view('product',$dataset);
           }else{
            $dataset['result']=$this->Usermodel->product();
            $this->load->view('myshop',$dataset);
           }
       }else{
         $this->index();
       }
    }

    public function success(){
      $this->load->view('success');
    }
    public function failure(){
      $this->load->view('failure');
    }

    public function getcity(){
    $state_id=$_POST['state_id'];
    $res=$this->Usermodel->getcity($state_id);
    echo "<option value=''> ----select----</option>";
    foreach ($res as $key => $value) {
      echo "<option value=".$value['id'].">".$value['name']."</option>";
    }
    exit;
  }

}
