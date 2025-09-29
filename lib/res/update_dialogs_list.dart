import 'package:flutter/services.dart';

import 'dialog_item_model.dart';

final updateDialogList = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/update_dialogs/update_dialog_01.png",
    mockupImage: "assets/update_dialogs/update_dialog_001.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/update_dialogs/update_dialog_001.dart',
    ),
    dialogUsageCode: '''
            UpdateDialogService.show(
              context: context,
              dialogType: UpdateDialog.DK001,
              barrierDismissible: true,
              isDark: false,
              onCancel: () {
                // Action on Close button
              },
              title: 'New Update is Available',
            );
''',
  ),
  DialogItem(
    id: "DK002",
    previewImage: "assets/update_dialogs/update_dialog_02.png",
    mockupImage: "assets/update_dialogs/update_dialog_002.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/update_dialogs/update_dialog_002.dart',
    ),
    dialogUsageCode: '''
            UpdateDialogService.show(
              context: context,
              dialogType: UpdateDialog.DK002,
              barrierDismissible: true,
              isDark: false,
              onCancel: () {
                // Action on Close button
              },
            );
''',
  ),
  DialogItem(
    id: "DK003",
    previewImage: "assets/update_dialogs/update_dialog_03.png",
    mockupImage: "assets/update_dialogs/update_dialog_003.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/update_dialogs/update_dialog_003.dart',
    ),
    dialogUsageCode: '''
            UpdateDialogService.show(
              context: context,
              dialogType: UpdateDialog.DK003,
              barrierDismissible: true,
              isDark: false,
              onCancel: () {
                // Action on Close button
              },
            );
''',
  ),
  DialogItem(
    id: "DK004",
    previewImage: "assets/update_dialogs/update_dialog_04.png",
    mockupImage: "assets/update_dialogs/update_dialog_004.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/update_dialogs/update_dialog_004.dart',
    ),
    dialogUsageCode: '''
            UpdateDialogService.show(
              context: context,
              dialogType: UpdateDialog.DK004,
              barrierDismissible: true,
              isDark: false,
              onCancel: () {
                // Action on Close button
              },
            );
''',
  ),
];
