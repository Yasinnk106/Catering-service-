import 'package:flutter/material.dart';

enum MenuFilter { all, veg, nonVeg, vegan }

extension MenuFilterLabel on MenuFilter {
  String get label {
    switch (this) {
      case MenuFilter.all:
        return 'All';
      case MenuFilter.veg:
        return 'Veg';
      case MenuFilter.nonVeg:
        return 'Non-Veg';
      case MenuFilter.vegan:
        return 'Vegan';
    }
  }
}

class EventCategory {
  const EventCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.icon,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final IconData icon;
  final Color accentColor;
}

class CateringPackage {
  const CateringPackage({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.guestRange,
    required this.basePrice,
    required this.imageUrl,
    required this.highlights,
  });

  final String id;
  final String title;
  final String subtitle;
  final String guestRange;
  final double basePrice;
  final String imageUrl;
  final List<String> highlights;
}

class MenuDish {
  const MenuDish({
    required this.id,
    required this.title,
    required this.description,
    required this.pricePerGuest,
    required this.imageUrl,
    required this.filter,
    required this.tags,
  });

  final String id;
  final String title;
  final String description;
  final double pricePerGuest;
  final String imageUrl;
  final MenuFilter filter;
  final List<String> tags;
}

class ServiceOption {
  const ServiceOption({
    required this.id,
    required this.title,
    required this.description,
    required this.startingFee,
    required this.icon,
  });

  final String id;
  final String title;
  final String description;
  final double startingFee;
  final IconData icon;
}

class BookingStep {
  const BookingStep({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;
}
