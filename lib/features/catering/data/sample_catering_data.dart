import 'package:caterflow_app/app/theme/app_theme.dart';
import 'package:caterflow_app/features/catering/domain/catering_models.dart';
import 'package:flutter/material.dart';

const eventCategories = [
  EventCategory(
    id: 'wedding',
    title: 'Wedding',
    subtitle: 'Elegant plated dinners and curated tasting menus.',
    imageUrl:
        'https://images.unsplash.com/photo-1519225421980-715cb0215aed?auto=format&fit=crop&w=1200&q=80',
    icon: Icons.favorite_rounded,
    accentColor: AppPalette.terracotta,
  ),
  EventCategory(
    id: 'corporate',
    title: 'Corporate',
    subtitle: 'Polished service for launches, boardrooms, and offices.',
    imageUrl:
        'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80',
    icon: Icons.apartment_rounded,
    accentColor: AppPalette.olive,
  ),
  EventCategory(
    id: 'birthday',
    title: 'Birthday',
    subtitle: 'Playful grazing tables, desserts, and live counters.',
    imageUrl:
        'https://images.unsplash.com/photo-1464349095431-e9a21285b5f3?auto=format&fit=crop&w=1200&q=80',
    icon: Icons.celebration_rounded,
    accentColor: AppPalette.orange,
  ),
];

const cateringPackages = [
  CateringPackage(
    id: 'signature-feast',
    title: 'Signature Feast',
    subtitle: 'Designed for memorable wedding receptions and intimate galas.',
    guestRange: '80-250 guests',
    basePrice: 65000,
    imageUrl:
        'https://images.unsplash.com/photo-1528605248644-14dd04022da1?auto=format&fit=crop&w=1200&q=80',
    highlights: ['Chef-led service', 'Tablescape styling', 'Dessert studio'],
  ),
  CateringPackage(
    id: 'boardroom-lunch',
    title: 'Boardroom Lunch',
    subtitle: 'Refined menus with quick setup for executive gatherings.',
    guestRange: '25-120 guests',
    basePrice: 32000,
    imageUrl:
        'https://images.unsplash.com/photo-1559339352-11d035aa65de?auto=format&fit=crop&w=1200&q=80',
    highlights: ['Express service', 'Branded setup', 'Healthy options'],
  ),
  CateringPackage(
    id: 'garden-party',
    title: 'Garden Party',
    subtitle: 'Bright brunches and celebratory birthday catering experiences.',
    guestRange: '40-180 guests',
    basePrice: 42000,
    imageUrl:
        'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?auto=format&fit=crop&w=1200&q=80',
    highlights: ['Live stations', 'Floral desserts', 'Family-style layout'],
  ),
];

