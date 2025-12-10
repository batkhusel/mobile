import 'package:flutter/material.dart';

class Company {
  final String title;
  final IconData icon;
  final Color color;
  final String description;

  final String founded;
  final String ceo;
  final String products;

  Company({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
    this.founded = '',
    this.ceo = '',
    this.products = '',
  });
}
