import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'registration_screen.dart';

class ListScreen extends StatefulWidget {
  @override
  _ListScreenState createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  // ฟังก์ชันสำหรับกำหนด Base URL
  String getBaseUrl() {
    // หากรันบน Chrome ให้ใช้ localhost | หากรันบน Android Emulator ให้ใช้ 10.0.2.2
    return kIsWeb ? "http://localhost" : "http://10.0.2.2";
  }

  Future<List> getStudents() async {
    var url = Uri.parse("${getBaseUrl()}/flutter_student_registastion/php.api/get_users.php");
    try {
      var response = await http.get(url);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      print("Error fetching data: $e");
    }
    return [];
  }

  Future<void> deleteStudent(String id) async {
    var url = Uri.parse("${getBaseUrl()}/flutter_student_registastion/php.api/delete_user.php");
    try {
      var response = await http.post(url, body: {'id': id});
      var data = json.decode(response.body);
      if (data['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("ลบข้อมูลสำเร็จ")));
        setState(() {}); 
      }
    } catch (e) {
      print("Delete error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("รายชื่อนักเรียน"),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: Icon(Icons.person_add),
            onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => RegistrationScreen())),
          )
        ],
      ),
      body: FutureBuilder<List>(
        future: getStudents(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data!.isEmpty) return Center(child: Text("ยังไม่มีข้อมูลนักเรียน"));

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              var student = snapshot.data![index];
              
              // 🔴 Path รูปภาพสำคัญมาก (ตรวจสอบให้ตรงกับรูปที่ 18)
              String imageUrl = "${getBaseUrl()}/flutter_student_registastion/php.api/uploads/${student['image']}";

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                elevation: 3,
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey[200],
                    // ใช้ Image.network เพื่อความเสถียรในการโหลดผ่าน Web
                    child: ClipOval(
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        width: 60,
                        height: 60,
                        errorBuilder: (context, error, stackTrace) => Icon(Icons.person, size: 30),
                      ),
                    ),
                  ),
                  title: Text(
                    "${student['student_id'] ?? 'N/A'} - ${student['name'] ?? 'ไม่มีชื่อ'}",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "คณะ: ${student['department'] ?? '-'}\nอีเมล: ${student['email']}\nโทร: ${student['phone']}",
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _showDeleteDialog(student['id'].toString()),
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showDeleteDialog(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("ยืนยันการลบ"),
        content: Text("คุณแน่ใจหรือไม่ว่าต้องการลบข้อมูลนี้?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("ยกเลิก")),
          TextButton(
            onPressed: () { Navigator.pop(context); deleteStudent(id); },
            child: Text("ลบ", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}