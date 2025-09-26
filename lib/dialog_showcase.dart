import 'dart:math';
import 'dart:ui';

import 'package:dialog_kit_web/res/rating_dialogs_list.dart';
import 'package:dialog_kit_web/res/update_dialogs_list.dart';
import 'package:dialog_kit_web/widgets/installation_widget.dart';
import 'package:ease_x/ease_x.dart';
import 'package:flutter/material.dart';

import 'res/dialog_item_model.dart';

class DialogShowcasePage extends StatefulWidget {
  const DialogShowcasePage({super.key});

  @override
  State<DialogShowcasePage> createState() => _DialogShowcasePageState();
}

class _DialogShowcasePageState extends State<DialogShowcasePage>
    with SingleTickerProviderStateMixin {
  Map<String, dynamic> categories = {
    "Update Dialogs": updateDialogList,
    'Rating Dialogs': ratingDialogList,
  };

  int selectedCategory = 0;
  DialogItem? selectedDialog;

  late AnimationController _controller;
  final int particleCount = 50;
  final List<Offset> particles = [];
  final List<Offset> velocities = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )..repeat();

    final size = MediaQueryData.fromWindow(WidgetsBinding.instance.window).size;
    final random = Random();
    for (int i = 0; i < particleCount; i++) {
      particles.add(
        Offset(
          random.nextDouble() * size.width,
          random.nextDouble() * size.height,
        ),
      );
      velocities.add(
        Offset(
          (random.nextDouble() - 0.5) * 0.5,
          (random.nextDouble() - 0.5) * 0.5,
        ),
      );
    }

    _controller.addListener(() {
      setState(() {
        for (int i = 0; i < particleCount; i++) {
          final p = particles[i] + velocities[i];
          final w = size.width;
          final h = size.height;
          double x = p.dx, y = p.dy;
          if (x < 0 || x > w)
            velocities[i] = Offset(-velocities[i].dx, velocities[i].dy);
          if (y < 0 || y > h)
            velocities[i] = Offset(velocities[i].dx, -velocities[i].dy);
          particles[i] = Offset(p.dx.clamp(0, w), p.dy.clamp(0, h));
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // --- Animated Dark Gradient ---
          const AnimatedGradientBackground(),

          // --- Slight Blur overlay ---
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(color: Colors.black.withOpacity(0.2)),
          ),

          // --- Particles Layer ---
          CustomPaint(
            size: size,
            painter: _ParticlePainter(particles: particles),
          ),

          // --- Main UI ---
          Row(
            children: [
              // Sidebar
              Container(
                width: 200,
                padding: const EdgeInsets.symmetric(
                  vertical: 40,
                  horizontal: 16,
                ),
                child: ListView(
                  children: [
                    const Text(
                      "Categories",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 30),
                    ...List.generate(categories.length, (i) {
                      final isSelected = i == selectedCategory;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategory = i;
                            selectedDialog = null;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 14,
                          ),
                          child: Text(
                            categories.entries.toList()[i].key,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.white54,
                              fontSize: 13,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),

              // Showcase Area
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: selectedDialog == null
                      ? _buildDialogGrid(
                          categories.entries.toList()[selectedCategory].value,
                        )
                      : _buildDialogDetail(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDialogGrid(List<DialogItem> dialogs) {
    return GridView.builder(
      key: ValueKey("grid_${dialogs.first.id}"),
      padding: const EdgeInsets.all(40),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 24,
        crossAxisSpacing: 24,
      ),
      itemCount: dialogs.length,
      itemBuilder: (context, i) {
        final d = dialogs[i];
        return GestureDetector(
          onTap: () => setState(() => selectedDialog = d),
          child: Container(
            // padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(width: 0.3, color: Colors.white),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  flex: 7,
                  child: Image.asset(
                    d.previewImage,
                    fit: BoxFit.contain,
                  ).pad(all: 12),
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          d.id,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDialogDetail() => InstallationWidget();
}

// --- Particle Painter ---
class _ParticlePainter extends CustomPainter {
  final List<Offset> particles;
  _ParticlePainter({required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..strokeWidth = 1;

    // Draw lines between close particles
    for (int i = 0; i < particles.length; i++) {
      for (int j = i + 1; j < particles.length; j++) {
        final dist = (particles[i] - particles[j]).distance;
        if (dist < 100) {
          final alpha = (1.0 - dist / 100) * 0.2;
          paint.color = Colors.white.withOpacity(alpha);
          canvas.drawLine(particles[i], particles[j], paint);
        }
      }
    }

    // Draw particles
    for (final p in particles) {
      canvas.drawCircle(p, 2, Paint()..color = Colors.white.withAlpha(27));
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) => true;
}

// --- Animated Gradient Background ---
class AnimatedGradientBackground extends StatefulWidget {
  const AnimatedGradientBackground({super.key});

  @override
  State<AnimatedGradientBackground> createState() =>
      _AnimatedGradientBackgroundState();
}

class _AnimatedGradientBackgroundState extends State<AnimatedGradientBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1 + 2 * _animation.value, -1),
              end: Alignment(1 - 2 * _animation.value, 1),
              colors: [Colors.black, Colors.black, Colors.black],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
        );
      },
    );
  }
}
