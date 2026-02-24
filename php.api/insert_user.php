<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Origin, X-Requested-With, Content-Type, Accept");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
include 'db_connect.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // รับค่าจาก Flutter
    $student_id = $_POST['student_id'] ?? '';
    $name = $_POST['name'] ?? '';
    $email = $_POST['email'] ?? '';
    $phone = $_POST['phone'] ?? '';
    $department = $_POST['department'] ?? '';

    $target_dir = "uploads/";
    if (isset($_FILES['image'])) {
        $image_name = time() . "_" . basename($_FILES["image"]["name"]);
        $target_file = $target_dir . $image_name;

        if (move_uploaded_file($_FILES["image"]["tmp_name"], $target_file)) {
            // บันทึกข้อมูลลงในคอลัมน์ที่เพิ่มใหม่
            $sql = "INSERT INTO users (student_id, name, email, phone, department, image) 
                    VALUES ('$student_id', '$name', '$email', '$phone', '$department', '$image_name')";
            
            if ($conn->query($sql) === TRUE) {
                echo json_encode(["status" => "success"]);
            } else {
                echo json_encode(["status" => "error", "message" => $conn->error]);
            }
        }
    }
}
?>