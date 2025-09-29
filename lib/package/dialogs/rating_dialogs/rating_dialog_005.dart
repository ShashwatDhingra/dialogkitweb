import 'package:flutter/material.dart';

/// A multi-step rating dialog that changes its content based on the user's rating.
///
/// This dialog provides a conditional user flow:
/// - Step 1: Asks the user for a rating (1-5 stars).
/// - Step 2 (Low Rating): If the user rates 1-3 stars, it shows feedback options.
/// - Step 3 (High Rating): If the user rates 4-5 stars, it prompts for a store review.
class RatingDialog005 extends StatefulWidget {
  /// The title for the initial rating step.
  final String title;

  /// A widget to display at the top of the dialog, such as a logo or icon.
  final Widget? headerWidget;

  /// The title for the low-rating feedback step.
  final String lowRatingTitle;

  /// The description for the low-rating feedback step.
  final String lowRatingDescription;

  /// The title for the high-rating feedback step.
  final String highRatingTitle;

  /// The description for the high-rating feedback step.
  final String highRatingDescription;

  /// The predefined reasons for a low rating.
  final List<String> lowRatingReasons;

  /// The text for the cancel/close button.
  final String cancelText;

  /// The text for the submit button on the low-rating flow.
  final String submitText;

  /// The text for the "Rate Us" button on the high-rating flow.
  final String rateNowText;

  /// The initial rating to pre-select.
  final int initialRating;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// A callback triggered when the "Submit" button is pressed on the low-rating flow.
  /// It provides the rating, selected reason, and comment.
  final void Function(int rating, String? reason, String comment)?
      onLowRatingSubmit;

  /// A callback triggered when the "Rate Us" button is pressed on the high-rating flow.
  /// It provides the rating.
  final void Function(int rating)? onHighRatingSubmit;

  /// A callback triggered when the dialog is canceled or the user exits.
  final VoidCallback? onCancel;

  const RatingDialog005({
    super.key,
    this.title = "Rate your experience with us!",
    this.lowRatingTitle = "Where can we improve?",
    this.lowRatingDescription = "Please provide your feedback.",
    this.highRatingTitle = "Excellent!",
    this.highRatingDescription =
        "Thanks for loving us!\nSpread the word by rating us on the app store.",
    this.lowRatingReasons = const [
      "App UI",
      "Slow Speed",
      "Customer Care",
      "Bugs",
      "Other"
    ],
    this.cancelText = "CANCEL",
    this.submitText = "SUBMIT",
    this.rateNowText = "RATE US",
    this.headerWidget,
    this.initialRating = 0,
    this.isDark = false,
    this.onLowRatingSubmit,
    this.onHighRatingSubmit,
    this.onCancel,
  }) : assert(
          initialRating >= 0 && initialRating <= 5,
          "initialRating must be between 0 and 5",
        );

  @override
  State<RatingDialog005> createState() => _RatingDialog005State();
}

class _RatingDialog005State extends State<RatingDialog005> {
  int _rating = 0;
  String? _selectedReason;
  final TextEditingController _feedbackController = TextEditingController();

  @override
  void initState() {
    _rating = widget.initialRating;
    super.initState();
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  /// Manages the state and navigates to the next step based on the rating.
  void _onStarTap(int newRating) {
    setState(() {
      _rating = newRating;
      _selectedReason = null; // Reset reason on new rating
    });
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 Resolve colors based on theme
    final Color bgColor = widget.isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color titleColor = widget.isDark ? Colors.white : Colors.black87;
    final Color subtitleColor = widget.isDark ? Colors.white70 : Colors.black54;
    final Color starColor = Colors.amber;
    final Color buttonColor = widget.isDark ? Colors.blue : Colors.blue;
    final Color buttonTextColor = widget.isDark ? Colors.white : Colors.white;
    final Color chipBgColor = widget.isDark
        ? const Color(0xFF2C2C2C)
        : Colors.grey.shade200;
    final Color chipSelectedColor = widget.isDark
        ? Colors.blue.withOpacity(0.5)
        : Colors.blue.withOpacity(0.1);
    final Color chipTextColor = widget.isDark
        ? Colors.white
        : Colors.black;
    final Color chipSelectedTextColor = widget.isDark
        ? Colors.white
        : Colors.blue;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 🔹 Close Button
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(Icons.close, color: subtitleColor),
                onPressed: widget.onCancel,
              ),
            ),
            const SizedBox(height: 8),

            // 🔹 Conditional Content based on Rating
            if (_rating == 0) ...[
              // ➡️ Step 1: Initial Rating View
              if (widget.headerWidget != null) widget.headerWidget!,
              if (widget.headerWidget != null) const SizedBox(height: 12),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(
                      index < _rating ? Icons.star : Icons.star_border,
                      size: 32,
                      color: starColor,
                    ),
                    onPressed: () => _onStarTap(index + 1),
                  );
                }),
              ),
            ] else if (_rating > 0 && _rating <= 3) ...[
              // ➡️ Step 2: Low Rating Flow
              Text(
                widget.lowRatingTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return Icon(
                    index < _rating ? Icons.star : Icons.star_border,
                    color: starColor,
                  );
                }),
              ),
              const SizedBox(height: 12),
              Text(
                widget.lowRatingDescription,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: subtitleColor,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: widget.lowRatingReasons.map((reason) {
                  final isSelected = _selectedReason == reason;
                  return ChoiceChip(
                    label: Text(
                      reason,
                      style: TextStyle(
                        color: isSelected ? chipSelectedTextColor : chipTextColor,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: chipSelectedColor,
                    backgroundColor: chipBgColor,
                    onSelected: (selected) {
                      setState(() {
                        _selectedReason = selected ? reason : null;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _feedbackController,
                style: TextStyle(color: titleColor),
                decoration: InputDecoration(
                  hintText: "Any other suggestions?",
                  hintStyle: TextStyle(color: subtitleColor),
                  border: const OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: titleColor),
                  ),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: widget.onLowRatingSubmit == null
                    ? null
                    : () {
                        widget.onLowRatingSubmit!(
                          _rating,
                          _selectedReason,
                          _feedbackController.text.trim(),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  foregroundColor: buttonTextColor,
                ),
                child: Text(widget.submitText),
              ),
            ] else if (_rating >= 4) ...[
              // ➡️ Step 3: High Rating Flow
              Text(
                widget.highRatingTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return Icon(
                    index < _rating ? Icons.star : Icons.star_border,
                    color: starColor,
                  );
                }),
              ),
              const SizedBox(height: 12),
              Text(
                widget.highRatingDescription,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: subtitleColor,
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: widget.onHighRatingSubmit == null
                    ? null
                    : () {
                        widget.onHighRatingSubmit!(_rating);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  foregroundColor: buttonTextColor,
                ),
                child: Text(widget.rateNowText),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
