import 'package:flutter/material.dart';

/// A customizable alert dialog with confirm and cancel actions.
///
/// Supports light/dark mode, optional close button, and configurable button styles.
class AlertDialog001 extends StatefulWidget {
  /// Callback triggered when the "Confirm" button is pressed.
  final VoidCallback onConfirm;

  /// Callback triggered when the "Cancel" button is pressed.
  final VoidCallback onCancel;

  /// Optional callback when the close icon is tapped.
  /// Defaults to closing the dialog if null.
  final VoidCallback? onClose;

  /// Title text of the dialog.
  final String title;

  /// Subtitle / description text of the dialog.
  final String subtitle;

  /// Text for the confirm button.
  final String confirmText;

  /// Text for the cancel button.
  final String cancelText;

  /// Whether to use dark theme for the dialog.
  final bool isDark;

  /// Color of the confirm button.
  final Color confirmColor;

  /// Color of the cancel button border.
  final Color cancelBorderColor;

  const AlertDialog001({
    super.key,
    this.onConfirm = _defaultOnPressed,
    this.onCancel = _defaultOnPressed,
    this.onClose,
    this.title = "Sure you want to accept?",
    this.subtitle = "Are you sure you want to accept this?",
    this.confirmText = "Yes, Confirm",
    this.cancelText = "No, Cancel",
    this.isDark = false,
    this.confirmColor = Colors.green,
    this.cancelBorderColor = Colors.black54,
  });

  static void _defaultOnPressed() {}

  @override
  State<AlertDialog001> createState() => _AlertDialog001State();
}

class _AlertDialog001State extends State<AlertDialog001> {
  @override
  Widget build(BuildContext context) {
    final titleColor = widget.isDark ? Colors.white : Colors.black87;
    final subtitleColor = widget.isDark ? Colors.white70 : Colors.black54;
    final backgroundColor = widget.isDark ? const Color(0xFF2C2C2C) : Colors.white;

    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(16),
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

            // 🔹 Buttons
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: widget.onCancel,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: widget.cancelBorderColor, width: 1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          widget.cancelText,
                          style: TextStyle(
                            color: widget.cancelBorderColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: widget.onConfirm,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: widget.confirmColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          widget.confirmText,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
