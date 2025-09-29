import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Enum to represent the different stages of the account setup process
enum AccountSetupStage { phoneInput, otpVerification, success }

/// A reusable phone OTP verification dialog.
///
/// Features:
/// - Multi-stage: Phone input -> OTP verification -> Success
/// - Auto-focus between OTP fields
/// - Verify button enabled only when OTP is complete
/// - Resend code option
/// - Dark/light theme support
class AccountSetupDialog003 extends StatefulWidget {
  /// Brand name to display
  final String brandName;

  /// Dialog title for phone input
  final String title;

  /// Continue button text for phone input
  final String continueButtonText;

  /// Verify button text for OTP stage
  final String verifyButtonText;

  /// Success message after verification
  final String successMessage;

  /// Button text on success screen
  final String dashboardButtonText;

  /// Primary color (buttons, highlights)
  final Color primaryColor;

  /// Secondary color (backgrounds, accents)
  final Color secondaryColor;

  /// Enable dark theme
  final bool isDark;

  const AccountSetupDialog003({
    super.key,
    this.brandName = "Dialog Kit",
    this.title = "Create new account",
    this.continueButtonText = "Continue",
    this.verifyButtonText = "Verify",
    this.successMessage = "Welcome to Dialog Kit",
    this.dashboardButtonText = "Go to dashboard",
    this.primaryColor = const Color(0xFF1A73E8),
    this.secondaryColor = const Color(0xFFE8F0FE),
    this.isDark = false,
  });

  @override
  State<AccountSetupDialog003> createState() => _AccountSetupDialog003State();
}

class _AccountSetupDialog003State extends State<AccountSetupDialog003> {
  /// Current stage of the dialog
  final ValueNotifier<AccountSetupStage> _currentStage = ValueNotifier(
    AccountSetupStage.phoneInput,
  );

  /// Controller for phone input
  final TextEditingController _phoneController = TextEditingController();

  /// Phone number validity
  bool _isPhoneValid = false;

  /// OTP setup
  final int _otpLength = 4;
  late List<TextEditingController> _otpControllers;
  late List<FocusNode> _otpFocusNodes;

  @override
  void initState() {
    super.initState();
    _otpControllers = List.generate(_otpLength, (_) => TextEditingController());
    _otpFocusNodes = List.generate(_otpLength, (_) => FocusNode());
    _phoneController.addListener(_validatePhone);
  }

  @override
  void dispose() {
    _currentStage.dispose();
    _phoneController.removeListener(_validatePhone);
    _phoneController.dispose();
    for (var controller in _otpControllers) controller.dispose();
    for (var node in _otpFocusNodes) node.dispose();
    super.dispose();
  }

  /// Validates the phone number length
  void _validatePhone() {
    setState(() {
      _isPhoneValid = _phoneController.text.length == 10;
    });
  }

  /// Move to OTP verification stage
  void _goToOtpVerification() {
    if (_isPhoneValid) _currentStage.value = AccountSetupStage.otpVerification;
  }

  /// Verify OTP and move to success stage
  void _verifyOtp() {
    final otp = _otpControllers.map((e) => e.text).join();
    if (otp.length == _otpLength)
      _currentStage.value = AccountSetupStage.success;
  }

  /// Returns the widget for the current stage
  Widget _buildStageContent(AccountSetupStage stage) {
    switch (stage) {
      case AccountSetupStage.phoneInput:
        return _buildPhoneInputWidget();
      case AccountSetupStage.otpVerification:
        return _buildOtpVerificationWidget();
      case AccountSetupStage.success:
        return _buildSuccessWidget();
    }
  }

  /// Phone input stage widget
  Widget _buildPhoneInputWidget() {
    final textColor = widget.isDark ? Colors.white : Colors.black;
    final hintColor = widget.isDark ? Colors.grey[400] : Colors.grey[600];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Brand header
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
            Expanded(
              child: Text(
                widget.brandName,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Text(
          widget.title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 8),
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
        // Phone input box
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(
              color: widget.isDark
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
        ElevatedButton(
          onPressed: _isPhoneValid ? _goToOtpVerification : null,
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
    );
  }

  /// OTP verification stage widget
  Widget _buildOtpVerificationWidget() {
    final textColor = widget.isDark ? Colors.white : Colors.black;
    final hintColor = widget.isDark ? Colors.grey[400] : Colors.grey[600];
    final borderColor = widget.isDark ? Colors.grey.shade700 : Colors.grey;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          "Verify your account",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Enter the verification code sent to your phone.",
          style: TextStyle(fontSize: 14, color: hintColor),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(_otpLength, (index) {
            return SizedBox(
              width: 50,
              child: TextField(
                controller: _otpControllers[index],
                focusNode: _otpFocusNodes[index],
                enableInteractiveSelection: false,
                onTap: () {
                  for (int j = 0; j < index; j++) {
                    if (_otpControllers[j].text.isEmpty) {
                      FocusScope.of(context).requestFocus(_otpFocusNodes[j]);
                      return;
                    }
                  }
                },
                onChanged: (value) {
                  if (value.length == 1 && index < _otpLength - 1) {
                    FocusScope.of(
                      context,
                    ).requestFocus(_otpFocusNodes[index + 1]);
                  } else if (value.isEmpty && index > 0) {
                    FocusScope.of(
                      context,
                    ).requestFocus(_otpFocusNodes[index - 1]);
                  }
                  setState(() {});
                },
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(1),
                ],
                style: TextStyle(color: textColor),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: widget.primaryColor,
                      width: 2,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Didn't receive the code?",
              style: TextStyle(fontSize: 14, color: hintColor),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                " Send again",
                style: TextStyle(
                  fontSize: 14,
                  color: widget.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: _otpControllers.every((c) => c.text.length == 1)
              ? _verifyOtp
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: _otpControllers.every((c) => c.text.length == 1)
                ? widget.primaryColor
                : Colors.grey.shade400,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            widget.verifyButtonText,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  /// Success stage widget
  Widget _buildSuccessWidget() {
    final textColor = widget.isDark ? Colors.white : Colors.black;
    final hintColor = widget.isDark ? Colors.grey[400] : Colors.grey[600];
    final successIconColor = widget.isDark
        ? Colors.green[300]
        : const Color(0xFF28A745);
    final successBackgroundColor = widget.isDark
        ? Colors.green[900]
        : const Color(0xFFD4EDDA);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: successBackgroundColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check_circle_outline,
            size: 48,
            color: successIconColor,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          "Account verified!",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.successMessage,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: hintColor),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(),
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.primaryColor,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            widget.dashboardButtonText,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.isDark
        ? const Color(0xFF1C1C1C)
        : Colors.white;
    final boxShadowColor = widget.isDark
        ? Colors.black.withOpacity(0.5)
        : Colors.grey.withOpacity(0.1);

    return ValueListenableBuilder<AccountSetupStage>(
      valueListenable: _currentStage,
      builder: (context, stage, child) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          reverseDuration: const Duration(milliseconds: 200),
          transitionBuilder: (child, animation) {
            return SizeTransition(
              sizeFactor: animation,
              axis: Axis.vertical,
              child: FadeTransition(opacity: animation, child: child),
            );
          },
          child: Dialog(
            key: ValueKey(stage),
            backgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              padding: const EdgeInsets.all(32.0),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: boxShadowColor,
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: _buildStageContent(stage),
            ),
          ),
        );
      },
    );
  }
}
