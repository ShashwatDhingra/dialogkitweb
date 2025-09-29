import 'package:flutter/material.dart';

/// A reusable success dialog.
///
/// Features:
/// - Shows success icon and message
/// - Continue button
/// - Dark/light theme support
class AccountSetupDialog005 extends StatefulWidget {
  /// Text for the continue button
  final String continueButtonText;

  /// Primary color (button, highlights)
  final Color primaryColor;

  /// Enable dark theme
  final bool isDark;

  /// Success message to display
  final String successMessage;

  /// Callback when continue button is tapped
  final VoidCallback? onContinue;

  const AccountSetupDialog005({
    super.key,
    this.continueButtonText = 'Continue',
    this.primaryColor = const Color(0xFF1A73E8),
    this.isDark = false,
    this.successMessage = 'Successful',
    this.onContinue,
  });

  @override
  State<AccountSetupDialog005> createState() => _AccountSetupDialog005State();
}

class _AccountSetupDialog005State extends State<AccountSetupDialog005> {
  @override
  Widget build(BuildContext context) {
    // Text colors based on dark mode
    final textColor = widget.isDark ? Colors.white : Colors.black;
    final hintColor = widget.isDark ? Colors.grey[400] : Colors.grey[600];

    // Success icon and background colors
    final successIconColor =
        widget.isDark ? Colors.green[300] : const Color(0xFF28A745);
    final successBackgroundColor =
        widget.isDark ? Colors.green[900] : const Color(0xFFD4EDDA);

    // Background color for the dialog
    final bgColor = widget.isDark ? const Color(0xFF2C2C2C) : Colors.white;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          color: bgColor,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Success icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: successBackgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_outline,
                  size: 48,
                  color: successIconColor,
                ),
              ),
              const SizedBox(height: 24),

              // Main title
              Text(
                "Account verified!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),

              // Success message
              Text(
                widget.successMessage,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: hintColor),
              ),
              const SizedBox(height: 24),

              // Continue button
              ElevatedButton(
                onPressed: widget.onContinue ??
                    () {
                      Navigator.of(context).pop();
                    },
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  widget.continueButtonText,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
