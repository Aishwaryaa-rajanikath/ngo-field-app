import 'package:flutter/material.dart';

class AppColors {
  // Primary palette - Mint/Teal gradient
  static const Color primary = Color(0xFF00BFA5); // Teal
  static const Color primaryLight = Color(0xFF64FFDA); // Light mint
  static const Color primaryDark = Color(0xFF00695C); // Dark teal
  
  // Secondary palette - Soft greens
  static const Color secondary = Color(0xFF81C784); // Soft green
  static const Color secondaryLight = Color(0xFFB2DFDB); // Very light mint
  static const Color accent = Color(0xFF4CAF50); // Green accent
  
  // Neutral palette
  static const Color background = Color(0xFFF8FFFE); // Off-white with mint tint
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F8F6); // Light mint surface
  
  // Text colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textHint = Color(0xFF999999);
  
  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE57373);
  static const Color info = Color(0xFF29B6F6);
  
  // Card and elevation
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFE0E0E0);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF00BFA5), Color(0xFF64FFDA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF8FFFE)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}