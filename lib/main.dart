import 'package:flutter/material.dart';
import 'package:flutter_task_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

//-------------------------------------
void main() async{
  //กำหนดค่าติดต้่อกกับ project บน suppabase ที่จะทำงานด้วย--------------------
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://gygongdbohixishzuqoi.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imd5Z29uZ2Rib2hpeGlzaHp1cW9pIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzcyODE4MTgsImV4cCI6MjA5Mjg1NzgxOH0.Db9WHRYIHEl4Av9Xmy-Ap_1l31mz4QDL2TmEPMM9rg8',
  );

  //---------------------------------------------------------------------
  runApp(
    FlutterTaskApp(),
  );
}

//-------------------------------------
class FlutterTaskApp extends StatefulWidget {
  const FlutterTaskApp({super.key});

  @override
  State<FlutterTaskApp> createState() => _FlutterTaskAppState();
}

class _FlutterTaskAppState extends State<FlutterTaskApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreenUi(),
        theme: ThemeData(
            textTheme: GoogleFonts.promptTextTheme(
          Theme.of(context).textTheme,
        )));
  }
}
