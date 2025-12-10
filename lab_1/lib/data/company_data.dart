import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/company.dart';

final List<Company> companies = [
  Company(
    title: "Apple",
    icon: FontAwesomeIcons.apple,
    color: const Color.fromARGB(179, 199, 186, 186),
    description:
        "Apple Inc. is an American multinational technology company headquartered in Cupertino, California. It designs and sells consumer electronics, computer software, and online services.",
    founded: "1976",
    ceo: "Tim Cook",
    products: "iPhone, Mac, iPad, Watch",
  ),
  Company(
    title: "Google",
    icon: FontAwesomeIcons.google,
    color: Colors.green,
    description:
        "Google LLC is an American multinational technology company that specializes in Internet-related services and products.",
    founded: "1998",
    ceo: "Sundar Pichai",
    products: "Search, Android, YouTube, Ads",
  ),
];
