import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

// ============================================================
//  Theme / Colors
// ============================================================

class AppColors {
  static const Color primary = Color(0xFF1976D2);
  static const Color primaryDark = Color(0xFF0D47A1);
  static const Color primaryLight = Color(0xFF42A5F5);
  static const Color pastel = Color(0xFFE3F2FD);
  static const Color pastelDeep = Color(0xFFBBDEFB);
  static const Color textDark = Color(0xFF0D2A4A);
  static const Color textSub = Color(0xFF5C7A99);

  static const LinearGradient main = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
  );

  static const LinearGradient background = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFE3F2FD), Color(0xFFF5FAFF), Colors.white],
  );
}

// Slide + Fade เมื่อเปลี่ยนหน้า (ใช้กับ Navigator.push เดิมได้เลย)
class _SlideFadeTransitionsBuilder extends PageTransitionsBuilder {
  const _SlideFadeTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
      PageRoute<T> route,
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
      ) {
    final curved = animation.drive(CurveTween(curve: Curves.easeOutCubic));
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: curved.drive(
          Tween<Offset>(begin: const Offset(0.12, 0), end: Offset.zero),
        ),
        child: child,
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Calculator',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.pastel,
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: _SlideFadeTransitionsBuilder(),
            TargetPlatform.iOS: _SlideFadeTransitionsBuilder(),
            TargetPlatform.windows: _SlideFadeTransitionsBuilder(),
            TargetPlatform.macOS: _SlideFadeTransitionsBuilder(),
            TargetPlatform.linux: _SlideFadeTransitionsBuilder(),
            TargetPlatform.fuchsia: _SlideFadeTransitionsBuilder(),
          },
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// ============================================================
//  Shared UI Widgets
// ============================================================

// Fade In + เลื่อนขึ้นเล็กน้อย เมื่อเปิดหน้า (รองรับการหน่วงเวลาแบบเรียงลำดับ)
class _FadeSlideIn extends StatelessWidget {
  final Widget child;
  final int delayMs;

  const _FadeSlideIn({required this.child, this.delayMs = 0});

  @override
  Widget build(BuildContext context) {
    final int total = 600 + delayMs;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delayMs / total, 1.0, curve: Curves.easeOutCubic),
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

// Scale เมื่อกด + ยกตัว/เงาเมื่อ Hover (Web / Desktop)
class _PressableScale extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final double radius;

  const _PressableScale({
    required this.child,
    required this.onTap,
    this.radius = 24,
  });

