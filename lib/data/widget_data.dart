import 'package:flutter/material.dart';

class WidgetDemo {
  final String name;
  final String widgetType;
  final String bankingUseCase;
  final String category;
  final IconData icon;
  final Widget Function() builder;

  const WidgetDemo({
    required this.name,
    required this.widgetType,
    required this.bankingUseCase,
    required this.category,
    required this.icon,
    required this.builder,
  });
}

class WidgetCategory {
  final String name;
  final IconData icon;
  final List<WidgetDemo> demos;

  const WidgetCategory({
    required this.name,
    required this.icon,
    required this.demos,
  });
}
