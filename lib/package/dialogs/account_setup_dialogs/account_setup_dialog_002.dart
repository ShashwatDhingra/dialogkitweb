import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A reusable email OTP verification dialog.
///
/// Features:
/// - Configurable OTP length (default 4)
/// - Auto-focus between fields
/// - Verify button enabled only when OTP is complete
/// - Resend code option
/// - Dark/light theme
class AccountSetupDialog002 extends StatefulWidget {
  /// Email to display
  final String email;

  /// Callback when OTP is successfully verified
  final Function(String) onVerify;

  /// Callback when resend is tapped
  final VoidCallback onResend;

  /// Enable dark theme
  final bool isDark;

  /// OTP length
  final int otpLength;

  /// Dialog title
  final String title;

  /// Subtitle text
  final String subtitle;

  /// Primary color (buttons, highlights)
  final Color primaryColor;

  /// Background color
  final Color backgroundColor;

  /// Text colors
  final Color titleColor;
  final Color subtitleColor;
  final Color buttonTextColor;

  /// Icon
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;

  const AccountSetupDialog002({
    super.key,
    this.email = "example@email.com",
    this.onVerify = _defaultOnVerify,
    this.onResend = _defaultOnResend,
    this.isDark = false,
    this.otpLength = 4,
    this.title = "Verify your code",
    this.subtitle = "We have sent a code to your email",
    this.primaryColor = const Color(0xFF1A73E8),
    this.backgroundColor = Colors.white,
    this.titleColor = const Color(0xFF333333),
    this.subtitleColor = const Color(0xFF666666),
    this.buttonTextColor = Colors.white,
    this.icon = Icons.verified_user_rounded,
    this.iconColor = const Color(0xFF1976D2),
    this.iconBackgroundColor = const Color(0xFFE8F0FE),
  });

  static void _defaultOnVerify(String otp) {}
  static void _defaultOnResend() {}

  @override
  State<AccountSetupDialog002> createState() => _AccountSetupDialog002State();
}

class _AccountSetupDialog002State extends State<AccountSetupDialog002> {
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(widget.otpLength, (_) => TextEditingController());
    focusNodes = List.generate(widget.otpLength, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (var controller in controllers) controller.dispose();
    for (var node in focusNodes) node.dispose();
    super.dispose();
  }

  void _onOtpChanged(String value, int index) {
    if (value.length == 1 && index < widget.otpLength - 1) {
      FocusScope.of(context).requestFocus(focusNodes[index + 1]);
    } else if (value.isEmpty && index > 0) {
      FocusScope.of(context).requestFocus(focusNodes[index - 1]);
    }
    setState(() {});
  }

  bool get _isOtpComplete => controllers.map((e) => e.text).join().length == widget.otpLength;

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDark ? const Color(0xFF2C2C2C) : widget.backgroundColor;
    final titleColor = widget.isDark ? Colors.white : widget.titleColor;
    final subtitleColor = widget.isDark ? Colors.white70 : widget.subtitleColor;

    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 5,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔹 Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: widget.iconBackgroundColor,
                shape: BoxShape.circle,
              ),
              child: Icon(widget.icon, size: 40, color: widget.iconColor),
            ),
            const SizedBox(height: 24),

            // 🔹 Title
            Text(
              widget.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: titleColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),

            // 🔹 Subtitle
            Text(widget.subtitle, style: TextStyle(fontSize: 14, color: subtitleColor), textAlign: TextAlign.center),
            const SizedBox(height: 4),
            Text(widget.email, style: TextStyle(fontSize: 14, color: titleColor, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 24),

            // 🔹 OTP Input Fields
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(widget.otpLength, (index) {
                return SizedBox(
                  width: 50,
                  child: TextField(
                    enableInteractiveSelection: false,
                    controller: controllers[index],
                    focusNode: focusNodes[index],
                    onChanged: (v) => _onOtpChanged(v, index),
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(1)],
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: widget.isDark ? Colors.white38 : Colors.grey)),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: widget.primaryColor, width: 2)),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 32),

            // 🔹 Verify Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isOtpComplete ? () => widget.onVerify(controllers.map((e) => e.text).join()) : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text("Verify", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: widget.buttonTextColor)),
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 Resend
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Didn't receive code? ", style: TextStyle(fontSize: 14, color: subtitleColor)),
                GestureDetector(
                  onTap: widget.onResend,
                  child: Text("Resend", style: TextStyle(fontSize: 14, color: widget.primaryColor, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
