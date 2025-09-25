import 'dart:math';
import 'dart:ui';

import 'package:dialog_kit_web/widgets/installation_widget.dart';
import 'package:ease_x/ease_x.dart';
import 'package:flutter/material.dart';

class DialogShowcasePage extends StatefulWidget {
  const DialogShowcasePage({super.key});

  @override
  State<DialogShowcasePage> createState() => _DialogShowcasePageState();
}

class _DialogShowcasePageState extends State<DialogShowcasePage>
    with SingleTickerProviderStateMixin {
  final List<String> categories = [
    "Alerts",
    "Confirmations",
    "Custom",
    "Bottom Sheets",
    "Full Screens",
  ];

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
                            categories[i],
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
                      ? _buildDialogGrid(demoDialogs)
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
              color: Colors.grey.shade900.withAlpha(150),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  flex: 7,
                  child: Image.asset(
                    'assets/update_dialogs/update_dialog_01.png',
                    fit: BoxFit.contain,
                  ).pad(all: 12),
                ),
                const SizedBox(height: 16),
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
              colors: [
                const Color(0xFF0F2027),
                const Color(0xFF203A43),
                const Color(0xFF2C5364),
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
        );
      },
    );
  }
}

// --- Demo Dialog Model ---
class DialogItem {
  final String id;
  final String previewImage;
  final String fullWidgetCode;
  final String packageUsageCode;

  DialogItem({
    required this.id,
    required this.previewImage,
    required this.fullWidgetCode,
    required this.packageUsageCode,
  });
}

// --- Demo Dialogs ---
final demoDialogs = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/update_dialogs/update_dialog_001.png",
    fullWidgetCode: """
class MyDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hello"),
      content: Text("This is DK001"),
    );
  }
}
""",
    packageUsageCode:
        'RatingDialogService.showDialog(DK001, title: "Text", onPressed: () {});',
  ),
  DialogItem(
    id: "DK002",
    previewImage: "assets/dialog1.png",
    fullWidgetCode: """
class MyDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hello"),
      content: Text("This is DK002"),
    );
  }
}
""",
    packageUsageCode:
        'RatingDialogService.showDialog(DK002, title: "Text", onPressed: () {});',
  ),
];