const menuDishes = [
  MenuDish(
    id: 'paneer-skewers',
    title: 'Saffron Paneer Skewers',
    description: 'Charred cottage cheese, apricot glaze, and pickled onions.',
    pricePerGuest: 220,
    imageUrl:
        'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.veg,
    tags: ['Starter', 'Signature', 'Gluten Free'],
  ),
  MenuDish(
    id: 'celebration-grazing-board',
    title: 'Celebration Grazing Board',
    description:
        'Artisan cheese, roasted vegetables, fruit, dips, and crisp toasts for sharing.',
    pricePerGuest: 240,
    imageUrl:
        'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.veg,
    tags: ['Starter', 'Sharing', 'Event Favorite'],
  ),
  MenuDish(
    id: 'truffle-corn-tartlets',
    title: 'Truffle Corn Tartlets',
    description:
        'Flaky pastry tartlets with sweet corn mousse, parmesan snow, and truffle oil.',
    pricePerGuest: 230,
    imageUrl:
        'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.veg,
    tags: ['Canape', 'Premium', 'Starter'],
  ),
  MenuDish(
    id: 'mushroom-risotto',
    title: 'Wild Mushroom Risotto',
    description: 'Creamy parmesan risotto finished with truffle herb oil.',
    pricePerGuest: 260,
    imageUrl:
        'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.veg,
    tags: ['Main', 'Comfort', 'Chef Pick'],
  ),
  MenuDish(
    id: 'spinach-cannelloni',
    title: 'Spinach Ricotta Cannelloni',
    description:
        'Baked pasta rolls with parmesan cream, garlic tomato sauce, and basil.',
    pricePerGuest: 280,
    imageUrl:
        'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.veg,
    tags: ['Main', 'Baked', 'Chef Pick'],
  ),
  MenuDish(
    id: 'saffron-veg-biryani',
    title: 'Saffron Vegetable Biryani',
    description:
        'Fragrant basmati rice with roasted vegetables, mint, cashews, and saffron milk.',
    pricePerGuest: 295,
    imageUrl:
        'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.veg,
    tags: ['Main', 'Festive', 'Popular'],
  ),
  MenuDish(
    id: 'smoked-chicken',
    title: 'Smoked Herb Chicken',
    description: 'Slow roasted chicken with citrus jus and charred vegetables.',
    pricePerGuest: 320,
    imageUrl:
        'https://images.unsplash.com/photo-1529692236671-f1dc01f55b6c?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.nonVeg,
    tags: ['Main', 'Popular', 'Protein Rich'],
  ),
  MenuDish(
    id: 'butter-chicken-sliders',
    title: 'Butter Chicken Sliders',
    description:
        'Mini brioche sliders with tandoori chicken, mint slaw, and makhani glaze.',
    pricePerGuest: 290,
    imageUrl:
        'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.nonVeg,
    tags: ['Live Counter', 'Popular', 'Bites'],
  ),
  MenuDish(
    id: 'charcoal-chicken-satay',
    title: 'Charcoal Chicken Satay',
    description:
        'Skewered chicken with peanut-lime glaze, cucumber relish, and smoked sesame.',
    pricePerGuest: 300,
    imageUrl:
        'https://images.unsplash.com/photo-1527477396000-e27163b481c2?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.nonVeg,
    tags: ['Starter', 'Grill', 'Crowd Favorite'],
  ),
  MenuDish(
    id: 'miso-glazed-salmon',
    title: 'Miso Glazed Salmon',
    description: 'Seared salmon with sesame greens and ginger soy reduction.',
    pricePerGuest: 360,
    imageUrl:
        'https://images.unsplash.com/photo-1467003909585-2f8a72700288?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.nonVeg,
    tags: ['Premium', 'Main', 'Ocean Fresh'],
  ),
  MenuDish(
    id: 'citrus-pepper-prawns',
    title: 'Citrus Pepper Prawns',
    description:
        'Butter-seared prawns with lemon pepper glaze and charred scallions.',
    pricePerGuest: 340,
    imageUrl:
        'https://images.unsplash.com/photo-1562967914-608f82629710?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.nonVeg,
    tags: ['Seafood', 'Premium', 'Starter'],
  ),
  MenuDish(
    id: 'slow-braised-lamb',
    title: 'Slow Braised Lamb Kofta',
    description:
        'Spiced lamb with smoked yogurt, saffron onions, and warm flatbread.',
    pricePerGuest: 370,
    imageUrl:
        'https://images.unsplash.com/photo-1525351484163-7529414344d8?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.nonVeg,
    tags: ['Main', 'Evening Service', 'Rich'],
  ),
  MenuDish(
    id: 'tandoori-seabass',
    title: 'Tandoori Seabass Fillet',
    description:
        'Delicate seabass with saffron yogurt marinade, burnt lemon, and herb salad.',
    pricePerGuest: 390,
    imageUrl:
        'https://images.unsplash.com/photo-1610057099443-fde8c4d50f91?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.nonVeg,
    tags: ['Seafood', 'Luxury', 'Main'],
  ),
  MenuDish(
    id: 'vegan-kebabs',
    title: 'Harissa Cauliflower Bites',
    description: 'Fire-roasted cauliflower with tahini and herb dust.',
    pricePerGuest: 210,
    imageUrl:
        'https://images.unsplash.com/photo-1547592180-85f173990554?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.vegan,
    tags: ['Vegan', 'Starter', 'Light'],
  ),
  MenuDish(
    id: 'mediterranean-mezze',
    title: 'Mediterranean Mezze Platter',
    description:
        'Hummus, muhammara, marinated vegetables, olives, and toasted pita crisps.',
    pricePerGuest: 230,
    imageUrl:
        'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.vegan,
    tags: ['Sharing', 'Cold Station', 'Vegan'],
  ),
  MenuDish(
    id: 'jackfruit-bao-buns',
    title: 'Jackfruit Bao Buns',
    description:
        'Soft steamed bao with sticky jackfruit, pickled cucumber, and chili sesame.',
    pricePerGuest: 245,
    imageUrl:
        'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.vegan,
    tags: ['Street Style', 'Starter', 'Vegan'],
  ),
  MenuDish(
    id: 'charred-broccoli-bowl',
    title: 'Charred Broccoli Tahini Bowl',
    description:
        'Freekeh, almonds, dates, citrus herbs, and creamy tahini dressing.',
    pricePerGuest: 250,
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.vegan,
    tags: ['Healthy', 'Main', 'Plant Powered'],
  ),
  MenuDish(
    id: 'mango-chili-salad',
    title: 'Mango Chili Herb Salad',
    description:
        'Fresh mango, greens, toasted peanuts, herbs, and a bright chili-lime dressing.',
    pricePerGuest: 220,
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.vegan,
    tags: ['Cold Station', 'Fresh', 'Vegan'],
  ),
  MenuDish(
    id: 'coconut-pannacotta',
    title: 'Coconut Panna Cotta',
    description: 'Silky coconut cream with roasted pineapple and basil sugar.',
    pricePerGuest: 180,
    imageUrl:
        'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.vegan,
    tags: ['Dessert', 'Vegan', 'Seasonal'],
  ),
  MenuDish(
    id: 'dark-chocolate-mousse',
    title: 'Dark Chocolate Orange Mousse',
    description:
        'Velvety plant-based mousse finished with candied orange and cacao nibs.',
    pricePerGuest: 190,
    imageUrl:
        'https://images.unsplash.com/photo-1515003197210-e0cd71810b5f?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.vegan,
    tags: ['Dessert', 'Premium', 'Vegan'],
  ),
  MenuDish(
    id: 'rose-pistachio-kulfi',
    title: 'Rose Pistachio Kulfi Bar',
    description:
        'Frozen milk kulfi with pistachio praline, dried rose, and saffron threads.',
    pricePerGuest: 195,
    imageUrl:
        'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=1800&q=92',
    filter: MenuFilter.veg,
    tags: ['Dessert', 'Signature', 'Celebration'],
  ),
];

