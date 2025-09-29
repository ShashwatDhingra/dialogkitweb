import 'package:flutter/material.dart';

/// A no-internet dialog with a visual illustration and retry button.
///
/// Supports dark/light themes and automatically handles package assets.
/// If the asset path starts with 'dk_assets/images/', it uses the package 'dialog_kit'.
class NoInternetDialog003 extends StatelessWidget {
  /// Path to the image asset. Package is automatically set if it starts with 'dk_assets/images/'.
  final String assetPath;

  /// The main title text.
  final String title;

  /// The subtitle text.
  final String subtitle;

  /// The retry button text.
  final String buttonText;

  /// Height of the dialog container.
  final double dialogHeight;

  /// Height of the image inside the dialog.
  final double imageHeight;

  /// Color of the retry button.
  final Color buttonColor;

  /// Whether the dialog is displayed in dark mode.
  final bool isDark;

  /// Callback when the retry button is pressed.
  final VoidCallback onPressed;

  const NoInternetDialog003({
    super.key,
    this.assetPath = 'lib/dk_assets/images/no_internet_2.png',
    this.title = 'Lost Connection',
    this.subtitle =
        'Whoops... no internet connection found. Check your connection.',
    this.buttonText = 'Try Again',
    this.dialogHeight = 400,
    this.imageHeight = 110,
    this.buttonColor = Colors.blue,
    this.isDark = false,
    this.onPressed = _defaultOnPressed,
  });

  static void _defaultOnPressed() {}

  @override
  Widget build(BuildContext context) {
    final bgColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final titleColor = isDark ? Colors.white : Colors.black87;
    final subtitleColor = isDark ? Colors.white70 : Colors.black54;

    // Check if asset belongs to package
    final bool isPackageAsset = assetPath.contains('dk_assets/images/');

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        height: dialogHeight,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Image
            Image.asset(
              assetPath,
              height: imageHeight,
              fit: BoxFit.contain,
              package: isPackageAsset ? 'dialog_kit' : null,
            ),
            const SizedBox(height: 20),

            // Title
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 10),

            // Subtitle
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: subtitleColor, height: 1.4),
            ),
            const SizedBox(height: 24),

            // Retry button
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
                    fontWeight: FontWeight.w600,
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
