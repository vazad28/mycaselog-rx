import 'package:flutter/material.dart';

import '../app_router.gr.dart';

String routeLabel(String routeName) {
  return routeName
      .replaceAll(RegExp(r'Route$', caseSensitive: false), '')
      .toUpperCase();
}

List<NavigationDestination> tabDestinations = [
  /// cases
  NavigationDestination(
    label: routeLabel(CasesRoute.name),
    icon: const Icon(Icons.assignment_outlined),
    selectedIcon: const Icon(Icons.assignment),
  ),

  /// media
  NavigationDestination(
    label: routeLabel(MediaRoute.name),
    icon: const Icon(Icons.photo_outlined),
    selectedIcon: const Icon(Icons.photo),
  ),

  /// charts
  NavigationDestination(
    label: routeLabel(StatsRoute.name),
    icon: const Icon(Icons.insert_chart_outlined),
    selectedIcon: const Icon(Icons.insert_chart),
  ),

  // /// notes
  NavigationDestination(
    label: routeLabel(NotesRoute.name),
    icon: const Icon(Icons.note_alt_outlined),
    selectedIcon: const Icon(Icons.note_alt),
  ),

  /// settings
  NavigationDestination(
    label: routeLabel(SettingsRoute.name),
    icon: const Icon(Icons.settings_outlined),
    selectedIcon: const Icon(Icons.settings),
  ),
];

List<NavigationRailDestination> railDestinations = [
  /// cases
  NavigationRailDestination(
    label: Text(routeLabel(CasesRoute.name)),
    icon: const Icon(Icons.assignment_outlined),
    selectedIcon: const Icon(Icons.assignment),
  ),

  /// media
  NavigationRailDestination(
    label: Text(routeLabel(MediaRoute.name)),
    icon: const Icon(Icons.photo_outlined),
    selectedIcon: const Icon(Icons.photo),
  ),

  /// charts
  NavigationRailDestination(
    label: Text(routeLabel(StatsRoute.name)),
    icon: const Icon(Icons.insert_chart_outlined),
    selectedIcon: const Icon(Icons.insert_chart),
  ),

  // /// notes
  NavigationRailDestination(
    label: Text(routeLabel(NotesRoute.name)),
    icon: const Icon(Icons.note_alt_outlined),
    selectedIcon: const Icon(Icons.note_alt),
  ),

  /// settings
  NavigationRailDestination(
    label: Text(routeLabel(SettingsRoute.name)),
    icon: const Icon(Icons.settings_outlined),
    selectedIcon: const Icon(Icons.settings),
  ),
];
