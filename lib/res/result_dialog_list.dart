import 'package:flutter/services.dart';

import 'dialog_item_model.dart';

final resultDialogList = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/result_dialogs/result_dialog_01.png",
    mockupImage: "assets/result_dialogs/result_dialog_001.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/result_dialogs/result_dialog_001.dart',
    ),
    dialogUsageCode: '''
            ResultDialogService.show(
              context: context,
              dialogType: ResultDialog.DK001,
              isSuccess: true,
              isDark: false,
              onPressed: () {},
            );
''',
  ),
  DialogItem(
    id: "DK002",
    previewImage: "assets/result_dialogs/result_dialog_02.png",
    mockupImage: "assets/result_dialogs/result_dialog_002.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/result_dialogs/result_dialog_002.dart',
    ),
    dialogUsageCode: '''
            ResultDialogService.show(
              context: context,
              dialogType: ResultDialog.DK002,
              isSuccess: true,
              isDark: false,
              onPressed: () {},
            );
''',
  ),
];
