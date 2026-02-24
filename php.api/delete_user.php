<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
include 'db_connect.php';

$response = array();

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $id = $_POST['id'] ?? '';
    if (!empty($id)) {
        $sql = "DELETE FROM users WHERE id = $id";
        if ($conn->query($sql) === TRUE) {
            $response['status'] = 'success';
        } else {
            $response['status'] = 'error';
            $response['message'] = $conn->error;
        }
    }
}
echo json_encode($response);
?>