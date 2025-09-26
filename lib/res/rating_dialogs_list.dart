import 'dialog_item_model.dart';

final ratingDialogList = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/rating_dialogs/rating_dialog_01.png",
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
    previewImage: "assets/rating_dialogs/rating_dialog_02.png",
    fullWidgetCode: """
class MyDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hello"),
      content: Text("This is DK002"),
    );
  }
}
""",
    packageUsageCode:
        'RatingDialogService.showDialog(DK002, title: "Text", onPressed: () {});',
  ),
  DialogItem(
    id: "DK003",
    previewImage: "assets/rating_dialogs/rating_dialog_03.png",
    fullWidgetCode: """
class MyDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hello"),
      content: Text("This is DK002"),
    );
  }
}
""",
    packageUsageCode:
        'RatingDialogService.showDialog(DK002, title: "Text", onPressed: () {});',
  ),
  DialogItem(
    id: "DK004",
    previewImage: "assets/rating_dialogs/rating_dialog_04.png",
    fullWidgetCode: """
class MyDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hello"),
      content: Text("This is DK002"),
    );
  }
}
""",
    packageUsageCode:
        'RatingDialogService.showDialog(DK002, title: "Text", onPressed: () {});',
  ),
  DialogItem(
    id: "DK005",
    previewImage: "assets/rating_dialogs/rating_dialog_05.png",
    fullWidgetCode: """
class MyDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hello"),
      content: Text("This is DK002"),
    );
  }
}
""",
    packageUsageCode:
        'RatingDialogService.showDialog(DK002, title: "Text", onPressed: () {});',
  ),
  DialogItem(
    id: "DK006",
    previewImage: "assets/rating_dialogs/rating_dialog_05.png",
    fullWidgetCode: """
class MyDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hello"),
      content: Text("This is DK002"),
    );
  }
}
""",
    packageUsageCode:
        'RatingDialogService.showDialog(DK002, title: "Text", onPressed: () {});',
  ),
];
