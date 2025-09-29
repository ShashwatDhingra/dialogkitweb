import 'package:flutter/material.dart';

/// A versatile dialog for displaying the result of an operation (success or failure).
///
/// This dialog is designed to be highly reusable and visually distinct. It
/// automatically adapts its color scheme, icon, and button based on whether
/// the operation was a success or a failure. It supports both light and
/// dark themes.
class ResultDialog001 extends StatefulWidget {
  /// Whether the result is a success (`true`) or a failure (`false`).
  final bool isSuccess;

  /// The main message to display to the user.
  final String message;

  /// The text for the call-to-action button.
  final String buttonText;

  /// Bg Color
  final Color? bgColor;

  /// The callback to be triggered when the button is pressed.
  final VoidCallback? onPressed;

  /// The optional path to an asset image to display at the top of the dialog.
  /// If `null`, a default icon will be used.
  final String? imagePath;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  const ResultDialog001({
    super.key,
    required this.isSuccess,
    this.message = "Operation completed successfully.",
    this.buttonText = "OK",
    this.bgColor,
    this.onPressed,
    this.imagePath,
    this.isDark = false,
  });

  @override
  State<ResultDialog001> createState() => _ResultDialog001State();
}

class _ResultDialog001State extends State<ResultDialog001> {
  @override
  Widget build(BuildContext context) {
    // 🔹 Determine colors based on isSuccess and isDark properties
    final Color successColor =
        widget.bgColor ??
        (widget.isDark ? Colors.green.shade900 : Colors.blue.shade900);
    final Color failureColor =
        widget.bgColor ??
        (widget.isDark ? Colors.red.shade900 : Colors.red.shade900);
    final Color bgColor = widget.isSuccess ? successColor : failureColor;
    final Color textColor = widget.isSuccess ? Colors.white : Colors.white;
    final Color buttonColor = widget.isSuccess ? Colors.white : Colors.white;
    final Color buttonTextColor = widget.isSuccess ? bgColor : bgColor;

    // 🔹 Fallback icon for when no image path is provided
    final IconData fallbackIcon = widget.isSuccess
        ? Icons.check_circle
        : Icons.error_outline;

    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Material(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔹 Visual Indicator (Image or Icon)
            Padding(
              padding: const EdgeInsets.only(top: 32),
              child: widget.imagePath != null
                  ? Image.asset(widget.imagePath!, height: 120)
                  : Icon(fallbackIcon, color: textColor, size: 50),
            ),
            const SizedBox(height: 22),

            // 🔹 Message
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                widget.message,
                style: TextStyle(color: textColor, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 25),

            // 🔹 Call-to-action Button
            GestureDetector(
              onTap: widget.onPressed,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: buttonColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: Center(
                  child: Text(
                    widget.buttonText,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: buttonTextColor,
                    ),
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
