import 'package:dialog_kit_web/constants/dk_hover.dart';
import 'package:dialog_kit_web/dialog_showcase.dart';
import 'package:dialog_kit_web/res/dialog_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_highlight/flutter_highlight.dart';

const Color _kSurfaceColor = Color(
  0xFF252526,
); // Slightly lighter for containers/tabs
const Color _kAccentColor = Color(0xFF569CD6); // Blue for highlights/selection
const Color _kOnSurfaceColor = Colors.white70;

class InstallationWidget extends StatefulWidget {
  final DialogItem dialogItem;
  final Function close;

  const InstallationWidget({
    super.key,
    required this.dialogItem,
    required this.close,
  });

  @override
  State<InstallationWidget> createState() => _InstallationWidgetState();
}

class _InstallationWidgetState extends State<InstallationWidget> {
  final List<String> _categories = const ["Installation", "Setup Manually"];
  int _selectedCategory = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Opacity(opacity: 0.3, child: AuroraBackground()),
          LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 900;
              final padding = isMobile ? 20.0 : 40.0;

              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(padding),
                  child: isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHeader(fontSize: 24),
                            const SizedBox(height: 20),
                            _buildMockupDisplay(width: screenWidth * 0.8),
                            const SizedBox(height: 20),
                            _buildCategoryTabs(),
                            const SizedBox(height: 20),
                            _buildContentForCategory(_selectedCategory),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Content
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _buildHeader(fontSize: 32),
                                  const SizedBox(height: 40),
                                  _buildCategoryTabs(),
                                  const SizedBox(height: 40),
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 400),
                                    child: _buildContentForCategory(
                                      _selectedCategory,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 40),
                            // Right Mockup
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: _buildMockupDisplay(
                                  width: constraints.maxWidth * 0.25,
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeader({double fontSize = 32}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => widget.close(),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: DkHoverIcon(icon: Icons.close, iconSize: 22),
          ),
        ),
        const SizedBox(width: 16),
        Flexible(
          child: Text(
            widget.dialogItem.id,
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryTabs() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 900;

        return Container(
          decoration: BoxDecoration(
            color: Color(0xFFF0F4FA).withAlpha(17),
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.all(4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(_categories.length, (index) {
              final isSelected = index == _selectedCategory;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedCategory = index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? _kAccentColor.withOpacity(0.15)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: isSelected
                          ? Border.all(color: _kAccentColor.withOpacity(0.5))
                          : null,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12 : 20,
                      vertical: isMobile ? 8 : 12,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _categories[index],
                      style: TextStyle(
                        color: isSelected ? _kAccentColor : _kOnSurfaceColor,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.w500,
                        fontSize: isMobile ? 14 : 16,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }

  // --- New Mockup Display Widget ---
  Widget _buildMockupDisplay({double? width}) {
    return AspectRatio(
      aspectRatio: 1 / 2,
      child: Container(
        width: width,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: Image.asset(
            widget.dialogItem.mockupImage,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Center(
              child: Icon(Icons.broken_image, color: Colors.white54, size: 40),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContentForCategory(int index) {
    switch (index) {
      case 0:
        return _buildInstallationContent(key: const ValueKey(0));
      case 1:
        return _buildManualSetupContent(key: const ValueKey(1));
      default:
        return const SizedBox.shrink(key: ValueKey(-1));
    }
  }

  Widget _buildInstallationContent({Key? key}) {
    return SingleChildScrollView(
      key: key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Quick Installation using Package",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 20),
          _buildCommandSection(
            label: "Command",
            code: "flutter pub add dialog_kit",
            copyText: "flutter pub add dialog_kit",
          ),
          const SizedBox(height: 20),
          _buildCommandSection(
            label: "Dart",
            code: widget.dialogItem.dialogUsageCode,
            copyText: "majestic_ui add ${widget.dialogItem.id}",
          ),
        ],
      ),
    );
  }

  Widget _buildManualSetupContent({Key? key}) {
    return SingleChildScrollView(
      key: key,
      child: FutureBuilder<String?>(
        future: widget.dialogItem.fullWidgetCode,
        builder: (context, snapshot) {
          final code = snapshot.data ?? '';
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCommandSection(label: "Dart", code: code, copyText: code),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCommandSection({
    required String label,
    required String code,
    required String copyText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Color(0xFFF0F4FA).withAlpha(17),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
              bottomLeft: Radius.circular(4),
              bottomRight: Radius.circular(4),
            ),
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: copyText));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Code copied successfully!'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: DkHoverIcon(icon: Icons.copy),
              ),
              const SizedBox(width: 12),
            ],
          ),
        ),
        const SizedBox(height: 3),
        _buildCodeBlock(
          "Code:",
          code,
          copyText: copyText,
          isDartCode: true,
          isExpanded: false,
        ),
      ],
    );
  }

  Widget _buildCodeBlock(
    String title,
    String code, {
    required String copyText,
    bool isExpanded = false,
    required bool isDartCode,
  }) {
    final codeDisplay = HighlightView(
      code,
      language: isDartCode ? 'dart' : 'plaintext',
      theme: {
        'root': TextStyle(
          color: Color(0xffabb2bf),
          backgroundColor: Colors.transparent,
        ),
        'comment': TextStyle(
          color: Color(0xff5c6370),
          fontStyle: FontStyle.italic,
        ),
        'keyword': TextStyle(color: Color(0xffc678dd)),
        'string': TextStyle(color: Color(0xff98c379)),
        'number': TextStyle(color: Color(0xffd19a66)),
        'literal': TextStyle(color: Color(0xff56b6c2)),
        'built_in': TextStyle(color: Color(0xffe6c07b)),
      },
    );

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF0F4FA).withAlpha(17),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: _kOnSurfaceColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: copyText));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Code copied successfully!'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: DkHoverIcon(icon: Icons.copy),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: codeDisplay,
          ),
        ],
      ),
    );
  }
}
