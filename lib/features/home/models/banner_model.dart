// lib/features/home/models/banner_model.dart
class BannerModel {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String accentColorHex;
  final String actionLabel;
  final String actionRoute;

  const BannerModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.accentColorHex,
    required this.actionLabel,
    required this.actionRoute,
  });
}
