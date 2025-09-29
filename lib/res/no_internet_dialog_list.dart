import 'package:flutter/services.dart';

import 'dialog_item_model.dart';

final noInternetDialogList = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/no_internet_dialog/no_internet_dialog_01.png",
    mockupImage: "assets/no_internet_dialog/no_internet_dialog_001.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/no_internet_dialogs/no_internet_dialog_001.dart',
    ),
    dialogUsageCode: '''
            NoInternetDialogService.show(
              context: context,
              dialogType: NoInternetDialogType.DK001,
              config: NoInternetDialog001Config(
                onPressed: () {},
                isDark: false,
                title: 'No internet connection',
              ),
            );
''',
  ),
  DialogItem(
    id: "DK002",
    previewImage: "assets/no_internet_dialog/no_internet_dialog_02.png",
    mockupImage: "assets/no_internet_dialog/no_internet_dialog_002.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/no_internet_dialogs/no_internet_dialog_002.dart',
    ),
    dialogUsageCode: '''
            NoInternetDialogService.show(
              context: context,
              dialogType: NoInternetDialogType.DK002,
              config: NoInternetDialog002Config(
                onPressed: () {},
                isDark: false,
                title: 'Whoops',
              ),
            );
''',
  ),
  DialogItem(
    id: "DK003",
    previewImage: "assets/no_internet_dialog/no_internet_dialog_03.png",
    mockupImage: "assets/no_internet_dialog/no_internet_dialog_003.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/no_internet_dialogs/no_internet_dialog_003.dart',
    ),
    dialogUsageCode: '''
            NoInternetDialogService.show(
              context: context,
              dialogType: NoInternetDialogType.DK003,
              config: NoInternetDialog003Config(
                onPressed: () {},
                isDark: false,
                title: 'Lost Connection'
              ),
            );
''',
  ),
];
