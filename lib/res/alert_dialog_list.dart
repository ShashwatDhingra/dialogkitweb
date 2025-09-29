import 'package:flutter/services.dart';

import 'dialog_item_model.dart';

final alertDialogList = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/alert_dialogs/alert_dialog_01.png",
    mockupImage: "assets/alert_dialogs/alert_dialog_001.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/alert_dialogs/alert_dialog_001.dart',
    ),
    dialogUsageCode: '''
            AlertDialogService.show(
              context: context,
              dialogType: AlertDialogType.DK001,
              config: AlertDialog001Config(onConfirm: () {}, onCancel: () {}),
            );
''',
  ),
  DialogItem(
    id: "DK002",
    previewImage: "assets/alert_dialogs/alert_dialog_02.png",
    mockupImage: "assets/alert_dialogs/alert_dialog_002.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/alert_dialogs/alert_dialog_002.dart',
    ),
    dialogUsageCode: '''
            AlertDialogService.show(
              context: context,
              dialogType: AlertDialogType.DK002,
              config: AlertDialog002Config(onSubscribe: (value) {}),
            );
''',
  ),
];
