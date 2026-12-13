<?php
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
$db_host='localhost'; $db_user='root'; $db_pass=''; $db_name='db_ecommerce';
try { $koneksi=new mysqli($db_host,$db_user,$db_pass,$db_name); $koneksi->set_charset('utf8mb4'); }
catch(mysqli_sql_exception $e){http_response_code(500);exit('Koneksi database gagal. Pastikan MySQL aktif dan database.sql sudah diimpor.');}
if(session_status()!==PHP_SESSION_ACTIVE) session_start();
function rupiah($angka){return 'Rp'.number_format((float)$angka,0,',','.');}
function h($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');}
function redirect($url){header('Location: '.$url);exit;}
function cart_count(){return array_sum($_SESSION['keranjang']??[]);}
function csrf_token(){if(empty($_SESSION['csrf']))$_SESSION['csrf']=bin2hex(random_bytes(32));return $_SESSION['csrf'];}
function csrf_check(){if(!hash_equals($_SESSION['csrf']??'',$_POST['csrf']??'')){http_response_code(400);exit('Permintaan tidak valid. Muat ulang halaman dan coba lagi.');}}
function fetch_product(mysqli $db,int $id):?array{$s=$db->prepare('SELECT * FROM produk WHERE id=?');$s->bind_param('i',$id);$s->execute();return $s->get_result()->fetch_assoc()?:null;}
function cart_items(mysqli $db):array{$items=[];foreach($_SESSION['keranjang']??[] as $id=>$qty){$p=fetch_product($db,(int)$id);if($p){$p['jumlah']=(int)$qty;$p['subtotal']=$p['harga']*$qty;$items[]=$p;}}return $items;}
function cart_total(array $items):float{return array_sum(array_column($items,'subtotal'));}
