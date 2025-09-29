import 'package:flutter/material.dart';

/// A sleek and modern update notification dialog.
///
/// This dialog features a dynamic curved top banner and adapts to light and dark
/// themes. It's designed to inform the user about a new app version with
/// clear, actionable buttons.
class UpdateDialog001 extends StatelessWidget {
  /// The new app version number to display.
  final String version;

  /// The callback to be triggered when the 'Close' button is pressed.
  final VoidCallback? onClose;

  /// The callback to be triggered when the 'Get It Now!' button is pressed.
  final VoidCallback? onUpdate;

  /// The text for the 'Close' button.
  final String closeText;

  /// The text for the 'Get It Now!' button.
  final String updateText;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  const UpdateDialog001({
    super.key,
    this.version = "1.0.1",
    this.onClose,
    this.onUpdate,
    this.closeText = "CLOSE",
    this.updateText = "GET IT NOW!",
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    // Determine button colors based on the isDark property
    final Color buttonTextColor = isDark ? Colors.white : Colors.black87;
    final Color outlinedButtonColor = isDark ? Colors.white : Colors.amber;

    return Dialog(
      backgroundColor: isDark ? Colors.grey[850] : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 🔹 Top Banner with rocket image
          ClipPath(
            clipper: _BottomCurveClipper(),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: Image.asset(
                "lib/dk_assets/images/update_space_bg_001.jpg",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                package: 'dialog_kit',
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 🔹 Title
          Text(
            "New Update is available",
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.amberAccent : Colors.red,
            ),
          ),

          const SizedBox(height: 12),

          // 🔹 Version text
          Text(
            'Version Available: $version',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white70 : Colors.black,
            ),
          ),

          const SizedBox(height: 20),

          // 🔹 Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // CLOSE button
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(color: outlinedButtonColor, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: onClose,
                    child: Text(
                      closeText,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: outlinedButtonColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // GET IT NOW! button
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: outlinedButtonColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: onUpdate,
                    child: Text(
                      updateText,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: buttonTextColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A custom clipper to create a gentle curve at the bottom of the top banner.
/// This gives the dialog a unique, modern look.
class _BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 30);
    final firstControlPoint = Offset(size.width / 4, size.height);
    final firstEndPoint = Offset(size.width / 2, size.height - 20);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );
    final secondControlPoint = Offset(size.width * 3 / 4, size.height - 40);
    final secondEndPoint = Offset(size.width, size.height - 10);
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
