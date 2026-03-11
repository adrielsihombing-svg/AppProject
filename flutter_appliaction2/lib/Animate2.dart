import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'Home_Page.dart';

class Animate2 extends StatefulWidget {
  final String? imagePath;
  final AnimationType2 animationType;

  const Animate2({
    super.key,
    this.imagePath,
    this.animationType = AnimationType2.zoomIn,
  });

  @override
  State<Animate2> createState() => _Animate2State();
}

enum AnimationType2 { zoomIn, rotate, bounce, fadeScale }

class _Animate2State extends State<Animate2> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<Offset> _bounceAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    // Zoom In Animation
    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    // Rotate Animation
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    // Bounce Animation
    _bounceAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    // Fade Scale Animation
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();

    // Navigate ke Home_Page setelah animasi selesai
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Home_Page()),
        );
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                if (widget.animationType == AnimationType2.zoomIn) ...[
                  // Zoom In Animation
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: _buildImageWidget(),
                  ),
                ] else if (widget.animationType == AnimationType2.rotate) ...[
                  // Rotate Animation
                  RotationTransition(
                    turns: _rotationAnimation as Animation<double>,
                    child: _buildImageWidget(),
                  ),
                ] else if (widget.animationType == AnimationType2.bounce) ...[
                  // Bounce Animation
                  SlideTransition(
                    position: _bounceAnimation,
                    child: _buildImageWidget(),
                  ),
                ] else if (widget.animationType == AnimationType2.fadeScale) ...[
                  // Fade Scale Animation
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: _buildImageWidget(),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 50),
            // Tulisan Selamat Datang
            FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                children: [
                  const Text(
                    "Selamat Datang",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 112, 152, 212),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Bersiaplah untuk pengalaman terbaik",
                    style: TextStyle(
                      fontSize: 14,
                      color: Color.fromARGB(255, 112, 152, 212),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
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
          Icons.check_circle,
          size: 80,
          color: Colors.white,
        ),
      );
    }
  }
}
