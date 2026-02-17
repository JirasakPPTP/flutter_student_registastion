<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ลงทะเบียนสมาชิก</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="card shadow">
            <div class="card-header bg-primary text-white">
                <h4>📝 ลงทะเบียนสมาชิก</h4>
            </div>
            <div class="card-body">
                <form action="api_save.php" method="POST" enctype="multipart/form-data">
                    <div class="mb-3">
                        <label>ชื่อ-นามสกุล:</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label>อีเมล:</label>
                        <input type="email" name="email" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label>เบอร์โทรศัพท์:</label>
                        <input type="text" name="phone" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label>รูปโปรไฟล์:</label>
                        <input type="file" name="profile_image" class="form-control" accept="image/*" required>
                    </div>
                    
                    <button type="submit" class="btn btn-success w-100">💾 บันทึกข้อมูล</button>
                </form>
                <a href="list.php" class="btn btn-secondary w-100 mt-2">ดูรายชื่อสมาชิก</a>
            </div>
        </div>
    </div>
</body>
</html>