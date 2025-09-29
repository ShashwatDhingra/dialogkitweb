import 'package:flutter/material.dart';

/// A no-internet dialog that shows a visual illustration and retry button.
///
/// Supports both dark and light themes. Automatically handles package assets
/// if the asset path starts with 'dk_assets/images/'.
class NoInternetDialog002 extends StatelessWidget {
  /// The path to the image asset to display.
  /// If it starts with 'dk_assets/images/', the package is automatically set to 'dialog_kit'.
  final String assetPath;

  /// The main title text.
  final String title;

  /// The subtitle text.
  final String subtitle;

  /// The retry button text.
  final String buttonText;

  /// The height of the dialog container.
  final double dialogHeight;

  /// The height of the image inside the dialog.
  final double imageHeight;

  /// The color of the retry button.
  final Color buttonColor;

  /// Whether to display the dialog in dark mode.
  final bool isDark;

  /// Callback when the retry button is pressed.
  final VoidCallback onPressed;

  const NoInternetDialog002({
    super.key,
    this.assetPath = 'lib/dk_assets/images/no_internet_1.png',
    this.title = "Whoops",
    this.subtitle =
        "It looks like you’re offline.\nPlease check your internet connection and try again.",
    this.buttonText = "Retry",
    this.dialogHeight = 400,
    this.imageHeight = 120,
    this.buttonColor = const Color(0xFFE57373),
    this.isDark = false,
    this.onPressed = _defaultOnPressed,
  });

  static void _defaultOnPressed() {}

  @override
  Widget build(BuildContext context) {
    // Dark / light mode overrides
    final backgroundColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final titleColor = isDark ? Colors.white : Colors.black87;
    final subtitleColor = isDark ? Colors.white70 : Colors.black54;

    // Determine if asset is from package
    final bool isPackageAsset = assetPath.contains('dk_assets/images/');

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        height: dialogHeight,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: backgroundColor,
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
                fontSize: 22,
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
