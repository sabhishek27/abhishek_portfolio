import 'package:equatable/equatable.dart';

class MetricItem extends Equatable {
  const MetricItem({
    required this.value,
    required this.webLabel,
    required this.mobileLabel,
  });

  final String value;
  final String webLabel;
  final String mobileLabel;

  @override
  List<Object?> get props => [value, webLabel, mobileLabel];
}

class PortfolioProfile extends Equatable {
  const PortfolioProfile({
    required this.initials,
    required this.name,
    required this.role,
    required this.webTag,
    required this.availabilityWebLabel,
    required this.availabilityMobileLabel,
    required this.stackBadge,
    required this.headline,
    required this.webSummary,
    required this.mobileSummary,
    required this.location,
    required this.experienceYears,
    required this.email,
    required this.phone,
    required this.timezone,
    required this.avatarAssetPath,
    required this.metrics,
    required this.tickerItems,
  });

  final String initials;
  final String name;
  final String role;
  final String webTag;
  final String availabilityWebLabel;
  final String availabilityMobileLabel;
  final String stackBadge;
  final String headline;
  final String webSummary;
  final String mobileSummary;
  final String location;
  final String experienceYears;
  final String email;
  final String phone;
  final String timezone;
  final String avatarAssetPath;
  final List<MetricItem> metrics;
  final List<String> tickerItems;

  @override
  List<Object?> get props => [
        initials,
        name,
        role,
        webTag,
        availabilityWebLabel,
        availabilityMobileLabel,
        stackBadge,
        headline,
        webSummary,
        mobileSummary,
        location,
        experienceYears,
        email,
        phone,
        timezone,
        avatarAssetPath,
        metrics,
        tickerItems,
      ];
}
