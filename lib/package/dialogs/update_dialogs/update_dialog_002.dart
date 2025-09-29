import 'package:flutter/material.dart';

/// A vibrant update notification dialog with a focus on new features.
///
/// This dialog features a custom wave-like top banner and a list of new
/// features to highlight the benefits of updating. It's designed to adapt
/// to both light and dark themes.
class UpdateDialog002 extends StatelessWidget {
  /// The new app version number to display.
  final String version;

  /// A list of new features to highlight.
  final List<String> features;

  /// The callback to be triggered when the 'Update Now' button is pressed.
  final VoidCallback onUpdate;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  const UpdateDialog002({
    super.key,
    this.version = "1.0.1",
    this.features = const [
      "Improved performance",
      "New user interface",
      "Bug fixes",
    ],
    required this.onUpdate,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    // Determine colors based on the theme
    final Color buttonColor = isDark ? Colors.amber[700]! : Colors.redAccent;
    final Color textColor = isDark ? Colors.white : Colors.black87;
    final Color dialogBgColor = isDark ? Colors.grey[850]! : Colors.white;

    return Dialog(
      backgroundColor: dialogBgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 🔹 Top banner with a wave clipper and an icon
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16),
                child: ClipPath(
                  clipper: _WaveClipper(),
                  child: Container(
                    height: 120,
                    color: isDark ? Colors.indigo[900]! : Colors.yellow[700],
                  ),
                ),
              ),
              Positioned(
                top: -40, // 🚀 Positions the icon outside the dialog border
                child: Icon(
                  Icons.rocket,
                  size: 80,
                  color: isDark ? Colors.amber : Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 🔹 Title Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "NEW UPDATE AVAILABLE",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                Text(
                  "V$version",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.amberAccent : Colors.red,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // 🔹 Feature List
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(features.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    "${index + 1}. ${features[index]}",
                    style: TextStyle(fontSize: 14, color: textColor),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 20),

          // 🔹 Update Button
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: onUpdate,
              child: Text(
                "UPDATE NOW",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.black87 : Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A custom clipper to create a wave-like shape at the bottom of the banner.
/// This adds a fluid and dynamic look to the dialog.
class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 30);
    var firstControlPoint = Offset(size.width / 4, size.height);
    var firstEndPoint = Offset(size.width / 2, size.height - 30);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );
    var secondControlPoint = Offset(size.width * 3 / 4, size.height - 60);
    var secondEndPoint = Offset(size.width, size.height - 30);
    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
