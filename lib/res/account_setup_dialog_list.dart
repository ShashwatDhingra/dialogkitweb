import 'package:flutter/services.dart';

import 'dialog_item_model.dart';

final accountSetupDialogList = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/account_setup_dialogs/account_setup_dialog_01.png",
    mockupImage: "assets/account_setup_dialogs/account_setup_dialog_001.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/account_setup_dialogs/account_setup_dialog_001.dart',
    ),
    dialogUsageCode: '''
            AccountSetupDialogService.show(
              context: context,
              dialogType: AccountSetupDialogType.DK001,
              config: AccountSetupDialog001Config(
                otpDuration: Duration(seconds: 10),
                onVerify: (otp) {},
                onResend: () {},
              ),
            );
''',
  ),
  DialogItem(
    id: "DK002",
    previewImage: "assets/account_setup_dialogs/account_setup_dialog_02.png",
    mockupImage: "assets/account_setup_dialogs/account_setup_dialog_002.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/account_setup_dialogs/account_setup_dialog_002.dart',
    ),
    dialogUsageCode: '''
            AccountSetupDialogService.show(
              context: context,
              dialogType: AccountSetupDialogType.DK002,
              config: AccountSetupDialog002Config(
                onVerify: (otp) {},
                onResend: () {},
              ),
            );
''',
  ),
  DialogItem(
    id: "DK003",
    previewImage: "assets/account_setup_dialogs/account_setup_dialog_03_1.png",
    mockupImage: "assets/account_setup_dialogs/account_setup_dialog_003_1.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/account_setup_dialogs/account_setup_dialog_003.dart',
    ),
    dialogUsageCode: '''
            // Complete Flow for Account Creating 
            // * 1. Mobile Number Dialog
            // * 2. OPT Dialog
            // * 3. Confirmation Dialog
            AccountSetupDialogService.show(
              context: context,
              dialogType: AccountSetupDialogType.DK003,
              config: AccountSetupDialog003Config(),
            );
''',
  ),
  DialogItem(
    id: "DK004",
    previewImage: "assets/account_setup_dialogs/account_setup_dialog_04.png",
    mockupImage: "assets/account_setup_dialogs/account_setup_dialog_004.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/account_setup_dialogs/account_setup_dialog_004.dart',
    ),
    dialogUsageCode: '''
            AccountSetupDialogService.show(
              context: context,
              dialogType: AccountSetupDialogType.DK004,
              config: AccountSetupDialog004Config(onContinue: () {}),
            );
''',
  ),
  DialogItem(
    id: "DK005",
    previewImage: "assets/account_setup_dialogs/account_setup_dialog_05.png",
    mockupImage: "assets/account_setup_dialogs/account_setup_dialog_005.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/account_setup_dialogs/account_setup_dialog_005.dart',
    ),
    dialogUsageCode: '''
            AccountSetupDialogService.show(
              context: context,
              dialogType: AccountSetupDialogType.DK005,
              config: AccountSetupDialog005Config(onContinue: () {}),
            );
''',
  ),
];
