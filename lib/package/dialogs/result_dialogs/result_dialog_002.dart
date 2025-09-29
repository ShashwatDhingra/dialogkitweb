import 'package:flutter/material.dart';

/// A sleek and modern result dialog with a prominent circular icon.
///
/// This dialog is designed to provide clear, immediate feedback on the success or
/// failure of an operation. Its colors and icon dynamically change based on
/// the result, and it includes a subtle shadow effect for a polished look.
class ResultDialog002 extends StatelessWidget {
  /// Whether the result is a success (`true`) or a failure (`false`).
  final bool isSuccess;

  /// The main title of the dialog.
  final String title;

  /// The message displayed to the user.
  final String message;

  /// The text for the call-to-action button.
  final String buttonText;

  /// The callback to be triggered when the button is pressed.
  final VoidCallback? onPressed;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  const ResultDialog002({
    super.key,
    this.isSuccess = true,
    this.title = "Success!",
    this.message = "Your action was completed successfully.",
    this.buttonText = "OK",
    this.onPressed,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    // 🔹 Determine colors based on isSuccess and isDark properties
    final Color mainColor = isSuccess
        ? (isDark ? Colors.green.shade700 : Colors.green)
        : (isDark ? Colors.red.shade700 : Colors.red);
    final Color dialogBgColor = isDark ? Colors.grey[900]! : Colors.white;
    final Color titleColor = isDark ? Colors.white : Colors.black;
    final Color messageColor = isDark ? Colors.grey[400]! : Colors.grey.shade700;

    // 🔹 Select the appropriate icon
    final IconData icon = isSuccess ? Icons.check : Icons.close;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: BoxDecoration(
          color: dialogBgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            // 🔹 Circular icon with a prominent shadow
            Container(
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: mainColor,
                boxShadow: [
                  BoxShadow(
                    color: mainColor.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 48),
            ),
            const SizedBox(height: 30),
            // 🔹 Title
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 4),
            // 🔹 Message
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: messageColor),
            ),
            const SizedBox(height: 28),
            // 🔹 Call-to-action button text
            GestureDetector(
              onTap: onPressed,
              child: Text(
                buttonText,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: mainColor,
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
