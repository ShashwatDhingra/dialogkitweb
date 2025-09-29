// --- Demo Dialog Model ---
class DialogItem {
  final String id;
  final String previewImage;
  final Future<String?> fullWidgetCode;
  final String dialogUsageCode;
  final String mockupImage;

  DialogItem({
    required this.id,
    required this.previewImage,
    required this.fullWidgetCode,
    required this.dialogUsageCode,
    required this.mockupImage,
  });
}
