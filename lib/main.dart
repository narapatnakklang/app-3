
import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF0F6FF),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF2563EB), foregroundColor: Colors.white, centerTitle: true),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2563EB),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF1F6FF),
          contentPadding: const EdgeInsets.all(16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD5E4FF)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD5E4FF)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF2563EB), width: 2),
          ),
        ),
      ),
      home: const MenuPage(),
    );
  }
}
// หน้าเมนู
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFEAF3FF), Color(0xFFD5E7FF)])),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.calculate_rounded, size: 85, color: Color(0xFF2563EB)),
                const SizedBox(height: 12),
                const Text(
                  'Calculator',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF173B75)),
                ),
                const Text(
                  'โปรแกรมคำนวณพื้นที่และปริมาตร',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Color(0xFF64748B)),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => Calculate1Page(),
                    ));
                  },
                  icon: const Icon(Icons.crop_square),
                  label: const Text('คำนวณพื้นที่สี่เหลี่ยม'),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => Calculate2Page(),
                    ));
                  },
                  icon: const Icon(Icons.view_in_ar),
                  label: const Text('ปริมาตรลูกบาศก์'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// หน้าคำนวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}
class _Calculate1PageState extends State<Calculate1Page> {
  // พื้นที่ = กว้าง x ยาว
  final widthController = TextEditingController();
  final lengthController = TextEditingController();
  double area = 0;
  double w = 0;
  double l = 0;
  void calculate() {
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;
    setState(() {
      area = w * l;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณพื้นที่สี่เหลี่ยม')),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFEAF3FF), Color(0xFFD5E7FF)])),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // การ์ดแสดงผลลัพธ์
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.blue.withOpacity(0.10), blurRadius: 14, offset: const Offset(0, 5)),
                  ],
                ),
                child: Column(
                  children: [
                    const Icon(Icons.calculate_rounded, size: 48, color: Color(0xFF2563EB)),
                    const SizedBox(height: 14),
                    Text('กว้าง $w เมตร  |  ยาว $l เมตร', style: const TextStyle(fontSize: 16, color: Color(0xFF64748B))),
                    const SizedBox(height: 12),
                    const Text('พื้นที่สี่เหลี่ยม',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF173B75))),
                    const SizedBox(height: 6),
                    Text('$area ตารางเมตร', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              // การ์ดกรอกข้อมูล
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.blue.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 4)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('กรอกข้อมูล',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF173B75))),
                    const SizedBox(height: 18),
                    TextField(
                      controller: widthController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'กว้าง (เมตร)',
                        prefixIcon: Icon(Icons.looks_one_outlined),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: lengthController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'ยาว (เมตร)',
                        prefixIcon: Icon(Icons.looks_two_outlined),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: calculate,
                      icon: const Icon(Icons.calculate),
                      label: const Text('คำนวณ'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// หน้าคำนวณ 2 : ปริมาตรลูกบาศก์
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});
  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}
class _Calculate2PageState extends State<Calculate2Page> {
  double w = 0;
  double volume = 0;
  final sideController = TextEditingController();
  void calculate() {
    w = double.tryParse(sideController.text) ?? 0;
    setState(() {
      volume = w * w * w;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ปริมาตรลูกบาศก์')),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFEAF3FF), Color(0xFFD5E7FF)])),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // การ์ดแสดงผลลัพธ์
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.blue.withOpacity(0.10), blurRadius: 14, offset: const Offset(0, 5)),
                  ],
                ),
                child: Column(
                  children: [
                    const Icon(Icons.view_in_ar_rounded, size: 48, color: Color(0xFF2563EB)),
                    const SizedBox(height: 14),
                    Text('ด้าน $w เมตร', style: const TextStyle(fontSize: 16, color: Color(0xFF64748B))),
                    const SizedBox(height: 12),
                    const Text('ปริมาตรลูกบาศก์',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF173B75))),
                    const SizedBox(height: 6),
                    Text('$volume ลูกบาศก์เซนติเมตร',
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              // การ์ดกรอกข้อมูล
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.blue.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 4)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('กรอกข้อมูล',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF173B75))),
                    const SizedBox(height: 18),
                    TextField(
                      controller: sideController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'ด้าน (เมตร)',
                        prefixIcon: Icon(Icons.looks_one_outlined),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: calculate,
                      icon: const Icon(Icons.calculate),
                      label: const Text('คำนวณ'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
