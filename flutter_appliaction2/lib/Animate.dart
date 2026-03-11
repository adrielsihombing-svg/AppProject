import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'Login.dart';
import 'Home_Page.dart';

class Animate extends StatefulWidget {
  final String? imagePath;
  final AnimationType animationType;
  final String nextPage;

  const Animate({
    super.key,
    this.imagePath,
    this.animationType = AnimationType.slideUp,
    this.nextPage = 'home',
  });

  @override
  State<Animate> createState() => _AnimateState();
}

enum AnimationType { slideUp, waterDrop }

class _AnimateState extends State<Animate> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();

    // Navigate ke halaman selanjutnya setelah animasi selesai
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        if (widget.nextPage == 'login') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Login()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Home_Page()),
          );
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 204, 216, 235),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (widget.animationType == AnimationType.slideUp) ...[
              // Slide Up Animation
              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: _buildImageWidget(),
                ),
              ),
            ] else if (widget.animationType == AnimationType.waterDrop) ...[
              // Water Drop Animation
              FadeTransition(
                opacity: _fadeAnimation,
                child: CustomPaint(
                  painter: WaterDropPainter(_controller.value),
                  child: SizedBox(
                    width: 200,
                    height: 300,
                    child: Center(
                      child: _buildImageWidget(),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildImageWidget() {
    if (widget.imagePath != null && widget.imagePath!.isNotEmpty) {
      // Jika berupa path gambar
      if (widget.imagePath!.startsWith('assets/')) {
        return Image.asset(
          widget.imagePath!,
          width: 150,
          height: 150,
          fit: BoxFit.contain,
        );
      } else {
        // Gambar dari file path
        return Image.file(
          File(widget.imagePath!),
          width: 150,
          height: 150,
          fit: BoxFit.contain,
        );
      }
    } else {
      // Default icon jika tidak ada gambar
      return Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color.fromARGB(255, 112, 152, 212),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 112, 152, 212).withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: const Icon(
          Icons.login,
          size: 80,
          color: Colors.white,
        ),
      );
    }
  }
}

// Custom Painter untuk efek tetesan air
class WaterDropPainter extends CustomPainter {
  final double animationValue;

  WaterDropPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color.fromARGB(255, 112, 152, 212).withOpacity(
        0.3 - (animationValue * 0.3),
      )
      ..style = PaintingStyle.fill;

    // Tetesan air pertama
    final wave1 = math.sin(animationValue * math.pi * 2) * 10;
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2 - 50 + wave1),
      (20 + animationValue * 30).toDouble(),
      paint,
    );

    // Tetesan air kedua
    final wave2 = math.sin((animationValue + 0.3) * math.pi * 2) * 10;
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2 + 50 + wave2),
      (15 + animationValue * 25).toDouble(),
      Paint()
        ..color = const Color.fromARGB(255, 112, 152, 212).withOpacity(
          0.2 - (animationValue * 0.2),
        )
        ..style = PaintingStyle.fill,
    );

    // Efek gelombang
    final wavePath = Path();
    for (double x = 0; x <= size.width; x += 10) {
      final y = size.height / 2 + 
          math.sin(x / 20 + animationValue * math.pi * 2) * 15;
      if (x == 0) {
        wavePath.moveTo(x, y);
      } else {
        wavePath.lineTo(x, y);
      }
    }
    
    canvas.drawPath(
      wavePath,
      Paint()
        ..color = const Color.fromARGB(255, 112, 152, 212).withOpacity(0.2)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(WaterDropPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
