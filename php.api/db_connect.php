<?php
$servername = "localhost";
$username = "root";
$password = ""; 
$dbname = "shop"; // ชื่อฐานข้อมูลของคุณ

$conn = new mysqli($servername, $username, $password, $dbname);
$conn->set_charset("utf8");

if ($conn->connect_error) {
    die(json_encode(["error" => "Connection failed"]));
}
?>