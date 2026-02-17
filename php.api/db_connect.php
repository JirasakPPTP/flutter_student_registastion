<?php
$servername = "localhost";
$username = "root";
$password = ""; 
$dbname = "shop"; // ต้องเป็นชื่อฐานข้อมูล 'shop' ตามรูป

$conn = new mysqli($servername, $username, $password, $dbname);
$conn->set_charset("utf8");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>