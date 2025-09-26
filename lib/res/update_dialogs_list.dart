import 'dialog_item_model.dart';

final updateDialogList = [
  DialogItem(
    id: "DK001",
    previewImage: "assets/update_dialogs/update_dialog_01.png",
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
        'UpdateDialogService.show(DK001, title: "Text", onPressed: () {});',
  ),
  DialogItem(
    id: "DK002",
    previewImage: "assets/update_dialogs/update_dialog_02.png",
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
        'UpdateDialogService.show(DK002, title: "Text", onPressed: () {});',
  ),
  DialogItem(
    id: "DK003",
    previewImage: "assets/update_dialogs/update_dialog_03.png",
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
        'UpdateDialogService.show(DK003, title: "Text", onPressed: () {});',
  ),
  DialogItem(
    id: "DK004",
    previewImage: "assets/update_dialogs/update_dialog_04.png",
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
        'UpdateDialogService.show(DK004, title: "Text", onPressed: () {});',
  ),
];
