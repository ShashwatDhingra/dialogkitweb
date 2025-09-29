import 'package:flutter/material.dart';

/// A customizable newsletter subscription dialog.
///
/// Supports dark/light mode, optional close button, and full-width subscribe button.
class AlertDialog002 extends StatefulWidget {
  /// Callback triggered when the subscribe button is pressed.
  /// Provides the entered text as a parameter.
  final void Function(String value) onSubscribe;

  /// Optional callback when the close icon is tapped.
  /// Defaults to closing the dialog if null.
  final VoidCallback? onClose;

  /// Title text of the dialog.
  final String title;

  /// Subtitle / description text of the dialog.
  final String subtitle;

  /// Hint text for the input field.
  final String inputHint;

  /// Text for the subscribe button.
  final String subscribeText;

  /// Whether to use dark theme for the dialog.
  final bool isDark;

  /// Background color for the subscribe button.
  final Color subscribeColor;

  /// Border color for the subscribe button.
  final Color subscribeBorderColor;

  const AlertDialog002({
    super.key,
    required this.onSubscribe,
    this.onClose,
    this.title = "Subscribe to our Newsletter",
    this.subtitle = "Join thousands getting emails in their inbox.",
    this.inputHint = "Your Name",
    this.subscribeText = "Yeah, thanks!",
    this.isDark = false,
    this.subscribeColor = Colors.green,
    this.subscribeBorderColor = Colors.green,
  });

  @override
  State<AlertDialog002> createState() => _AlertDialog002State();
}

class _AlertDialog002State extends State<AlertDialog002> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final titleColor = widget.isDark ? Colors.white : Colors.black87;
    final subtitleColor = widget.isDark ? Colors.white70 : Colors.black54;
    final backgroundColor = widget.isDark ? const Color(0xFF2C2C2C) : Colors.white;

    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔹 Close button
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: widget.onClose ?? () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Icon(Icons.close, size: 16),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // 🔹 Title
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: titleColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),

            // 🔹 Subtitle
            Text(
              widget.subtitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: subtitleColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // 🔹 Input field
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: widget.inputHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 Subscribe Button
            GestureDetector(
              onTap: () => widget.onSubscribe(_controller.text),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: widget.subscribeColor,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: widget.subscribeBorderColor, width: 1),
                ),
                child: Center(
                  child: Text(
                    widget.subscribeText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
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
