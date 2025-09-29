import 'package:flutter/material.dart';

/// A reusable dialog widget for indicating no internet connectivity.
///
/// This dialog provides a user-friendly message with a customizable icon,
/// gradient background, and a retry button. It supports both light and dark
/// themes with default values for all properties, making it highly reusable.
class NoInternetDialog001 extends StatelessWidget {
  /// The main title of the dialog.
  final String title;

  /// A descriptive subtitle explaining the issue.
  final String subtitle;

  /// Text for the action button.
  final String buttonText;

  /// The height of the dialog container.
  final double dialogHeight;

  /// Size of the icon displayed in the dialog.
  final double iconSize;

  /// The icon to display (default is [Icons.wifi_off]).
  final IconData icon;

  /// The color of the icon.
  final Color iconColor;

  /// The color of the action button.
  final Color buttonColor;

  /// Background gradient of the dialog container.
  final Gradient backgroundGradient;

  /// Whether the dialog should use dark mode styling.
  final bool isDark;

  /// Callback triggered when the action button is pressed.
  final VoidCallback onPressed;

  const NoInternetDialog001({
    super.key,
    this.title = "No internet connection",
    this.subtitle = "Please check your internet connection and try again",
    this.buttonText = "Retry",
    this.dialogHeight = 400,
    this.iconSize = 48,
    this.icon = Icons.wifi_off,
    this.iconColor = const Color(0xFFE57373),
    this.buttonColor = const Color(0xFFE57373),
    this.backgroundGradient = const LinearGradient(
      colors: [Color(0xFFFDE2E4), Color(0xFFFAD2CF)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    this.isDark = false,
    this.onPressed = _defaultOnPressed,
  });

  /// Default callback when no action is provided.
  static void _defaultOnPressed() {}

  @override
  Widget build(BuildContext context) {
    // 🔹 Determine gradient based on theme
    final Gradient bgGradient = isDark
        ? const LinearGradient(
            colors: [Color(0xFF2C2C2C), Color(0xFF1E1E1E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : backgroundGradient;

    // 🔹 Icon background color based on theme
    final Color iconBgColor = isDark
        ? const Color(0xFF3A3A3A)
        : const Color(0xFFF1F1F1);

    // 🔹 Text colors based on theme
    final Color titleColor = isDark ? Colors.white : Colors.black87;
    final Color subtitleColor = isDark ? Colors.white70 : Colors.black54;

    return Dialog(
      backgroundColor: Colors.transparent, // transparent to show gradient
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        height: dialogHeight,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: bgGradient,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🔹 Icon container
            Container(
              padding: const EdgeInsets.all(48),
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: iconSize, color: iconColor),
            ),
            const SizedBox(height: 24),

            // 🔹 Title
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 8),

            // 🔹 Subtitle
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: subtitleColor),
            ),
            const SizedBox(height: 24),

            // 🔹 Action button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  buttonText,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
