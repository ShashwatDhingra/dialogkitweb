import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A customizable OTP/account verification dialog.
///
/// Supports light/dark mode, optional "Learn More" link, OTP input fields,
/// resend timer, error animation, and "Remember this device" checkbox.
class AccountSetupDialog001 extends StatefulWidget {
  /// Dialog title displayed above OTP fields.
  final String title;

  /// Dialog subtitle/description.
  final String subtitle;

  /// Highlighted text part in the subtitle (bold).
  final String highlightedText;

  /// Changeable action text part in the subtitle (blue color).
  final String changeText;

  /// Icon displayed at the top of the dialog.
  final IconData icon;

  /// Length of the OTP code.
  final int otpLength;

  /// Duration for which the OTP is valid.
  final Duration otpDuration;

  /// Callback triggered when the OTP is submitted.
  final Function(String) onVerify;

  /// Callback triggered when "Resend" is tapped.
  final VoidCallback onResend;

  /// Optional callback for "Learn More" link.
  final VoidCallback? onLearnMore;

  /// Whether to use dark theme for the dialog.
  final bool isDark;

  const AccountSetupDialog001({
    super.key,
    this.title = "Verify your account",
    this.subtitle = "Enter the OTP sent to your mobile",
    this.highlightedText = "",
    this.changeText = "",
    this.icon = Icons.lock_outline,
    this.otpLength = 6,
    required this.otpDuration,
    required this.onVerify,
    required this.onResend,
    this.onLearnMore,
    this.isDark = false,
  });

  @override
  State<AccountSetupDialog001> createState() => _AccountSetupDialog001State();
}

class _AccountSetupDialog001State extends State<AccountSetupDialog001>
    with SingleTickerProviderStateMixin {
  /// Controllers for each OTP input field
  late List<TextEditingController> controllers;

  /// Focus nodes for each OTP input field
  late List<FocusNode> focusNodes;

  /// Remaining time for OTP expiration
  late Duration remainingTime;

  /// Timer for OTP expiration countdown
  Timer? _timer;

  /// Remember device checkbox state
  bool rememberDevice = false;

  /// Whether to show the OTP error message
  bool showError = false;

  /// Controller for slide animation of error message
  late AnimationController _slideController;

  /// Slide animation for error message
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize controllers and focus nodes
    controllers = List.generate(widget.otpLength, (_) => TextEditingController());
    focusNodes = List.generate(widget.otpLength, (_) => FocusNode());

    // Initialize timer
    remainingTime = widget.otpDuration;
    _startTimer();

    // Initialize slide animation for error
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));
  }

  /// Starts the countdown timer for OTP expiration
  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime.inSeconds > 0) {
        setState(() {
          remainingTime = Duration(seconds: remainingTime.inSeconds - 1);
        });
      } else {
        timer.cancel();
      }
    });
  }

  /// Returns formatted timer text as MM:SS
  String get _formattedTime {
    final minutes = remainingTime.inMinutes.remainder(60).toString();
    final seconds = remainingTime.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  /// Shows error message if OTP is invalid
  void _showError() {
    setState(() => showError = true);
    _slideController.forward(from: 0);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) _slideController.reverse().then((_) => setState(() => showError = false));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _slideController.dispose();
    for (var c in controllers) c.dispose();
    super.dispose();
  }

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
            // 🔹 Icon
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.blue.shade100,
              child: Icon(widget.icon, size: 40, color: Colors.blue),
            ),
            const SizedBox(height: 16),

            // 🔹 Title
            Text(
              widget.title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: titleColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),

            // 🔹 Subtitle with highlighted and change text
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(color: subtitleColor, fontSize: 14),
                children: [
                  TextSpan(text: widget.subtitle),
                  TextSpan(text: " ${widget.highlightedText}", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                  TextSpan(text: " ${widget.changeText}", style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 OTP input fields
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(widget.otpLength, (index) {
                return SizedBox(
                  width: 45,
                  child: TextField(
                    controller: controllers[index],
                    focusNode: focusNodes[index],
                    maxLength: 1,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    enableInteractiveSelection: false,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(1),
                    ],
                    onTap: () {
                      for (int j = 0; j < index; j++) {
                        if (controllers[j].text.isEmpty) {
                          FocusScope.of(context).requestFocus(focusNodes[j]);
                          return;
                        }
                      }
                    },
                    onChanged: (value) {
                      if (value.isNotEmpty && index < widget.otpLength - 1) {
                        FocusScope.of(context).requestFocus(focusNodes[index + 1]);
                      } else if (value.isEmpty && index > 0) {
                        FocusScope.of(context).requestFocus(focusNodes[index - 1]);
                      }
                    },
                    decoration: InputDecoration(
                      counterText: "",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),

            // 🔹 Timer and resend
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("• The OTP will expire in $_formattedTime", style: TextStyle(color: titleColor, fontSize: 13)),
                  const SizedBox(height: 6),
                  Wrap(
                    children: [
                      Text("• Didn't receive the code? ", style: TextStyle(color: subtitleColor, fontSize: 13)),
                      GestureDetector(
                        onTap: widget.onResend,
                        child: const Text("Resend", style: TextStyle(color: Colors.blue, fontSize: 13)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 Submit button with error message
            Stack(
              clipBehavior: Clip.none,
              children: [
                if (showError)
                  Positioned(
                    right: 0,
                    bottom: 48,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: Text("Please enter ${widget.otpLength}-digit OTP", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.red)),
                      ),
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final otp = controllers.map((c) => c.text).join();
                      if (otp.length != widget.otpLength) {
                        _showError();
                      } else {
                        widget.onVerify(otp);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text("Verify", style: TextStyle(fontSize: 15, color: Colors.white)),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // 🔹 Remember device & Learn More
            Row(
              children: [
                Checkbox(
                  value: rememberDevice,
                  onChanged: (val) => setState(() => rememberDevice = val ?? false),
                ),
                const Text("Remember this device."),
                const SizedBox(width: 6),
                if (widget.onLearnMore != null)
                  GestureDetector(
                    onTap: widget.onLearnMore,
                    child: const Text("Learn More", style: TextStyle(color: Colors.blue, fontSize: 13)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
