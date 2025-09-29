import 'package:flutter/material.dart';

/// A simple yet elegant rating dialog with a star-based rating system.
///
/// This dialog provides a straightforward way for users to rate an app. It features
/// a clean design with a customizable header image or icon, dynamic colors based on
/// the theme, and a clear call-to-action button.
class RatingDialog003 extends StatefulWidget {
  /// The main title of the dialog.
  final String title;

  /// The descriptive text that provides context for the rating request.
  final String description;

  /// The text for the submit button.
  final String submitText;

  /// Optional header image path. If null, default icon is used.
  final String imageAsset;

  /// Header Image Size
  final double imageSize;

  /// The initial rating to show when the dialog first appears.
  final int initialRating;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// The color of the stars.
  final Color? starColor;

  /// The background color of the submit button.
  final Color? buttonColor;

  /// A callback triggered when the "Submit" button is pressed,
  /// providing the selected rating as an argument.
  final void Function(int rating) onSubmit;

  const RatingDialog003({
    super.key,
    this.title = "The Rating Dialog",
    this.description =
        "Tap a star to set your rating. Add more description here if you want.",
    this.submitText = "SUBMIT",
    this.imageAsset = 'lib/dk_assets/images/dialog_kit_logo2.png',
    this.imageSize = 60,
    this.initialRating = 3,
    this.isDark = false,
    this.starColor,
    this.buttonColor,
    required this.onSubmit,
  }) : assert(
         initialRating >= 0 && initialRating <= 5,
         "initialRating must be between 0 and 5",
       );

  @override
  State<RatingDialog003> createState() => _RatingDialog003State();
}

class _RatingDialog003State extends State<RatingDialog003> {
  int selectedRating = 0;

  @override
  void initState() {
    selectedRating = widget.initialRating;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 Resolve colors based on theme and provided properties
    final Color bgColor = widget.isDark
        ? const Color(0xFF2C2C2C)
        : Colors.white;
    final Color titleColor = widget.isDark ? Colors.white : Colors.black87;
    final Color subtitleColor = widget.isDark ? Colors.white70 : Colors.black54;
    final Color starColor =
        widget.starColor ?? (widget.isDark ? Colors.amberAccent : Colors.blue);
    final Color buttonColor =
        widget.buttonColor ?? (widget.isDark ? Colors.blue : Colors.blue);
    final Color buttonTextColor = widget.isDark ? Colors.black : Colors.white;
    final bool isPackageAsset = widget.imageAsset.contains('dk_assets/images/');

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔹 Image (default app icon if not provided)
            Image.asset(
              widget.imageAsset,
              width: widget.imageSize,
              height: widget.imageSize,
              package: isPackageAsset ? 'dialog_kit' : null,
            ),
            const SizedBox(height: 16),

            // 🔹 Title
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 18,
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
            const SizedBox(height: 20),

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
            const SizedBox(height: 20),

            // 🔹 Submit button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  if (selectedRating > 0) {
                    widget.onSubmit(selectedRating);
                  }
                },
                child: Text(
                  widget.submitText,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: buttonTextColor,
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
