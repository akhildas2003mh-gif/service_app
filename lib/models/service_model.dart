import 'package:material_ui/material_ui.dart';

class ServiceCategory {
  const ServiceCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.imageUrl,
    required this.subServices,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final String imageUrl;
  final List<String> subServices;
}

class ServiceModel {
  const ServiceModel({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.categoryName,
    required this.rating,
    required this.reviewCount,
    required this.startingPrice,
    required this.description,
    required this.imageUrl,
  });

  final String id;
  final String name;
  final String categoryId;
  final String categoryName;
  final double rating;
  final int reviewCount;
  final int startingPrice;
  final String description;
  final String imageUrl;
}

class ServiceProvider {
  const ServiceProvider({
    required this.id,
    required this.name,
    required this.specialization,
    required this.rating,
    required this.experienceYears,
    required this.isVerified,
    required this.isAvailable,
    required this.imageUrl,
  });

  final String id;
  final String name;
  final String specialization;
  final double rating;
  final int experienceYears;
  final bool isVerified;
  final bool isAvailable;
  final String imageUrl;
}
