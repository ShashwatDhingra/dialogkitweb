import 'dart:ui';

import 'package:dialog_kit_web/res/account_setup_dialog_list.dart';
import 'package:dialog_kit_web/res/alert_dialog_list.dart';
import 'package:dialog_kit_web/res/no_internet_dialog_list.dart';
import 'package:dialog_kit_web/res/rating_dialogs_list.dart';
import 'package:dialog_kit_web/res/result_dialog_list.dart';
import 'package:dialog_kit_web/res/update_dialogs_list.dart';
import 'package:dialog_kit_web/widgets/installation_widget.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'res/dialog_item_model.dart';

class DialogShowcasePage extends StatefulWidget {
  const DialogShowcasePage({super.key});

  @override
  State<DialogShowcasePage> createState() => _DialogShowcasePageState();
}

class _DialogShowcasePageState extends State<DialogShowcasePage>
    with SingleTickerProviderStateMixin {
  Map<String, dynamic> categories = {
    "Update Dialogs": updateDialogList,
    'Rating Dialogs': ratingDialogList,
    'Result Dialogs': resultDialogList,
    'Account Setup Dialogs': accountSetupDialogList,
    'Alert Dialogs': alertDialogList,
    'No Internet Dialogs': noInternetDialogList,
  };

  int selectedCategory = 0;
  DialogItem? selectedDialog;
  late List<bool> _isHovering;

  @override
  void initState() {
    super.initState();
    _isHovering = List.generate(categories.length, (index) => false);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 700; // mobile breakpoint
    final isTablet = size.width >= 700 && size.width < 1100;

    return Scaffold(
      appBar: FrostedAppBar(isMobile: isMobile),
      drawer: isMobile
          ? Row(
              children: [
                Drawer(
                  backgroundColor: Colors.black,
                  child: _buildSidebarContent(isMobile: true),
                ),
                SizedBox(width: 3),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  width: 4,
                  height: 70,
                ),
              ],
            )
          : null,
      backgroundColor: Colors.black,
      body: Row(
        children: [
          if (!isMobile)
            Container(
              width: isTablet ? 180 : 220,
              color: Colors.black,
              child: _buildSidebarContent(),
            ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              child: selectedDialog == null
                  ? _buildDialogGrid(
                      categories.entries.toList()[selectedCategory].value,
                      isMobile: isMobile,
                      isTablet: isTablet,
                    )
                  : _buildDialogDetail(selectedDialog!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarContent({bool isMobile = false}) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
      children: [
        if (isMobile)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              "Categories",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ...List.generate(
          categories.length,
          (i) => _buildCategoryItem(
            index: i,
            categoryName: categories.entries.toList()[i].key,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryItem({
    required int index,
    required String categoryName,
  }) {
    final isSelected = index == selectedCategory;
    final isHovering = _isHovering[index];

    const int neutralAlpha = 130;
    final int targetAlpha = isSelected
        ? 255
        : (isHovering ? 230 : neutralAlpha);

    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _isHovering[index] = true),
      onExit: (_) => setState(() => _isHovering[index] = false),
      child: Builder(
        builder: (context) {
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 6),
            title: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(
                color: Colors.white.withAlpha(targetAlpha),
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w400,
              ),
              child: Text(categoryName),
            ),
            onTap: () {
              setState(() {
                selectedCategory = index;
                selectedDialog = null;
              });
              if (Scaffold.of(context).isDrawerOpen) Navigator.pop(context);
            },
          );
        },
      ),
    );
  }

  Widget _buildDialogGrid(
    List<DialogItem> dialogs, {
    required bool isMobile,
    required bool isTablet,
  }) {
    int crossAxisCount = 4;
    if (isTablet) crossAxisCount = 2;
    if (isMobile) crossAxisCount = 1;

    return GridView.builder(
      key: ValueKey("grid_${dialogs.first.id}"),
      padding: const EdgeInsets.all(20),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        childAspectRatio: isMobile ? 1.1 : 1,
      ),
      itemCount: dialogs.length,
      itemBuilder: (context, i) {
        final d = dialogs[i];
        return DialogCard(
          d: d,
          onSelect: () => setState(() => selectedDialog = d),
        );
      },
    );
  }

  Widget _buildDialogDetail(DialogItem item) => InstallationWidget(
    dialogItem: item,
    close: () => setState(() => selectedDialog = null),
  );
}

class DialogCard extends StatefulWidget {
  final DialogItem d;
  final Function onSelect;
  const DialogCard({super.key, required this.d, required this.onSelect});

  @override
  State<DialogCard> createState() => _DialogCardState();
}

class _DialogCardState extends State<DialogCard> {
  double borderWidth = 0.3;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      onEnter: (_) => setState(() => borderWidth = 0.6),
      onExit: (_) => setState(() => borderWidth = 0.3),
      child: GestureDetector(
        onTap: () => widget.onSelect(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(width: borderWidth, color: Colors.white),
          ),
          child: Column(
            children: [
              Expanded(
                flex: 7,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Image.asset(
                    widget.d.previewImage,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(12),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  widget.d.id,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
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

class AuroraBackground extends StatefulWidget {
  const AuroraBackground({super.key});

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
    with TickerProviderStateMixin {
  late AnimationController _gradientController;
  late AnimationController _bgPulseController;
  late AnimationController _particleController;

  @override
  void initState() {
    super.initState();

    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    _bgPulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
      lowerBound: 0.9,
      upperBound: 1.15,
    )..repeat(reverse: true);

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _gradientController.dispose();
    _bgPulseController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _gradientController,
          builder: (context, child) {
            return Center(
              child: ScaleTransition(
                scale: _bgPulseController,
                child: Container(
                  width: 600,
                  height: 600,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.blue.withOpacity(0.12),
                        Colors.purple.withOpacity(0.08),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class FrostedAppBar extends StatefulWidget implements PreferredSizeWidget {
  final bool isMobile;
  const FrostedAppBar({super.key, required this.isMobile});

  @override
  State<FrostedAppBar> createState() => _FrostedAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _FrostedAppBarState extends State<FrostedAppBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _blurAnimation;
  late Animation<double> _opacityAnimation;

  double _lastWidth = 0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500), // smooth resize animation
    );

    _blurAnimation = Tween<double>(begin: 20, end: 20).animate(_controller);
    _opacityAnimation = Tween<double>(
      begin: 0.04,
      end: 0.04,
    ).animate(_controller);
  }

  void _animateTo(double width) {
    // map width -> target values
    final targetBlur = width < 600 ? 15.0 : 30.0;
    final targetOpacity = width < 600 ? 0.03 : 0.08;

    _blurAnimation = Tween<double>(
      begin: _blurAnimation.value,
      end: targetBlur,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _opacityAnimation = Tween<double>(
      begin: _opacityAnimation.value,
      end: targetOpacity,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (_lastWidth != constraints.maxWidth) {
          _lastWidth = constraints.maxWidth;
          _animateTo(_lastWidth); // trigger animation on resize
        }

        return AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: Builder(
                builder: (context) => GestureDetector(
                  onTap: () {
                    Scaffold.of(context).openDrawer();
                  },
                  child: AnimatedOpacity(
                    duration: Duration(milliseconds: 300),
                    opacity: widget.isMobile ? 1.0 : 0.0,
                    child: Padding(
                      padding: EdgeInsets.only(left: 12.0),
                      child: Icon(Icons.drag_handle, color: Colors.white),
                    ),
                  ),
                ),
              ),
              leadingWidth: widget.isMobile ? 56 : 0,
              centerTitle: widget.isMobile,
              title: AnimatedAlign(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                alignment: widget.isMobile
                    ? Alignment.center
                    : Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(width: 10),
                      const Text(
                        "Dialog Kit",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),

              actions: [
                IconButton(
                  onPressed: () async {
                    final url = Uri.parse(
                      'https://github.com/ShashwatDhingra/dialog_kit',
                    );
                    if (!await launchUrl(
                      url,
                      mode: LaunchMode.externalApplication,
                    )) {
                      throw 'Could not launch $url';
                    }
                  },
                  icon: Image.asset(
                    'assets/github-logo.png',
                    color: Colors.white,
                    width: 22,
                  ),
                ),
                IconButton(
                  onPressed: () async {
                    final url = Uri.parse(
                      'https://pub.dev/packages/dialog_kit',
                    );
                    if (!await launchUrl(
                      url,
                      mode: LaunchMode.externalApplication,
                    )) {
                      throw 'Could not launch $url';
                    }
                  },
                  icon: Image.asset('assets/pub_dev.png', width: 22),
                ),
              ],
              flexibleSpace: ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: _blurAnimation.value,
                    sigmaY: _blurAnimation.value,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withOpacity(_opacityAnimation.value),
                          Colors.white.withOpacity(
                            _opacityAnimation.value * 1.5,
                          ),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.white.withOpacity(0.3),
                          width: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
