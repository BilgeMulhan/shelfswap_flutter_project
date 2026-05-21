import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shelfswap_flutter_project/utils/app_colors.dart';

void main() {
  group('AppColors Tests', () {
    test('Primary color should be correct', () {
      expect(AppColors.primary, const Color(0xFF1F4FA3));
    });

    test('Secondary color should be correct', () {
      expect(AppColors.secondary, const Color(0xFFEEF3FB));
    });

    test('Danger color should be correct', () {
      expect(AppColors.danger, const Color(0xFFD9534F));
    });

    test('Success color should be correct', () {
      expect(AppColors.success, const Color(0xFF198754));
    });
  });
}
