import 'package:flutter/material.dart';

/// Modern color palette for AI Virtual Assistant
/// Inspired by Claude, Notion, and modern productivity tools
class AppColors {
  AppColors._();

  // Primary colors - Teal/Cyan (Intelligence, Trust, Modern)
  static const Color primary = Color(0xFF0891B2); // Cyan-600
  static const Color primaryLight = Color(0xFF06B6D4); // Cyan-500
  static const Color primaryDark = Color(0xFF0E7490); // Cyan-700

  // Secondary/Accent colors - Amber (Warm, Action, Energy)
  static const Color secondary = Color(0xFFF59E0B); // Amber-500
  static const Color secondaryLight = Color(0xFFFBBF24); // Amber-400
  static const Color secondaryDark = Color(0xFFD97706); // Amber-600

  // Background colors - Light mode
  static const Color background = Color(0xFFF8FAFC); // Slate-50
  static const Color surface = Color(0xFFFFFFFF); // White
  static const Color surfaceVariant = Color(0xFFF1F5F9); // Slate-100

  // Background colors - Dark mode
  static const Color backgroundDark = Color(0xFF0F172A); // Slate-900
  static const Color surfaceDark = Color(0xFF1E293B); // Slate-800
  static const Color surfaceVariantDark = Color(0xFF334155); // Slate-700

  // Text colors - Light mode
  static const Color textPrimary = Color(0xFF0F172A); // Slate-900
  static const Color textSecondary = Color(0xFF64748B); // Slate-500
  static const Color textTertiary = Color(0xFF94A3B8); // Slate-400

  // Text colors - Dark mode
  static const Color textPrimaryDark = Color(0xFFF1F5F9); // Slate-100
  static const Color textSecondaryDark = Color(0xFF94A3B8); // Slate-400
  static const Color textTertiaryDark = Color(0xFF64748B); // Slate-500

  // Status colors (same for light and dark)
  static const Color success = Color(0xFF10B981); // Green-500
  static const Color successLight = Color(0xFF34D399); // Green-400
  static const Color successDark = Color(0xFF059669); // Green-600

  static const Color error = Color(0xFFEF4444); // Red-500
  static const Color errorLight = Color(0xFFF87171); // Red-400
  static const Color errorDark = Color(0xFFDC2626); // Red-600

  static const Color warning = Color(0xFFF59E0B); // Amber-500
  static const Color warningLight = Color(0xFFFBBF24); // Amber-400
  static const Color warningDark = Color(0xFFD97706); // Amber-600

  static const Color info = Color(0xFF3B82F6); // Blue-500
  static const Color infoLight = Color(0xFF60A5FA); // Blue-400
  static const Color infoDark = Color(0xFF2563EB); // Blue-600

  // Semantic colors for AI features
  static const Color aiAccent = Color(0xFF8B5CF6); // Purple-500 (AI/ML)
  static const Color chatBubbleUser = Color(0xFFE0F2FE); // Sky-100
  static const Color chatBubbleAI = Color(0xFFF1F5F9); // Slate-100
  static const Color chatBubbleUserDark = Color(0xFF0C4A6E); // Sky-900
  static const Color chatBubbleAIDark = Color(0xFF334155); // Slate-700

  // Border colors
  static const Color border = Color(0xFFE2E8F0); // Slate-200
  static const Color borderDark = Color(0xFF334155); // Slate-700
}
