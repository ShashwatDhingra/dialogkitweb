import 'package:flutter/material.dart';

/// A prominent and action-focused update dialog.
///
/// This dialog presents a simple, clear call-to-action with a large
/// update icon and a concise message. It includes a visible "Close" button
/// for easy dismissal and adapts to light and dark themes.
class UpdateDialog004 extends StatelessWidget {
  /// Callback triggered when the 'Get Update Now' button is pressed.
  final VoidCallback onUpdate;

  /// Callback triggered when the close icon is tapped.
  final VoidCallback? onClose;

  /// The main title of the dialog.
  final String title;

  /// The subtitle/description of the dialog.
  final String subtitle;

  /// The text of the update button.
  final String updateButtonText;

  /// Whether the dialog should use dark mode.
  final bool isDark;

  const UpdateDialog004({
    super.key,
    required this.onUpdate,
    this.onClose,
    this.title = "New Update is Available",
    this.subtitle =
        "It seems you're using an older app version.\nUpdate for the newest features and experience.",
    this.updateButtonText = "GET UPDATE NOW",
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color dialogBgColor = isDark ? Colors.grey[850]! : Colors.white;
    final Color titleColor = isDark ? Colors.white : Colors.black;
    final Color subtitleColor = isDark ? Colors.white70 : Colors.black54;
    final Color buttonColor = isDark ? Colors.amber[700]! : Colors.green;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        height: 700, //* Just to make the outer area touchable...
        // color: Colors.white, //* Uncomment this, you'll understand
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🔹 Close button
            GestureDetector(
              onTap:
                  onClose ??
                  () {
                    Navigator.pop(context);
                  },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[700] : Colors.white70,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.close, color: titleColor, size: 20),
              ),
            ),
            const SizedBox(height: 30),

            // 🔹 Main dialog card
            Material(
              borderRadius: BorderRadius.circular(20),
              color: dialogBgColor,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 🔹 Rocket Image
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: Container(
                      color: Colors.lightBlue,
                      child: Image.asset(
                        "lib/dk_assets/images/update_rocket_bg_004.png",
                        fit: BoxFit.cover,
                        package: 'dialog_kit',
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 🔹 Title
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // 🔹 Subtitle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: subtitleColor,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Update button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: onUpdate,
                        child: Text(
                          updateButtonText,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
