import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'list_screen.dart';

class RegistrationScreen extends StatefulWidget {
  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();

  XFile? _image;
  Uint8List? _imageBytes;
  final picker = ImagePicker();
  bool _isLoading = false;

  Future chooseImage() async {
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      final bytes = await pickedImage.readAsBytes();
      setState(() {
        _image = pickedImage;
        _imageBytes = bytes;
      });
    }
  }

  Future saveData() async {
    if (_imageBytes == null) return;
    setState(() {
      _isLoading = true;
    });

    try {
      // 🟢 ระบุ IP พร้อม Port 8080 ให้ตรงกับ XAMPP
      String baseUrl = "http://127.0.0.1:8080";
      var uri = Uri.parse(
        "$baseUrl/flutter_student_registastion/php.api/insert_user.php",
      );

      var request = http.MultipartRequest('POST', uri);
      request.fields['name'] = _nameCtrl.text;
      request.fields['email'] = _emailCtrl.text;
      request.fields['phone'] = _phoneCtrl.text;

      request.files.add(
        http.MultipartFile.fromBytes(
          'image',
          _imageBytes!,
          filename: _image!.name,
        ),
      );

      var response = await request.send();
      if (response.statusCode == 200) {
        // เมื่อสำเร็จ ให้ไปหน้าแสดงรายชื่อ
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ListScreen()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("เชื่อมต่อ Server ไม่ได้: $e")));
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ลงทะเบียนนักเรียน")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: chooseImage,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  border: Border.all(color: Colors.grey),
                ),
                child: _imageBytes != null
                    ? Image.memory(_imageBytes!, fit: BoxFit.cover)
                    : Icon(Icons.camera_alt, size: 50),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: "ชื่อ-นามสกุล",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _emailCtrl,
              decoration: InputDecoration(
                labelText: "อีเมล",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _phoneCtrl,
              decoration: InputDecoration(
                labelText: "เบอร์โทรศัพท์",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: saveData,
                    child: Text("บันทึกข้อมูล"),
                  ),
          ],
        ),
      ),
    );
  }
}
