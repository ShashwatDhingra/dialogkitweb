import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InstallationWidget extends StatefulWidget {
  const InstallationWidget({super.key});

  @override
  State<InstallationWidget> createState() => _InstallationWidgetState();
}

class _InstallationWidgetState extends State<InstallationWidget> {
  final List<String> categories = [
    "Installation",
    "Setup Manually",
    "Dependencies",
  ];

  int selectedCategory = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Header ---
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white38,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Icon(
                      Icons.arrow_left_rounded,
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(width: 22),
                  const Text(
                    "Dialog Showcase - DK110",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // --- Animated Tabs/Categories ---
              _buildCategoryTabs(),
              const SizedBox(height: 40),

              // --- Animated Content ---
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: _buildContentForCategory(selectedCategory),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(categories.length, (index) {
          final isSelected = index == selectedCategory;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                categories[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildContentForCategory(int index) {
    switch (index) {
      case 0:
        return _buildInstallationContent();
      case 1:
        return _buildManualSetupContent();
      case 2:
        return _buildDependenciesContent();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildInstallationContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Installation",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        _buildCodeBlock(
          "dart pub global activate majestic_ui",
          copyText: "dart pub global activate majestic_ui",
        ),
        const SizedBox(height: 10),
        _buildCodeBlock(
          "majestic_ui add auth_page",
          copyText: "majestic_ui add auth_page",
        ),
      ],
    );
  }

  Widget _buildManualSetupContent() {
    // This section would likely contain a TabBar or similar for the files.
    // For this example, we'll just show a single code block.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Setup Manually",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        _buildCodeBlock(
          """import 'dart:ui';
const themeAccentColor = Color(0xffff04f5f);
const mutedForegroundColor = Color(0xffd4d4d4);""",
          copyText: """import 'dart:ui';
const themeAccentColor = Color(0xffff04f5f);
const mutedForegroundColor = Color(0xffd4d4d4);""",
        ),
      ],
    );
  }

  Widget _buildDependenciesContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Dependencies",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        _buildCodeBlock("auto_size_text", copyText: "auto_size_text"),
        const SizedBox(height: 20),
        const Text(
          "These dependencies will be auto-installed when the widget is installed.",
          style: TextStyle(color: Colors.white54, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildCodeBlock(String code, {required String copyText}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white10.withAlpha(13),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withOpacity(0.17)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SelectableText(
              code,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'monospace',
                fontSize: 14,
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: copyText));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Copied to clipboard!')),
              );
            },
            icon: const Icon(Icons.copy, color: Colors.white54, size: 18),
          ),
        ],
      ),
    );
  }
}

// --- Data Model ---
class DialogItem {
  final String id;
  final String previewImage;
  final String fullWidgetCode;
  final String packageUsageCode;
  DialogItem({
    required this.id,
    required this.previewImage,
    required this.fullWidgetCode,
    required this.packageUsageCode,
  });
}

final demoDialogs = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/dialog1.png",
    fullWidgetCode: """
class MyDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hello"),
      content: Text("This is DK001"),
    );
  }
}
""",
    packageUsageCode:
        'RatingDialogService.showDialog(DK001, title: "Text", onPressed: () {});',
  ),
  DialogItem(
    id: "DK002",
    previewImage: "assets/dialog1.png",
    fullWidgetCode: """
class MyDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hello"),
      content: Text("This is DK001"),
    );
  }
}
""",
    packageUsageCode:
        'RatingDialogService.showDialog(DK001, title: "Text", onPressed: () {});',
  ),
];
