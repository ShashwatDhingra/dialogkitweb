import 'package:flutter/services.dart';

import 'dialog_item_model.dart';

final ratingDialogList = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/rating_dialogs/rating_dialog_01.png",
    mockupImage: "assets/rating_dialogs/rating_dialog_001.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/rating_dialogs/rating_dialog_001.dart',
    ),
    dialogUsageCode: '''
            RatingDialogService.show(
              context: context,
              dialogType: RatingDialogType.DK001,
              config: RatingDialog001Config(onRateNow: (rating) {}),
            );
''',
  ),
  DialogItem(
    id: "DK002",
    previewImage: "assets/rating_dialogs/rating_dialog_02.png",
    mockupImage: "assets/rating_dialogs/rating_dialog_002.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/rating_dialogs/rating_dialog_002.dart',
    ),
    dialogUsageCode: '''
            RatingDialogService.show(
              context: context,
              dialogType: RatingDialogType.DK002,
              config: RatingDialog002Config(onSubmit: (rating, comment) {}),
            );
''',
  ),
  DialogItem(
    id: "DK003",
    previewImage: "assets/rating_dialogs/rating_dialog_03.png",
    mockupImage: "assets/rating_dialogs/rating_dialog_003.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/rating_dialogs/rating_dialog_003.dart',
    ),
    dialogUsageCode: '''
            RatingDialogService.show(
              context: context,
              dialogType: RatingDialogType.DK003,
              config: RatingDialog003Config(onSubmit: (rating) {}),
            );
''',
  ),
  DialogItem(
    id: "DK004",
    previewImage: "assets/rating_dialogs/rating_dialog_04.png",
    mockupImage: "assets/rating_dialogs/rating_dialog_004.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/rating_dialogs/rating_dialog_004.dart',
    ),
    dialogUsageCode: '''
            RatingDialogService.show(
              context: context,
              dialogType: RatingDialogType.DK004,
              config: RatingDialog004Config(onSubmit: (rating, comment) {}),
            );
''',
  ),
  DialogItem(
    id: "DK005",
    previewImage: "assets/rating_dialogs/rating_dialog_05.png",
    mockupImage: "assets/rating_dialogs/rating_dialog_005.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/rating_dialogs/rating_dialog_005.dart',
    ),
    dialogUsageCode: '''
            RatingDialogService.show(
              context: context,
              dialogType: RatingDialogType.DK005,
              config: RatingDialog005Config(
                onHighRatingSubmit: (rating) {},
                onLowRatingSubmit: (rating, reason, comment) {},
              ),
            );
''',
  ),
  DialogItem(
    id: "DK006",
    previewImage: "assets/rating_dialogs/rating_dialog_06.png",
    mockupImage: "assets/rating_dialogs/rating_dialog_006.png",
    fullWidgetCode: rootBundle.loadString(
      'lib/package/dialogs/rating_dialogs/rating_dialog_006.dart',
    ),
    dialogUsageCode: '''
            RatingDialogService.show(
              context: context,
              dialogType: RatingDialogType.DK006,
              config: RatingDialog006Config(),
            );
''',
  ),
];
