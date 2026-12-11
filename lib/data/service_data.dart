import 'package:material_ui/material_ui.dart';

import '../models/service_model.dart';
import '../utils/app_colors.dart';

class ServiceData {
  const ServiceData._();

  static const categories = <ServiceCategory>[
    ServiceCategory(
      id: 'plumbing',
      name: 'Plumbing',
      icon: Icons.plumbing_rounded,
      color: AppColors.plumbing,
      imageUrl:
          'https://images.unsplash.com/photo-1607472586893-edb57bdc0e39?auto=format&fit=crop&w=720&q=80',
      subServices: [
        'Pipe Leakage Repair',
        'Tap Installation',
        'Bathroom Plumbing',
        'Drain Cleaning',
        'Water Tank Repair',
      ],
    ),
    ServiceCategory(
      id: 'electrical',
      name: 'Electrical',
      icon: Icons.electrical_services_rounded,
      color: AppColors.electrical,
      imageUrl:
          'https://images.unsplash.com/photo-1621905251918-48416bd8575a?auto=format&fit=crop&w=720&q=80',
      subServices: [
        'Wiring and Rewiring',
        'Fan Installation',
        'Light Installation',
        'Switchboard Repair',
        'Electrical Troubleshooting',
      ],
    ),
    ServiceCategory(
      id: 'cleaning',
      name: 'Cleaning',
      icon: Icons.cleaning_services_rounded,
      color: AppColors.cleaning,
      imageUrl:
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?auto=format&fit=crop&w=720&q=80',
      subServices: [
        'Home Deep Cleaning',
        'Bathroom Cleaning',
        'Kitchen Cleaning',
        'Sofa Cleaning',
        'Water Tank Cleaning',
      ],
    ),
    ServiceCategory(
      id: 'painting',
      name: 'Painting',
      icon: Icons.format_paint_rounded,
      color: AppColors.painting,
      imageUrl:
          'https://images.unsplash.com/photo-1562259949-e8e7689d7828?auto=format&fit=crop&w=720&q=80',
      subServices: [
        'Interior Painting',
        'Exterior Painting',
        'Wall Painting',
        'Waterproof Painting',
      ],
    ),
    ServiceCategory(
      id: 'carpentry',
      name: 'Carpentry',
      icon: Icons.carpenter_rounded,
      color: AppColors.carpentry,
      imageUrl:
          'https://images.unsplash.com/photo-1504148455328-c376907d081c?auto=format&fit=crop&w=720&q=80',
      subServices: [
        'Furniture Repair',
        'Door Repair',
        'Furniture Assembly',
        'Wardrobe Installation',
      ],
    ),
    ServiceCategory(
      id: 'appliances',
      name: 'AC & Appliance Repair',
      icon: Icons.ac_unit_rounded,
      color: AppColors.appliances,
      imageUrl:
          'https://images.unsplash.com/photo-1631545806609-0b8d3c4c0dbb?auto=format&fit=crop&w=720&q=80',
      subServices: [
        'AC Service',
        'AC Installation',
        'Refrigerator Repair',
        'Washing Machine Repair',
        'Water Heater Repair',
      ],
    ),
    ServiceCategory(
      id: 'pest-control',
      name: 'Pest Control',
      icon: Icons.pest_control_rounded,
      color: AppColors.pestControl,
      imageUrl:
          'https://images.unsplash.com/photo-1584820927498-cfe5211fd8bf?auto=format&fit=crop&w=720&q=80',
      subServices: [
        'Termite Control',
        'Cockroach Control',
        'Mosquito Control',
        'General Pest Control',
      ],
    ),
    ServiceCategory(
      id: 'maintenance',
      name: 'Home Maintenance',
      icon: Icons.home_repair_service_rounded,
      color: AppColors.maintenance,
      imageUrl:
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=720&q=80',
      subServices: [
        'Roof Repair',
        'Wall Repair',
        'Waterproofing',
        'General Handyman Services',
      ],
    ),
  ];

  static const topRatedServices = <ServiceModel>[
    ServiceModel(
      id: 'pipe-leakage-repair',
      name: 'Pipe Leakage Repair',
      categoryId: 'plumbing',
      categoryName: 'Plumbing',
      rating: 4.9,
      reviewCount: 328,
      startingPrice: 399,
      description: 'Fast, reliable leak detection and pipe repairs.',
      imageUrl:
          'https://images.unsplash.com/photo-1607472586893-edb57bdc0e39?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'fan-installation',
      name: 'Fan Installation',
      categoryId: 'electrical',
      categoryName: 'Electrical',
      rating: 4.8,
      reviewCount: 214,
      startingPrice: 299,
      description: 'Safe fitting and balancing by certified electricians.',
      imageUrl:
          'https://images.unsplash.com/photo-1621905251918-48416bd8575a?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'home-deep-cleaning',
      name: 'Home Deep Cleaning',
      categoryId: 'cleaning',
      categoryName: 'Cleaning',
      rating: 4.9,
      reviewCount: 512,
      startingPrice: 1499,
      description: 'A detailed top-to-bottom clean for your home.',
      imageUrl:
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'interior-painting',
      name: 'Interior Painting',
      categoryId: 'painting',
      categoryName: 'Painting',
      rating: 4.8,
      reviewCount: 186,
      startingPrice: 2499,
      description: 'A fresh finish with careful prep and clean edges.',
      imageUrl:
          'https://images.unsplash.com/photo-1562259949-e8e7689d7828?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'furniture-repair',
      name: 'Furniture Repair',
      categoryId: 'carpentry',
      categoryName: 'Carpentry',
      rating: 4.7,
      reviewCount: 143,
      startingPrice: 499,
      description: 'Expert fixes that make your furniture feel new.',
      imageUrl:
          'https://images.unsplash.com/photo-1504148455328-c376907d081c?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'ac-service',
      name: 'AC Service',
      categoryId: 'appliances',
      categoryName: 'AC & Appliance Repair',
      rating: 4.9,
      reviewCount: 402,
      startingPrice: 599,
      description: 'Season-ready AC cleaning and performance checks.',
      imageUrl:
          'https://images.unsplash.com/photo-1631545806609-0b8d3c4c0dbb?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'termite-control',
      name: 'Termite Control',
      categoryId: 'pest-control',
      categoryName: 'Pest Control',
      rating: 4.8,
      reviewCount: 276,
      startingPrice: 999,
      description: 'Targeted treatment with a home-safety-first approach.',
      imageUrl:
          'https://images.unsplash.com/photo-1584820927498-cfe5211fd8bf?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'roof-repair',
      name: 'Roof Repair',
      categoryId: 'maintenance',
      categoryName: 'Home Maintenance',
      rating: 4.7,
      reviewCount: 119,
      startingPrice: 799,
      description: 'Reliable repairs to keep your home protected.',
      imageUrl:
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=900&q=80',
    ),
  ];

