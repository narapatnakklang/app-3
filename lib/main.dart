
import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // เพิ่มธีมตกแต่งแอป
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFEAF3FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            color: Color(0xFF173B75),
            fontSize: 16,
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2563EB),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2563EB),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFFBFDBFE),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFFBFDBFE),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFF2563EB),
              width: 2,
            ),
          ),
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFEAF3FF),
              Color(0xFFD5E7FF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Calculate1Page(),
                        ),
                      );
                    },
                    child: const Text("คำนวณพื้นที่สี่เหลี่ยม"),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Calculate2Page(),
                        ),
                      );
                    },
                    child: const Text("ปริมาตรลูกบาศก์"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
// หน้าคํานวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  // พื้นที่ x กว้าง x ยาว
  // output = input1 * input2

  // ========ประกาศตัวแปร คำนวณ =============
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 0;
  double l = 0;

  void calculate(){
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      // ใส่สูตร แทนค่าตัวแปร
      area = w * l;
    });
  }

  // ======== สร้างหน้าจอ ============

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('คำนวณพื้นที่สี่เหลื่ยม')),
        body: Column(
          children: [
            Text("กว้าง ${w} เมตร ยาว ${l} เมตร"),
            Text("พื้นที่สี่เหลื่ยม เท่ากับ ${area} ตารางเมตร"),
            TextField(
              controller: widthController,
              decoration: InputDecoration(label: Text("กว้าง (เมตร)"),
                  icon: Icon(Icons.looks_one_outlined),
                  iconColor: Colors.pink
              ),
            ),
            TextField(
                controller: lengthController,
                decoration: InputDecoration(label: Text("ยาว (เมตร)"),
                    icon: Icon(Icons.looks_two_outlined),
                    iconColor: Colors.pink
                )
            ),
            SizedBox( height: 20,),
            ElevatedButton(
                onPressed: calculate,
                child: Text("คำนวณ")
            )
          ],
        )
    );
  }
}

//ปริมาตรลูกบาศก์

class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});
  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page>{

  double w = 0;
  double volume = 0;

  final sideController = TextEditingController();

  void calculate(){
    w = double.tryParse(sideController.text) ?? 0;

    setState(() {
      // ใส่สูตร แทนค่าตัวแปร
      volume = w * w * w;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('ปริมาตรลูกบาศก์')),
        body: Column(
          children: [
            Text("ด้าน ${w} "),
            Text("ปริมาตรลูกบาศก์ เท่ากับ ${volume} ลูกบาศก์เซนติเมตร"),
            TextField(
              controller: sideController,
              decoration: InputDecoration(label: Text("ด้าน (เมตร)"),
                  icon: Icon(Icons.looks_one_outlined),
                  iconColor: Colors.pink
              ),
            ),
            SizedBox( height: 20,),
            ElevatedButton(
                onPressed: calculate,
                child: Text("คำนวณ")
            )
          ],
        )
    );
  }
}
