import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A simple phone input dialog for account setup.
///
/// Features:
/// - Phone number input
/// - Validation for 10-digit phone numbers
/// - Continue button enabled only when valid
/// - Dark/light theme support
class AccountSetupDialg004 extends StatefulWidget {
  /// Brand name to display in the header
  final String brandName;

  /// Dialog title
  final String title;

  /// Text for the continue button
  final String continueButtonText;

  /// Primary color (buttons, highlights)
  final Color primaryColor;

  /// Enable dark theme
  final bool isDarkMode;

  /// Callback when continue button is tapped
  final VoidCallback onContinue;

  const AccountSetupDialg004({
    super.key,
    this.brandName = 'Dialog Kit',
    this.title = 'Create new account',
    this.continueButtonText = 'Continue',
    this.primaryColor = const Color(0xFF1A73E8),
    this.isDarkMode = false,
    required this.onContinue,
  });

  @override
  State<AccountSetupDialg004> createState() =>
      _AccountSetupDialg004State();
}

class _AccountSetupDialg004State extends State<AccountSetupDialg004> {
  /// Controller for the phone input field
  final TextEditingController _phoneController = TextEditingController();

  /// Flag to check if phone number is valid
  bool _isPhoneValid = false;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_validatePhone);
  }

  @override
  void dispose() {
    _phoneController.removeListener(_validatePhone);
    _phoneController.dispose();
    super.dispose();
  }

  /// Validates phone number input length
  void _validatePhone() {
    setState(() {
      _isPhoneValid = _phoneController.text.length == 10;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkMode ? const Color(0xFF2C2C2C) : Colors.white;
    final textColor = widget.isDarkMode ? Colors.white : Colors.black87;
    final hintColor = widget.isDarkMode ? Colors.white70 : Colors.black54;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          color: bgColor,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header with icon and brand name
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: widget.primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.phone_iphone_rounded,
                      color: widget.primaryColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.brandName,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Title text
              Text(
                widget.title,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),

              // Login prompt
              Row(
                children: [
                  Text(
                    "Have an account?",
                    style: TextStyle(fontSize: 14, color: hintColor),
                  ),
                  const SizedBox(width: 4),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: widget.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Phone input field
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: widget.isDarkMode
                        ? Colors.grey.shade700
                        : Colors.grey.shade300,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Text(
                      '🇮🇳 +91',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Enter phone number',
                          hintStyle: TextStyle(color: hintColor),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Continue button
              ElevatedButton(
                onPressed: _isPhoneValid ? widget.onContinue : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isPhoneValid
                      ? widget.primaryColor
                      : Colors.grey.shade400,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  widget.continueButtonText,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
