<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Origin, X-Requested-With, Content-Type, Accept");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    http_response_code(200);
    exit();
}

include 'db_connect.php'; // ไฟล์นี้ต้องอยู่ในโฟลเดอร์เดียวกัน

$response = array();

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $name = $_POST['name'] ?? '';
    $email = $_POST['email'] ?? '';
    $phone = $_POST['phone'] ?? '';

    $target_dir = "uploads/";
    if (!file_exists($target_dir)) {
        mkdir($target_dir, 0777, true);
    }

    if (isset($_FILES['image'])) {
        $image_name = time() . "_" . basename($_FILES["image"]["name"]);
        $target_file = $target_dir . $image_name;

        if (move_uploaded_file($_FILES["image"]["tmp_name"], $target_file)) {
            $sql = "INSERT INTO students (name, email, phone, photo) VALUES ('$name', '$email', '$phone', '$image_name')";
            if ($conn->query($sql) === TRUE) {
                $response['status'] = 'success';
                $response['message'] = "บันทึกสำเร็จ";
            } else {
                $response['status'] = 'error';
                $response['message'] = "Database Error: " . $conn->error;
            }
        } else {
            $response['status'] = 'error';
            $response['message'] = "Upload Failed";
        }
    } else {
        $response['status'] = 'error';
        $response['message'] = "ไม่พบรูปภาพ";
    }
}
echo json_encode($response);
?>