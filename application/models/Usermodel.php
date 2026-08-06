<?php

class Usermodel extends CI_Model {

    public function __construct() {
        parent::__construct();
        $this->load->library('session');
        $this->load->database();
    }

    public function register($data) {
        $this->db->insert('register',$data);
        return 1;
    }

    public function db_select($table, $cond, $fields, $limit = '', $start = '') {
        $this->db->select($fields);
        $this->db->where($cond);
        $this->db->limit($limit, $start);
        $res = $this->db->get($table);
        return $res->result_array();
    }

    public function db_query($sql) {
        $res = $this->db->query($sql);
        return $res->result_array();
    }

    public function db_update($table, $cond, $dataset) {
        $this->db->where($cond);
        $res = $this->db->update($table, $dataset);
        return 1;
    }

    public function login($email,$password){
        $this->db->where(['email'=>$email,'password'=>$password]);
        $result=$this->db->get('register');
        $row=$result->row_array();
        return $row;
    }

    public function product(){
        $result=$this->db->get('product');
        $res=$result->result_array();
        return $res;
    }
    public function buynow($id){
        $this->db->where(['id'=>$id]);
        $result=$this->db->get('product');
        $row=$result->row_array();
        return $row;        
    }
    public function getstate(){
        $res=$this->db->get('state',$data);
        $statelist=$res->result_array();
        return $statelist;
    }
    public function getcity($state_id){
        $this->db->where('state_id',$state_id);
        $res=$this->db->get('city');
        $rows=$res->result_array();
        return $rows;
    }
}
