import 'package:flutter/material.dart';

/// A modern update notification dialog with a focus on new features and a bold
/// visual style.
///
/// This dialog provides a clear list of updates and offers both "Cancel" and
/// "Update" options. It is designed to be fully customizable with default values
/// and support for light and dark themes.
class UpdateDialog003 extends StatelessWidget {
  /// The new version number to display.
  final String version;

  /// A list of new features or updates to display.
  final List<String> updates;

  /// The callback to be triggered when the 'Cancel' button is pressed.
  final VoidCallback? onCancel;

  /// The callback to be triggered when the 'Update' button is pressed.
  final VoidCallback onUpdate;

  /// Whether the dialog should be displayed in a dark theme.
  final bool isDark;

  const UpdateDialog003({
    super.key,
    this.version = "1.0.1",
    this.updates = const [
      "Bug fixes",
      "New features",
      "Performance improvements",
    ],
    this.onCancel,
    required this.onUpdate,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    // 🔹 Determine colors based on the theme
    final Color dialogBgColor = isDark ? Colors.grey[850]! : Colors.white;
    final Color primaryColor = isDark ? Colors.amber[700]! : Colors.redAccent;
    final Color textColor = isDark ? Colors.white : Colors.black87;
    final Color titleColor = isDark ? Colors.white : Colors.black;

    return Dialog(
      backgroundColor: dialogBgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image.asset(
              "lib/dk_assets/images/update_rocket_bg_003.png",
              fit: BoxFit.cover,
              package: 'dialog_kit',
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔹 Title and Version
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "New version available",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: titleColor,
                      ),
                    ),
                    Text(
                      version,
                      style: TextStyle(
                        fontSize: 14,
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // 🔹 List of updates
                ...updates.map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: 4.0),
                    child: Text(' • $e', style: TextStyle(color: textColor)),
                  ),
                ),
                const SizedBox(height: 20),

                // 🔹 Action Buttons
                Row(
                  children: [
                    // Cancel button
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: onCancel,
                        child: Text(
                          "CANCEL",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Update button
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: onUpdate,
                        child: Text(
                          "UPDATE",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.black87 : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
