import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppDetail {
  final String appName;
  final String description;
  final Map<String, dynamic> extra;

  AppDetail({required this.appName, required this.description, required this.extra});

  factory AppDetail.fromJson(Map<String, dynamic> json) {
    return AppDetail(
      appName: json['app_name'] ?? '',
      description: json['description'] ?? '',
      extra: json,
    );
  }
}

final appDetailProvider = StateProvider<AppDetail>((ref) =>
    AppDetail(appName: '', description: '', extra: {}));