const serviceOptions = [
  ServiceOption(
    id: 'staff-service',
    title: 'Service Staff',
    description: 'Uniformed servers for plated or buffet dining.',
    startingFee: 8500,
    icon: Icons.room_service_rounded,
  ),
  ServiceOption(
    id: 'equipment-rental',
    title: 'Equipment Rental',
    description: 'Tables, warmers, cutlery, linen, and serving stations.',
    startingFee: 12000,
    icon: Icons.table_restaurant_rounded,
  ),
  ServiceOption(
    id: 'event-coordinator',
    title: 'Event Coordinator',
    description: 'A dedicated lead for venue setup and day-of flow.',
    startingFee: 6000,
    icon: Icons.event_available_rounded,
  ),
  ServiceOption(
    id: 'cleanup-crew',
    title: 'Cleanup Crew',
    description: 'Post-event reset, table clearing, and venue wrap-up.',
    startingFee: 5000,
    icon: Icons.cleaning_services_rounded,
  ),
];

const bookingSteps = [
  BookingStep(
    title: 'Event details',
    subtitle: 'Occasion, guests, package',
    icon: Icons.auto_awesome_mosaic_rounded,
  ),
  BookingStep(
    title: 'Menu',
    subtitle: 'Curate dishes',
    icon: Icons.restaurant_menu_rounded,
  ),
  BookingStep(
    title: 'Services',
    subtitle: 'Staff and equipment',
    icon: Icons.design_services_rounded,
  ),
  BookingStep(
    title: 'Review',
    subtitle: 'Confirm details',
    icon: Icons.receipt_long_rounded,
  ),
];
