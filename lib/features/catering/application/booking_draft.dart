import 'package:caterflow_app/features/catering/data/sample_catering_data.dart';
import 'package:caterflow_app/features/catering/domain/catering_models.dart';
import 'package:flutter/foundation.dart';

class BookingDraft extends ChangeNotifier {
  MenuFilter _activeFilter = MenuFilter.all;
  String _selectedEventId = eventCategories.first.id;
  String _selectedPackageId = cateringPackages.first.id;
  final Set<String> _selectedDishIds = {menuDishes.first.id, menuDishes[2].id};
  final Set<String> _selectedServiceIds = {serviceOptions.first.id};
  int _guestCount = 120;
  int _currentStep = 0;

  MenuFilter get activeFilter => _activeFilter;
  String get selectedEventId => _selectedEventId;
  String get selectedPackageId => _selectedPackageId;
  int get guestCount => _guestCount;
  int get currentStep => _currentStep;

  EventCategory get selectedEvent =>
      eventCategories.firstWhere((event) => event.id == _selectedEventId);

  CateringPackage get selectedPackage =>
      cateringPackages.firstWhere((item) => item.id == _selectedPackageId);

  List<MenuDish> get selectedDishes =>
      menuDishes.where((dish) => _selectedDishIds.contains(dish.id)).toList();

  List<ServiceOption> get selectedServices => serviceOptions
      .where((service) => _selectedServiceIds.contains(service.id))
      .toList();

  List<MenuDish> get filteredDishes {
    if (_activeFilter == MenuFilter.all) {
      return menuDishes;
    }
    return menuDishes.where((dish) => dish.filter == _activeFilter).toList();
  }

  List<MenuDish> get chefPickSuggestions {
    final suggestions = _rankChefPicks(
      _activeFilter == MenuFilter.all ? menuDishes : filteredDishes,
    ).where((dish) => !_selectedDishIds.contains(dish.id)).toList();

    if (suggestions.length >= 3 || _activeFilter == MenuFilter.all) {
      return suggestions.take(3).toList();
    }

    final fallbackSuggestions = _rankChefPicks(
      menuDishes
          .where(
            (dish) =>
                !suggestions.contains(dish) &&
                !_selectedDishIds.contains(dish.id),
          )
          .toList(),
    );

    return [...suggestions, ...fallbackSuggestions].take(3).toList();
  }

  int get selectedMenuCount => _selectedDishIds.length;

  double get menuTotal {
    final perGuestTotal = selectedDishes.fold<double>(
      0,
      (sum, dish) => sum + dish.pricePerGuest,
    );
    return perGuestTotal * _guestCount;
  }

  double get servicesTotal => selectedServices.fold<double>(
    0,
    (sum, service) => sum + service.startingFee,
  );

  double get totalEstimate =>
      selectedPackage.basePrice + menuTotal + servicesTotal;

  bool isDishSelected(String dishId) => _selectedDishIds.contains(dishId);

  bool isServiceSelected(String serviceId) =>
      _selectedServiceIds.contains(serviceId);

  void setFilter(MenuFilter filter) {
    if (_activeFilter == filter) {
      return;
    }
    _activeFilter = filter;
    notifyListeners();
  }

  void selectEvent(String eventId) {
    if (_selectedEventId == eventId) {
      return;
    }
    _selectedEventId = eventId;
    notifyListeners();
  }

  void selectPackage(String packageId) {
    if (_selectedPackageId == packageId) {
      return;
    }
    _selectedPackageId = packageId;
    notifyListeners();
  }

  void toggleDish(String dishId) {
    if (_selectedDishIds.contains(dishId)) {
      _selectedDishIds.remove(dishId);
    } else {
      _selectedDishIds.add(dishId);
    }
    notifyListeners();
  }

  List<MenuDish> applyChefPicks() {
    final addedDishes = <MenuDish>[];

    for (final dish in chefPickSuggestions) {
      if (_selectedDishIds.add(dish.id)) {
        addedDishes.add(dish);
      }
    }

    if (addedDishes.isNotEmpty) {
      notifyListeners();
    }

    return addedDishes;
  }

  void setGuestCount(double value) {
    final nextValue = value.round();
    if (_guestCount == nextValue) {
      return;
    }
    _guestCount = nextValue;
    notifyListeners();
  }

  void toggleService(String serviceId) {
    if (_selectedServiceIds.contains(serviceId)) {
      _selectedServiceIds.remove(serviceId);
    } else {
      _selectedServiceIds.add(serviceId);
    }
    notifyListeners();
  }

  void jumpToStep(int step) {
    _currentStep = step.clamp(0, bookingSteps.length - 1);
    notifyListeners();
  }

  void nextStep() {
    if (_currentStep >= bookingSteps.length - 1) {
      return;
    }
    _currentStep += 1;
    notifyListeners();
  }

  void previousStep() {
    if (_currentStep <= 0) {
      return;
    }
    _currentStep -= 1;
    notifyListeners();
  }

  List<MenuDish> _rankChefPicks(List<MenuDish> dishes) {
    final ranked = [...dishes];

    ranked.sort((a, b) {
      final scoreComparison = _chefPickScore(b).compareTo(_chefPickScore(a));
      if (scoreComparison != 0) {
        return scoreComparison;
      }

      return menuDishes.indexOf(a).compareTo(menuDishes.indexOf(b));
    });

    return ranked;
  }

  int _chefPickScore(MenuDish dish) {
    final tags = dish.tags.map((tag) => tag.toLowerCase()).toSet();
    var score = 0;

    if (tags.contains('chef pick')) score += 5;
    if (tags.contains('signature')) score += 4;
    if (tags.contains('premium')) score += 4;
    if (tags.contains('event favorite')) score += 3;
    if (tags.contains('popular')) score += 3;
    if (tags.contains('luxury')) score += 3;
    if (tags.contains('festive')) score += 2;
    if (tags.contains('celebration')) score += 2;
    if (tags.contains('sharing')) score += 1;

    if (_selectedEventId == 'wedding') {
      if (tags.contains('premium')) score += 3;
      if (tags.contains('signature')) score += 3;
      if (tags.contains('dessert')) score += 2;
      if (tags.contains('festive')) score += 2;
      if (tags.contains('luxury')) score += 2;
    } else if (_selectedEventId == 'corporate') {
      if (tags.contains('healthy')) score += 3;
      if (tags.contains('light')) score += 2;
      if (tags.contains('protein rich')) score += 2;
      if (tags.contains('main')) score += 1;
    } else if (_selectedEventId == 'birthday') {
      if (tags.contains('dessert')) score += 3;
      if (tags.contains('bites')) score += 3;
      if (tags.contains('sharing')) score += 2;
      if (tags.contains('street style')) score += 2;
      if (tags.contains('live counter')) score += 2;
    }

    return score;
  }
}
