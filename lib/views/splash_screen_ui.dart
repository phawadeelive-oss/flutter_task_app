import 'package:flutter/material.dart';
import 'package:flutter_task_app/views/show_all_task_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    // โค้ดหน่วงเวลา 3วินาที แล้วเปิดไปหน้าShowAllTaskUiแบบย้อนกลับไม่ได้
    Future.delayed(
      //ระยะเวลาหน่วง
      Duration(seconds: 3),
      //สิ่งที่ค้องทำเมื่อครบเวลา
      (){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ShowAllTaskUi(),
          ),
        );
      }
    );
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[900],
      body: Stack(
        children: [
          //ชั้นที่1
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 25),
                Text(
                  '🎉 TASK ME 🎉',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 25),
                CircularProgressIndicator(
                  color: Colors.white,
                ),
              ],
            ),
          ),
          //ชั้นที่2
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Created by Phawadee SAU',
                  style: TextStyle(
                    color: Colors.grey[300],
                  ),
                ),
                Text(
                  'Southeast Asia University',
                  style: TextStyle(
                    color: Colors.grey[300],
                  ),
                ),
                SizedBox(height: 80),
              ],
            ),
          )
        ],
      ),
    );
  }
}
