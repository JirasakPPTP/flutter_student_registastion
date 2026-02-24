<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
include 'db_connect.php';

// ดึงข้อมูลคอลัมน์ใหม่ student_id และ department ออกมาด้วย
$sql = "SELECT id, student_id, name, email, phone, department, image FROM users ORDER BY id DESC";
$result = $conn->query($sql);

$data = array();
if ($result) {
    while($row = $result->fetch_assoc()) {
        $data[] = $row;
    }
}
echo json_encode($data);
?>