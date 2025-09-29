import 'package:flutter/material.dart';

/// A modern rating dialog for collecting feedback via mood icons and a comment box.
///
/// This dialog presents a series of mood icons for a quick rating and includes
/// a text field for a more detailed comment. It supports a gradient-colored
/// submit button and adapts its colors for both light and dark themes.
class RatingDialog002 extends StatefulWidget {
  /// The main title of the dialog.
  final String title;

  /// The descriptive text that provides context for the feedback request.
  final String description;

  /// The text for the submit button.
  final String submitText;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// The color for the text on the submit button.
  final Color buttonTextColor;

  /// The colors for the gradient on the submit button.
  final List<Color> colors;

  /// The callback to be triggered when the close icon is tapped.
  final VoidCallback? onClose;

  /// The callback triggered when the "Submit" button is pressed,
  /// providing the selected rating and comment text as arguments.
  final void Function(int rating, String comment) onSubmit;

  const RatingDialog002({
    super.key,
    this.title = "How are you feeling?",
    this.description =
        "Your input is valuable in helping us better understand your needs and tailor our service accordingly.",
    this.submitText = "Submit Now",
    this.isDark = false,
    this.buttonTextColor = Colors.white,
    this.colors = const [Colors.blue, Colors.green],
    this.onClose,
    required this.onSubmit,
  });

  @override
  State<RatingDialog002> createState() => _RatingDialog002State();
}

class _RatingDialog002State extends State<RatingDialog002> {
  int selectedMood = 2; // Default (Medium)
  final TextEditingController commentController = TextEditingController();

  final List<IconData> moodIcons = [
    Icons.sentiment_very_dissatisfied,
    Icons.sentiment_dissatisfied,
    Icons.sentiment_neutral,
    Icons.sentiment_satisfied,
    Icons.sentiment_very_satisfied,
  ];

  final List<String> moodLabels = [
    "Very Bad",
    "Bad",
    "Medium",
    "Good",
    "Excellent",
  ];

  @override
  Widget build(BuildContext context) {
    // 🔹 Resolve colors based on theme and provided properties
    final Color primaryColor = widget.colors.first;
    final Color bgColor = widget.isDark
        ? const Color(0xFF1E1E1E)
        : Colors.white;
    final Color titleColor = widget.isDark ? Colors.white : Colors.black87;
    final Color subtitleColor = widget.isDark ? Colors.white70 : Colors.black54;
    final Color dividerColor = widget.isDark ? Colors.white12 : Colors.black12;
    final Color borderColor = widget.isDark
        ? Colors.white24
        : Colors.grey.shade400;
    final Color moodHighlightColor = primaryColor.withOpacity(0.2);

    return Dialog(
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔹 Feedback Row with Close Button
            Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: widget.isDark
                      ? Colors.white24
                      : Colors.black,
                  child: Icon(
                    Icons.message_outlined,
                    color: widget.isDark ? Colors.white : Colors.white,
                    size: 10,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  "Feedback",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.close, color: subtitleColor, size: 17),
                  onPressed: widget.onClose,
                ),
              ],
            ),

            Divider(height: 20, color: dividerColor),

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
              style: TextStyle(fontSize: 14, color: subtitleColor, height: 1.4),
            ),
            const SizedBox(height: 20),

            // 🔹 Mood Rating Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(moodIcons.length, (index) {
                final isSelected = selectedMood == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedMood = index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected
                          ? moodHighlightColor
                          : Colors.transparent,
                    ),
                    child: Icon(
                      moodIcons[index],
                      size: isSelected ? 50 : 40,
                      color: isSelected ? primaryColor : subtitleColor,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 10),

            // 🔹 Mood Label
            Text(
              moodLabels[selectedMood],
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 Comment Box
            TextField(
              controller: commentController,
              maxLines: 3,
              cursorColor: primaryColor,
              decoration: InputDecoration(
                hintText: "Add a Comment...",
                hintStyle: TextStyle(color: subtitleColor, fontSize: 12),
                filled: true,
                fillColor: widget.isDark
                    ? Colors.white.withOpacity(0.05)
                    : Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: borderColor, width: 0.3),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: borderColor, width: 0.3),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide(color: primaryColor, width: 0.5),
                ),
              ),
              style: TextStyle(color: titleColor),
            ),
            const SizedBox(height: 20),

            // 🔹 Submit button
            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: () {
                  widget.onSubmit(
                    selectedMood + 1,
                    commentController.text.trim(),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    gradient: LinearGradient(
                      colors: widget.colors,
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      widget.submitText,
                      style: TextStyle(
                        color: widget.buttonTextColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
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
