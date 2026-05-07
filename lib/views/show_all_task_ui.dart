// ignore_for_file: sort_child_properties_last

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_task_app/models/task.dart';
import 'package:flutter_task_app/services/supabase_service.dart';
import 'package:flutter_task_app/views/add_task_ui.dart';

class ShowAllTaskUi extends StatefulWidget {
  const ShowAllTaskUi({super.key});

  @override
  State<ShowAllTaskUi> createState() => _ShowAllTaskUiState();
}

class _ShowAllTaskUiState extends State<ShowAllTaskUi> {
  //สร้าง instance/object/ตัวแทน
  final Service = SupabaseService();

  //สร้างตัวแปรเพื่อเก็บข้อมูล
  List<Task> tasks = [];

  //สร้างเมธอดเพื่อดึงข้อมูล
  void loadTasks() async {
    //ดึงข้อมูล
    final data = await Service.getAllTask();

    //เอาข้อมูลที่ดึงมา กำหนดให้กับตัวแปร
    setState(() {
      tasks = data;
    });
  }

  @override
  void initState() {
    super.initState();

    //เรียกใช้เมธอด loadTasks() ให้ทำงานตอนหน้าจอถูกเปิด
    loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        title: Text(
          'TASK ME',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      //floating ac buttom
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //เปิดไปหน้า addtaskui แบบย้อนกลับได้
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTaskUi(),
            ),
          );
        },
        child: Icon(
          Icons.add,
          color: Colors.blue[900],
        ),
      ),
      //ตำแหน่ง
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      // ส่วน body
      body: Center(
        child: Column(
          children: [
            //ส่วนแสดงรูปโลโก้
            SizedBox(height: 50),
            Image.asset(
              'assets/images/logo.png',
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 40),
            //ส่วนของ listview แสดงรายการข้อมูลงานที่ดึงมาจาก supabase
            Expanded(
              child: ListView.builder(
                // จำนวนรายการใน listview
                itemCount: tasks.length,
                // สร้างหน้าตาของแต่ละรายการใน listview
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      left: 30,
                      right: 30,
                      top: 5,
                      bottom: 5,
                    ),
                    child: ListTile(
                      title: Text(
                        'งาน: ${tasks[index].task_name}',
                      ),
                      // ternary operator _____ ? ______ = ______
                      subtitle: Text(
                        'สถานะ: ${tasks[index].task_status == true ? 'เสร็จสิ้น' : 'ยังไม่เสร็จ'}',
                      ),
                      trailing: Icon(
                        Icons.info,
                        color: Colors.green,
                      ),
                      leading: tasks[index].task_image_url == ''
                          ? Image.asset(
                              'assets/images/task.png',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            )
                          : Image.network(
                              tasks[index].task_image_url!,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                      tileColor:
                          index % 2 == 0 ? Colors.green[100] : Colors.amber[50],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
