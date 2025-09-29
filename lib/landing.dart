import 'dart:math';
import 'package:dialog_kit_web/constants/dk_hover.dart';
import 'package:dialog_kit_web/dialog_showcase.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DialogKitLanding extends StatefulWidget {
  const DialogKitLanding({super.key});

  @override
  State<DialogKitLanding> createState() => _DialogKitLandingState();
}

class _DialogKitLandingState extends State<DialogKitLanding>
    with TickerProviderStateMixin {
  late AnimationController _gradientController;
  late AnimationController _introController;
  late AnimationController _bgPulseController;
  late AnimationController _particleController;
  double buttonOpacity = 50;

  @override
  void initState() {
    super.initState();

    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..forward();

    _bgPulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
      lowerBound: 0.9,
      upperBound: 1.15,
    )..repeat(reverse: true);

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _gradientController.dispose();
    _introController.dispose();
    _bgPulseController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;
    final isTablet = size.width >= 600 && size.width < 1024;
    final titleFontSize = isMobile
        ? 42.0
        : isTablet
        ? 78.0
        : 118.0;

    final circleSize = isMobile
        ? size.width * 0.8
        : isTablet
        ? size.width * 0.6
        : 600.0;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // --- Soft Aurora Gradient Background ---
          AnimatedBuilder(
            animation: _gradientController,
            builder: (context, child) {
              return Center(
                child: ScaleTransition(
                  scale: _bgPulseController,
                  child: Container(
                    width: circleSize,
                    height: circleSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Colors.blue.withOpacity(0.12),
                          Colors.purple.withOpacity(0.08),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          // --- Floating Minimal Particles ---
          AnimatedBuilder(
            animation: _particleController,
            builder: (context, child) {
              final particles = List.generate(10, (i) {
                final angle =
                    (i / 10) * 2 * pi + (_particleController.value * 2 * pi);
                final radius = (isMobile ? 120 : 200) + (i * 10);
                final dx = cos(angle) * radius;
                final dy = sin(angle) * radius;

                return Positioned(
                  left: size.width / 2 + dx,
                  top: size.height / 2 + dy,
                  child: Container(
                    width: 3,
                    height: 3,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              });
              return Stack(children: particles);
            },
          ),

          // --- Main Content ---
          FadeTransition(
            opacity: _introController,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.9, end: 1.0).animate(
                CurvedAnimation(
                  parent: _introController,
                  curve: Curves.easeOutBack,
                ),
              ),
              child: SlideTransition(
                position:
                    Tween<Offset>(
                      begin: const Offset(0, 0.05),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: _introController,
                        curve: Curves.easeOut,
                      ),
                    ),
                child: Stack(
                  children: [
                    // --- Top Left Version ---
                    const Positioned(
                      top: 20,
                      left: 20,
                      child: Text(
                        "v 0.0.1",
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 13,
                          letterSpacing: 1,
                        ),
                      ),
                    ),

                    // --- Bottom Left ---
                    const Positioned(
                      bottom: 20,
                      left: 20,
                      child: Row(
                        children: [
                          Text(
                            "Made in Flutter with ",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              letterSpacing: 0.5,
                            ),
                          ),
                          Icon(Icons.favorite, color: Colors.red, size: 13),
                        ],
                      ),
                    ),

                    // --- Bottom Right (LinkedIn) ---
                    Positioned(
                      bottom: 20,
                      right: 20,
                      child: GestureDetector(
                        onTap: () {
                          () async {
                            final url = Uri.parse(
                              'https://www.linkedin.com/in/shashwat-dhingra-0792b1236/',
                            );
                            if (!await launchUrl(
                              url,
                              mode: LaunchMode.externalApplication,
                            )) {
                              throw 'Could not launch $url';
                            }
                          };
                        },
                        child: DkHoverText(text: "LinkedIn"),
                      ),
                    ),

                    // --- Center Hero ---
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // --- Animated Gradient Text ---
                          AnimatedBuilder(
                            animation: _gradientController,
                            builder: (context, child) {
                              return ShaderMask(
                                shaderCallback: (bounds) {
                                  return LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Colors.blue,
                                      Colors.purple,
                                      Colors.pink,
                                      Colors.orange,
                                    ],
                                    stops: [
                                      (_gradientController.value * 0.6).clamp(
                                        0.0,
                                        1.0,
                                      ),
                                      (_gradientController.value * 0.8).clamp(
                                        0.0,
                                        1.0,
                                      ),
                                      (_gradientController.value + 0.2).clamp(
                                        0.0,
                                        1.0,
                                      ),
                                      (_gradientController.value + 0.4).clamp(
                                        0.0,
                                        1.0,
                                      ),
                                    ],
                                  ).createShader(bounds);
                                },
                                child: Stack(
                                  children: [
                                    Text(
                                      "Dialog Kit",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: titleFontSize,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: isMobile ? 2 : 7,
                                        foreground: Paint()
                                          ..style = PaintingStyle.stroke
                                          ..strokeWidth = 2.5
                                          ..color = Colors.white,
                                      ),
                                    ),
                                    Text(
                                      "Dialog Kit",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: titleFontSize,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: isMobile ? 2 : 7,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 36),

                          // --- Get Started Button ---
                          MouseRegion(
                            onEnter: (event) {
                              buttonOpacity = 70;
                              setState(() {});
                            },
                            onExit: (event) {
                              buttonOpacity = 50;
                              setState(() {});
                            },
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const DialogShowcasePage(),
                                  ),
                                );
                              },
                              child: AnimatedScale(
                                scale: 1.0,
                                duration: const Duration(milliseconds: 200),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.linear,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isMobile ? 16 : 22,
                                    vertical: isMobile ? 8 : 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withAlpha(
                                      buttonOpacity.toInt(),
                                    ),
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                  child: Text(
                                    "Get Started",
                                    style: TextStyle(
                                      fontSize: isMobile ? 11 : 13,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white70,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
