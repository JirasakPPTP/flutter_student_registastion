import 'dart:convert';
import 'package:flutter/foundation.dart'; // สำหรับเช็ค kIsWeb
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'registration_screen.dart';

class ListScreen extends StatefulWidget {
  @override
  _ListScreenState createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  // ฟังก์ชันสำหรับดึงข้อมูลจาก API
  Future<List> getStudents() async {
    // กำหนด URL ให้ตรงกับ Port 8080 ของ XAMPP ในเครื่องคุณ
    String baseUrl = kIsWeb ? "http://127.0.0.1:8080" : "http://10.0.2.2:8080";
    var url = Uri.parse("$baseUrl/flutter_student_registastion/php.api/get_users.php");
    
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("รายชื่อนักเรียน"),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: Icon(Icons.person_add),
            onPressed: () {
              Navigator.pushReplacement(
                context, 
                MaterialPageRoute(builder: (context) => RegistrationScreen())
              );
            },
          )
        ],
      ),
      body: FutureBuilder<List>(
        future: getStudents(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
            return Center(child: Text("เกิดข้อผิดพลาด: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("ยังไม่มีข้อมูลนักเรียน"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              var student = snapshot.data![index];
              
              // กำหนด Path รูปภาพให้ตรงกับโฟลเดอร์ uploads ใน XAMPP
              String baseUrl = kIsWeb ? "http://127.0.0.1:8080" : "http://10.0.2.2:8080";
              String imageUrl = "$baseUrl/flutter_student_registastion/php.api/uploads/${student['photo']}";

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                elevation: 3,
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: NetworkImage(imageUrl),
                    // ถ้าโหลดรูปไม่ได้ให้โชว์ Icon แทน
                    onBackgroundImageError: (exception, stackTrace) => Icon(Icons.person),
                  ),
                  title: Text(
                    student['name'] ?? 'ไม่มีชื่อ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "อีเมล: ${student['email']}\nโทร: ${student['phone']}",
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
      // ปุ่มกดเพื่อ Refresh ข้อมูล
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.refresh),
        onPressed: () {
          setState(() {});
        },
      ),
    );
  }
}