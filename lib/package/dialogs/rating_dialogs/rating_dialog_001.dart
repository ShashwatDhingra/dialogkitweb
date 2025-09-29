import 'package:flutter/material.dart';

/// A modern and visually appealing rating dialog with a star-based rating system.
///
/// This dialog is designed to encourage users to rate the app. It features a
/// split-color background, a floating icon, and dynamic styling based on
/// a selected theme. It is a stateful widget to manage the rating selection.
class RatingDialog001 extends StatefulWidget {
  /// The main title of the dialog.
  final String title;

  /// The descriptive text that explains the purpose of the dialog.
  final String description;

  /// The text for the "Maybe Later" button.
  final String laterText;

  /// The text for the "Rate Now" button.
  final String rateNowText;

  /// The maximum number of stars the user can select.
  final int maxRating;

  /// The background color for the header section of the dialog.
  final Color? headerColor;

  /// The color of the stars.
  final Color? starColor;

  /// The color of the "Rate Now" button.
  final Color? buttonColor;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// The initial rating to show when the dialog first appears.
  final int initialRating;

  /// A callback triggered when the "Rate Now" button is pressed,
  /// providing the selected rating as an argument.
  final void Function(int rating) onRateNow;

  /// A callback triggered when the "Maybe Later" button is pressed.
  final VoidCallback? onLater;

  const RatingDialog001({
    super.key,
    this.title = "Rate Our App",
    this.description =
        "If you enjoy using our app, would you mind rating us on the App Store?",
    this.laterText = "Maybe Later",
    this.rateNowText = "Rate Now",
    this.maxRating = 5,
    this.headerColor,
    this.starColor,
    this.buttonColor,
    this.isDark = false,
    this.initialRating = 3,
    this.onRateNow = _defaultOnRateNow,
    this.onLater,
  }) : assert(
         initialRating >= 0 && initialRating <= maxRating,
         "initialRating must be between 0 and maxRating",
       );

  static void _defaultOnRateNow(int rating) {}

  @override
  State<RatingDialog001> createState() => _RatingDialog001State();
}

class _RatingDialog001State extends State<RatingDialog001> {
  int selectedRating = 0;

  @override
  void initState() {
    selectedRating = widget.initialRating;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 Resolve colors based on theme and provided properties
    final Color headerColor =
        widget.headerColor ??
        (widget.isDark ? Colors.yellow.shade700 : Colors.amber);
    final Color starColor =
        widget.starColor ??
        (widget.isDark ? Colors.yellow.shade700 : Colors.amber);
    final Color buttonColor =
        widget.buttonColor ??
        (widget.isDark ? Colors.blue.shade800 : Colors.blue);
    final Color bgColor = widget.isDark
        ? const Color(0xFF2C2C2C)
        : Colors.white;
    final Color titleColor = widget.isDark ? Colors.white : Colors.black87;
    final Color subtitleColor = widget.isDark ? Colors.white70 : Colors.black54;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // 🔹 Background split into two sections
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(height: 110, color: headerColor),
                Container(
                  color: bgColor,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 50), // Spacing for floating icon
                      // 🔹 Title
                      Text(
                        widget.title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: titleColor,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // 🔹 Description
                      Text(
                        widget.description,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: subtitleColor,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 🔹 Star Rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(widget.maxRating, (index) {
                          return IconButton(
                            onPressed: () {
                              setState(() {
                                selectedRating = index + 1;
                              });
                            },
                            icon: Icon(
                              index < selectedRating
                                  ? Icons.star
                                  : Icons.star_border_rounded,
                              size: 32,
                              color: starColor,
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 20),

                      // 🔹 Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: widget.onLater,
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: subtitleColor.withOpacity(0.4),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                              child: Text(
                                widget.laterText,
                                style: TextStyle(
                                  color: subtitleColor,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                widget.onRateNow(selectedRating);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: buttonColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                              child: Text(
                                widget.rateNowText,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),

            // 🔹 Floating Circle Icon overlapping the two sections
            Positioned(
              top: 65,
              child: CircleAvatar(
                radius: 45,
                backgroundColor: widget.isDark
                    ? Colors.grey[900]
                    : Colors.white,
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: headerColor,
                  child: const Icon(
                    Icons.sentiment_satisfied_alt,
                    size: 60,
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
