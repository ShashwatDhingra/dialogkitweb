import 'package:flutter/material.dart';

/// A modern rating dialog with a gradient background and a comment box.
///
/// This dialog is designed for collecting feedback with both a numerical rating
/// and a text-based comment. It features a customizable gradient background
/// and buttons for both submission and cancellation.
class RatingDialog004 extends StatefulWidget {
  /// The main title of the dialog.
  final String title;

  /// The descriptive text that provides context for the feedback request.
  final String description;

  /// The text for the "Cancel" button.
  final String cancelText;

  /// The text for the "Submit" button.
  final String submitText;

  /// The list of colors to use for the gradient background.
  final List<Color> gradientColors;

  /// The border radius of the dialog container.
  final double borderRadius;

  /// The initial rating to show when the dialog first appears.
  final int initialRating;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// The color of the stars.
  final Color? starColor;

  /// A callback triggered when the "Submit" button is pressed,
  /// providing the selected rating and comment as arguments.
  final void Function(int rating, String comment)? onSubmit;

  /// A callback triggered when the "Cancel" button is pressed.
  final VoidCallback? onCancel;

  const RatingDialog004({
    super.key,
    this.title = "App rating",
    this.description = "Please write your feedback.",
    this.cancelText = "CANCEL",
    this.submitText = "SEND REVIEW",
    this.gradientColors = const [
      Color.fromARGB(255, 54, 164, 255),
      Color.fromARGB(255, 0, 0, 0),
    ],
    this.initialRating = 3,
    this.borderRadius = 16,
    this.isDark = false,
    this.starColor,
    this.onSubmit,
    this.onCancel,
  }) : assert(
         initialRating >= 0 && initialRating <= 5,
         "initialRating must be between 0 and 5",
       );

  @override
  State<RatingDialog004> createState() => _RatingDialog004State();
}

class _RatingDialog004State extends State<RatingDialog004> {
  int selectedRating = 0;
  final TextEditingController commentController = TextEditingController();

  @override
  void initState() {
    selectedRating = widget.initialRating;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 Resolve colors based on theme and provided properties
    final List<Color> resolvedGradientColors = widget.isDark
        ? const [Color(0xFF1E1E1E), Color(0xFF2C2C2C)]
        : widget.gradientColors;
    final Color titleColor = widget.isDark ? Colors.white : Colors.white;
    final Color subtitleColor = widget.isDark ? Colors.white70 : Colors.white70;
    final Color starColor = widget.starColor ?? Colors.amber;
    final Color cancelTextColor = widget.isDark
        ? Colors.white70
        : Colors.white70;
    final Color submitTextColor = widget.isDark ? Colors.white : Colors.white;
    final Color textFieldBgColor = widget.isDark
        ? Colors.white.withAlpha(27)
        : Colors.white.withAlpha(27);
    final Color textFieldBorderColor = widget.isDark
        ? Colors.grey.shade800
        : Colors.grey.shade400;
    final Color hintColor = widget.isDark ? Colors.white54 : Colors.white54;
    final Color inputTextColor = widget.isDark ? Colors.white : Colors.white;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: resolvedGradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔹 Title
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),

            // 🔹 Description
            Text(
              widget.description,
              style: TextStyle(fontSize: 14, color: subtitleColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // 🔹 Stars row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  icon: Icon(
                    index < selectedRating ? Icons.star : Icons.star_border,
                    color: starColor,
                    size: 32,
                  ),
                  onPressed: () {
                    setState(() {
                      selectedRating = index + 1;
                    });
                  },
                );
              }),
            ),
            const SizedBox(height: 12),

            // 🔹 Feedback text field
            TextField(
              controller: commentController,
              maxLines: 3,
              style: TextStyle(color: inputTextColor),
              decoration: InputDecoration(
                hintText: "Write your feedback...",
                hintStyle: TextStyle(color: hintColor),
                filled: true,
                fillColor: textFieldBgColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: textFieldBorderColor,
                    width: 0.3,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: starColor, width: 0.8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: textFieldBorderColor,
                    width: 0.3,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Cancel button
                TextButton(
                  onPressed: widget.onCancel,
                  child: Text(
                    widget.cancelText,
                    style: TextStyle(color: cancelTextColor),
                  ),
                ),

                // Submit button
                TextButton(
                  onPressed: () {
                    if (widget.onSubmit != null) {
                      widget.onSubmit!(
                        selectedRating,
                        commentController.text.trim(),
                      );
                    }
                  },
                  child: Text(
                    widget.submitText,
                    style: TextStyle(
                      color: submitTextColor,
                      fontWeight: FontWeight.bold,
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