  @override
  State<_PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<_PressableScale> {
  bool _pressed = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final double scale = _pressed ? 0.95 : (_hovered ? 1.02 : 1.0);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.radius),
              boxShadow: [
                BoxShadow(
                  color: _hovered
                      ? const Color(0x551976D2)
                      : const Color(0x2E1976D2),
                  blurRadius: _hovered ? 26 : 16,
                  offset: Offset(0, _hovered ? 12 : 8),
                ),
              ],
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

// ปุ่มสีฟ้า Gradient
class _GradientButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _GradientButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return _PressableScale(
      radius: 20,
      onTap: onPressed,
      child: Container(
        height: 58,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColors.main,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// พื้นหลัง + AppBar แบบ Gradient ใช้ร่วมกันทั้ง 2 หน้าคำนวณ
class _CalcScaffold extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _CalcScaffold({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.main),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.background),
        child: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(children: children),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ส่วนหัวของหน้าคำนวณ (Icon + ชื่อ + คำอธิบาย)
class _CalcHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _CalcHeader({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            gradient: AppColors.main,
            borderRadius: BorderRadius.circular(22),
            boxShadow: const [
              BoxShadow(
                color: Color(0x401976D2),
                blurRadius: 16,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 36),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSub,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// การ์ดสำหรับครอบช่องกรอกข้อมูล
class _InputCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _InputCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.pastelDeep, width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A1976D2),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.edit_note_rounded,
                  color: AppColors.primary, size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }
}

// ช่องกรอกตัวเลข (ใช้ TextField + Controller เดิม)
class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final String unit;

  const _InputField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
      decoration: InputDecoration(
        label: Text(label),
        labelStyle: const TextStyle(color: AppColors.textSub),
        floatingLabelStyle: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
        prefixIcon: Icon(icon, color: AppColors.primary),
        suffixText: unit,
        suffixStyle: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
        filled: true,
        fillColor: const Color(0xFFF1F8FF),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.pastelDeep, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}

// การ์ดแสดงผลลัพธ์ (เปลี่ยนสี/ตัวเลขแบบ Animation)
class _ResultCard extends StatelessWidget {
  final bool active;
  final String caption;
  final String summary;
  final String label;
  final String value;
  final String unit;

  const _ResultCard({
    required this.active,
    required this.caption,
    required this.summary,
    required this.label,
    required this.value,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 26),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: active
              ? const [Color(0xFF0D47A1), Color(0xFF1E88E5)]
              : const [Color(0xFF3F7FC4), Color(0xFF64A8E8)],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x401976D2),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.insights_rounded,
                  color: Colors.white, size: 22),
              const SizedBox(width: 8),
              Text(
                caption,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0x26FFFFFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              summary,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
          const SizedBox(height: 6),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            switchInCurve: Curves.easeOutBack,
            transitionBuilder: (child, anim) {
              return FadeTransition(
                opacity: anim,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.8, end: 1.0).animate(anim),
                  child: child,
                ),
              );
            },
            child: FittedBox(
              key: ValueKey<String>(value),
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            unit,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
//  หน้าเมนู (เริ่มต้นที่หน้านี้)
// ============================================================

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.background),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ---------- Header ----------
              Container(
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                  gradient: AppColors.main,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(40),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x401976D2),
                      blurRadius: 24,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -40,
                      right: -30,
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0x1AFFFFFF),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -50,
                      left: -40,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0x14FFFFFF),
                        ),
                      ),
                    ),
                    SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 36, 24, 44),
                        child: _FadeSlideIn(
                          child: Column(
                            children: [
                              Container(
                                width: 84,
                                height: 84,
                                decoration: BoxDecoration(
                                  color: const Color(0x33FFFFFF),
                                  borderRadius: BorderRadius.circular(28),
                                  border: Border.all(
                                    color: const Color(0x66FFFFFF),
                                    width: 1.5,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.calculate_rounded,
                                  color: Colors.white,
                                  size: 48,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'Smart Calculator',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'เครื่องมือคำนวณที่ใช้งานง่าย',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFFE3F2FD),
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ---------- Menu Cards ----------
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _FadeSlideIn(
                          delayMs: 150,
                          child: Padding(
                            padding: EdgeInsets.only(left: 4, bottom: 16),
                            child: Text(
                              'เลือกเครื่องมือ',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textDark,
                              ),
                            ),
                          ),
                        ),
                        _FadeSlideIn(
                          delayMs: 250,
                          child: _MenuCard(
                            icon: Icons.crop_square_rounded,
                            title: 'คำนวณพื้นที่สี่เหลี่ยม',
                            subtitle: 'กว้าง × ยาว = พื้นที่ (ตารางเมตร)',
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          Calculate1Page()));
                            },
                          ),
                        ),
                        const SizedBox(height: 18),
                        _FadeSlideIn(
                          delayMs: 400,
                          child: _MenuCard(
                            icon: Icons.view_in_ar_rounded,
                            title: 'ปริมาตรลูกบาศก์',
                            subtitle: 'ด้าน × ด้าน × ด้าน = ปริมาตร',
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          Calculate2Page()));
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// การ์ดเมนู 1 ใบ
class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return _PressableScale(
      onTap: onTap,
      radius: 26,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: AppColors.pastelDeep, width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 66,
              height: 66,
              decoration: BoxDecoration(
                gradient: AppColors.main,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, color: Colors.white, size: 34),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSub,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: AppColors.pastel,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.primary,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
//  หน้าคำนวณ 1 : พื้นที่สี่เหลี่ยม
// ============================================================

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

  void calculate() {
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
    return _CalcScaffold(
      title: 'คำนวณพื้นที่สี่เหลี่ยม',
      children: [
        const _FadeSlideIn(
          child: _CalcHeader(
            icon: Icons.crop_square_rounded,
            title: 'พื้นที่สี่เหลี่ยม',
            subtitle: 'กรอกความกว้างและความยาว แล้วกดคำนวณ',
          ),
        ),
        const SizedBox(height: 24),
        _FadeSlideIn(
          delayMs: 120,
          child: _InputCard(
            title: 'ข้อมูลที่ต้องการ',
            children: [
              _InputField(
                controller: widthController,
                label: 'กว้าง (เมตร)',
                icon: Icons.swap_horiz_rounded,
                unit: 'เมตร',
              ),
              const SizedBox(height: 16),
              _InputField(
                controller: lengthController,
                label: 'ยาว (เมตร)',
                icon: Icons.swap_vert_rounded,
                unit: 'เมตร',
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        _FadeSlideIn(
          delayMs: 240,
          child: _GradientButton(
            label: 'คำนวณ',
            icon: Icons.calculate_rounded,
            onPressed: calculate,
          ),
        ),
        const SizedBox(height: 26),
        _FadeSlideIn(
          delayMs: 360,
          child: _ResultCard(
            active: area > 0,
            caption: 'ผลลัพธ์',
            summary: 'กว้าง ${w} เมตร ยาว ${l} เมตร',
            label: 'พื้นที่สี่เหลี่ยม เท่ากับ',
            value: '${area}',
            unit: 'ตารางเมตร',
          ),
        ),
      ],
    );
  }
}

// ============================================================
//  หน้าคำนวณ 2 : ปริมาตรลูกบาศก์
// ============================================================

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
      // ใส่สูตร แทนค่าตัวแปร
      volume = w * w * w;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _CalcScaffold(
      title: 'ปริมาตรลูกบาศก์',
      children: [
        const _FadeSlideIn(
          child: _CalcHeader(
            icon: Icons.view_in_ar_rounded,
            title: 'ปริมาตรลูกบาศก์',
            subtitle: 'กรอกความยาวด้าน แล้วกดคำนวณ',
          ),
        ),
        const SizedBox(height: 24),
        _FadeSlideIn(
          delayMs: 120,
          child: _InputCard(
            title: 'ข้อมูลที่ต้องการ',
            children: [
              _InputField(
                controller: sideController,
                label: 'ด้าน (เมตร)',
                icon: Icons.straighten_rounded,
                unit: 'เมตร',
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        _FadeSlideIn(
          delayMs: 240,
          child: _GradientButton(
            label: 'คำนวณ',
            icon: Icons.calculate_rounded,
            onPressed: calculate,
          ),
        ),
        const SizedBox(height: 26),
        _FadeSlideIn(
          delayMs: 360,
          child: _ResultCard(
            active: volume > 0,
            caption: 'ผลลัพธ์',
            summary: 'ด้าน ${w}',
            label: 'ปริมาตรลูกบาศก์ เท่ากับ',
            value: '${volume}',
            unit: 'ลูกบาศก์เซนติเมตร',
          ),
        ),
      ],
    );
  }
}