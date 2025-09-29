import 'package:flutter/material.dart';

/// A modern sliding rating dialog with a star-based rating system and a dynamic slider.
///
/// This dialog provides a smooth, intuitive way for users to select a rating
/// by tapping or sliding their finger along a star-filled bar.
class RatingDialog006 extends StatefulWidget {
  /// The title of the dialog.
  final String title;

  /// The subtitle or descriptive text.
  final String subtitle;

  /// The text for the submit button.
  final String buttonText;

  /// The initial rating to pre-select.
  final int initialRating;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  /// A callback triggered when the "Submit" button is pressed.
  final void Function(int rating)? onSubmit;

  const RatingDialog006({
    super.key,
    this.title = "Rating",
    this.subtitle = "How was your experience with us?",
    this.buttonText = "SUBMIT",
    this.initialRating = 4,
    this.isDark = false,
    this.onSubmit,
  }) : assert(
         initialRating >= 0 && initialRating <= 5,
         "initialRating must be between 0 and 5",
       );

  @override
  State<RatingDialog006> createState() => _RatingDialog006State();
}

class _RatingDialog006State extends State<RatingDialog006> {
  int _selectedRating = 0;
  String _message = "Excellent";
  double _sliderWidth = 0.0;
  final GlobalKey _sliderKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _selectedRating = widget.initialRating;
    _updateMessage(_selectedRating);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateSliderWidth(_selectedRating);
    });
  }

  void _updateMessage(int rating) {
    setState(() {
      switch (rating) {
        case 1:
          _message = "Worst";
          break;
        case 2:
          _message = "Not Good";
          break;
        case 3:
          _message = "Good";
          break;
        case 4:
          _message = "Excellent";
          break;
        case 5:
          _message = "Out Standing";
          break;
        default:
          _message = "Excellent";
      }
    });
  }

  void _onStarTap(int rating) {
    setState(() {
      _selectedRating = rating;
      _updateMessage(rating);
      _updateSliderWidth(rating);
    });
  }

  void _updateSliderWidth(int rating) {
    if (_sliderKey.currentContext == null) return;
    final RenderBox renderBox =
        _sliderKey.currentContext!.findRenderObject() as RenderBox;
    final double totalWidth = renderBox.size.width;
    setState(() {
      _sliderWidth = (totalWidth / 5) * rating;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 Resolve colors based on theme
    final Color bgColor = widget.isDark
        ? const Color(0xFF1E1E1E)
        : Colors.white;
    final Color titleColor = widget.isDark ? Colors.white : Colors.black87;
    final Color subtitleColor = widget.isDark ? Colors.white70 : Colors.black54;
    final Color buttonColor = Colors.deepPurpleAccent;
    final Color buttonTextColor = widget.isDark ? Colors.white : Colors.white;
    final Color sliderBgColor = widget.isDark
        ? const Color(0xFF2C2C2C)
        : Colors.grey.shade200;

    return Dialog(
      backgroundColor: bgColor,
      surfaceTintColor: bgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Container(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔹 Close Button
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(Icons.close, color: subtitleColor),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(height: 8),

            // 🔹 Header Widget
            SizedBox(
              height: 100,
              child: Image.asset(
                "lib/dk_assets/images/i$_selectedRating.png",
                height: 110.0,
                package: 'dialog_kit',
              ),
            ),
            const SizedBox(height: 12.0),

            // 🔹 Title
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28.0,
                color: titleColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12.0),

            // 🔹 Subtitle
            Text(
              widget.subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.0,
                color: subtitleColor,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 20.0),

            // 🔹 Dynamic Rating Message
            Text(
              _message,
              style: TextStyle(
                fontSize: 20.0,
                color: titleColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 30.0),

            // 🔹 Slider Rating Bar
            GestureDetector(
              onPanUpdate: (details) {
                final RenderBox renderBox =
                    _sliderKey.currentContext!.findRenderObject() as RenderBox;
                final localPosition = renderBox.globalToLocal(
                  details.globalPosition,
                );
                final double barWidth = renderBox.size.width;
                final double position = localPosition.dx.clamp(0.0, barWidth);
                final int newRating = ((position / barWidth) * 5).ceil().clamp(
                  1,
                  5,
                );
                _onStarTap(newRating);
              },
              onTapUp: (details) {
                final RenderBox renderBox =
                    _sliderKey.currentContext!.findRenderObject() as RenderBox;
                final localPosition = renderBox.globalToLocal(
                  details.globalPosition,
                );
                final double barWidth = renderBox.size.width;
                final double position = localPosition.dx.clamp(0.0, barWidth);
                final int newRating = ((position / barWidth) * 5).ceil().clamp(
                  1,
                  5,
                );
                _onStarTap(newRating);
              },
              child: Container(
                key: _sliderKey,
                width: MediaQuery.of(context).size.width * 0.8,
                height: 64.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.0),
                  color: sliderBgColor,
                ),
                child: Stack(
                  children: [
                    // 🔹 Filled slider portion
                    AnimatedContainer(
                      width: _sliderWidth,
                      height: 64.0,
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.0),
                        // color: sliderFillColor,
                      ),
                    ),
                    // 🔹 Star icons
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: List.generate(5, (index) {
                            return Container(
                              width: index + 1 == _selectedRating ? 60 : 38.0,
                              height: index + 1 == _selectedRating ? 60 : 38.0,
                              decoration: index + 1 == _selectedRating
                                  ? BoxDecoration(
                                      borderRadius: BorderRadius.circular(60.0),
                                      color: Colors.white,
                                      border: Border.all(
                                        color: Color(0xFFFCBE29),
                                      ),
                                    )
                                  : null,
                              alignment: Alignment.center,
                              child: Image.asset(
                                _selectedRating > index
                                    ? "lib/dk_assets/images/star_selected.png"
                                    : "lib/dk_assets/images/star_unselected.png",
                                height: 38.0,
                                width: 38.0,
                                package: 'dialog_kit',
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30.0),

            // 🔹 Submit button
            ElevatedButton(
              onPressed: () {
                if (widget.onSubmit != null) {
                  widget.onSubmit!(_selectedRating);
                }
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: buttonTextColor,
                minimumSize: Size(
                  MediaQuery.of(context).size.width * 0.8,
                  48.0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              child: Text(
                widget.buttonText,
                style: const TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10.0),
          ],
        ),
      ),
    );
  }
}
