import 'package:flutter/material.dart';

/// A rubrique (Bourse, Immobilier, Placements, Fiscalité, Assurance...).
class RubriqueCategory {
  final String label;
  final IconData icon;

  const RubriqueCategory({required this.label, required this.icon});
}

/// A single line in the market ticker (signature element of the page,
/// grounded in Le Revenu's identity as a financial media).
class MarketIndex {
  final String label;
  final double value;
  final double changePercent;

  const MarketIndex({
    required this.label,
    required this.value,
    required this.changePercent,
  });

  bool get isPositive => changePercent >= 0;
}