  static const popularServices = <ServiceModel>[
    ServiceModel(
      id: 'bathroom-plumbing',
      name: 'Bathroom Plumbing',
      categoryId: 'plumbing',
      categoryName: 'Plumbing',
      rating: 4.8,
      reviewCount: 196,
      startingPrice: 349,
      description: 'Professional bathroom plumbing and fixture service.',
      imageUrl:
          'https://images.unsplash.com/photo-1607472586893-edb57bdc0e39?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'ac-servicing',
      name: 'AC Servicing',
      categoryId: 'appliances',
      categoryName: 'AC & Appliance Repair',
      rating: 4.9,
      reviewCount: 402,
      startingPrice: 599,
      description: 'A seasonal tune-up for better cooling and airflow.',
      imageUrl:
          'https://images.unsplash.com/photo-1631545806609-0b8d3c4c0dbb?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'home-deep-cleaning-popular',
      name: 'Home Deep Cleaning',
      categoryId: 'cleaning',
      categoryName: 'Cleaning',
      rating: 4.9,
      reviewCount: 512,
      startingPrice: 1499,
      description: 'A detailed top-to-bottom clean for your home.',
      imageUrl:
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'electrical-repair',
      name: 'Electrical Repair',
      categoryId: 'electrical',
      categoryName: 'Electrical',
      rating: 4.8,
      reviewCount: 214,
      startingPrice: 299,
      description: 'Quick troubleshooting and dependable electrical fixes.',
      imageUrl:
          'https://images.unsplash.com/photo-1621905251918-48416bd8575a?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'interior-painting-popular',
      name: 'Interior Painting',
      categoryId: 'painting',
      categoryName: 'Painting',
      rating: 4.8,
      reviewCount: 186,
      startingPrice: 2499,
      description: 'A fresh finish with careful prep and clean edges.',
      imageUrl:
          'https://images.unsplash.com/photo-1562259949-e8e7689d7828?auto=format&fit=crop&w=900&q=80',
    ),
    ServiceModel(
      id: 'sofa-cleaning',
      name: 'Sofa Cleaning',
      categoryId: 'cleaning',
      categoryName: 'Cleaning',
      rating: 4.8,
      reviewCount: 241,
      startingPrice: 799,
      description: 'Gentle deep cleaning for a fresher, brighter sofa.',
      imageUrl:
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?auto=format&fit=crop&w=900&q=80',
    ),
  ];

  static const providers = <ServiceProvider>[
    ServiceProvider(
      id: 'arjun-sharma',
      name: 'Arjun Sharma',
      specialization: 'Plumbing specialist',
      rating: 4.9,
      experienceYears: 8,
      isVerified: true,
      isAvailable: true,
      imageUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=320&h=320&q=80',
    ),
    ServiceProvider(
      id: 'neha-verma',
      name: 'Neha Verma',
      specialization: 'Home cleaning expert',
      rating: 4.9,
      experienceYears: 6,
      isVerified: true,
      isAvailable: true,
      imageUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=320&h=320&q=80',
    ),
    ServiceProvider(
      id: 'rohan-kapoor',
      name: 'Rohan Kapoor',
      specialization: 'Electrical technician',
      rating: 4.8,
      experienceYears: 10,
      isVerified: true,
      isAvailable: false,
      imageUrl:
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=320&h=320&q=80',
    ),
    ServiceProvider(
      id: 'meera-joshi',
      name: 'Meera Joshi',
      specialization: 'Painting professional',
      rating: 4.8,
      experienceYears: 7,
      isVerified: true,
      isAvailable: true,
      imageUrl:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=320&h=320&q=80',
    ),
  ];

  static final List<ServiceModel> allServices = _createAllServices();

  static List<ServiceModel> _createAllServices() {
    final servicesByName = <String, ServiceModel>{};

    for (final service in [...topRatedServices, ...popularServices]) {
      final key = '${service.categoryId}-${_slug(service.name)}';
      servicesByName.putIfAbsent(key, () => service);
    }

    for (final category in categories) {
      for (final name in category.subServices) {
        final id = '${category.id}-${_slug(name)}';
        servicesByName.putIfAbsent(
          id,
          () => ServiceModel(
            id: id,
            name: name,
            categoryId: category.id,
            categoryName: category.name,
            rating: 4.6,
            reviewCount: 84,
            startingPrice: 399,
            description:
                'Trusted ${category.name.toLowerCase()} service by '
                'experienced local professionals.',
            imageUrl: category.imageUrl,
          ),
        );
      }
    }

    return List.unmodifiable(servicesByName.values);
  }

  static String _slug(String value) => value
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-|-$'), '');
}
