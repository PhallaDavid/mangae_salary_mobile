import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../utils/app_style.dart';
import '../widgets/liquid_glass_card.dart';

class CardsPage extends StatelessWidget {
  const CardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: languageNotifier,
      builder: (context, lang, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final textColor = isDark ? Colors.white : const Color(0xFF3E3229);

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTranslations.get('my_cards'),
                    style: AppStyle.font(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: textColor,
                      letterSpacing: -1.0,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Credit Card
                  _buildCreditCard(isDark),
                  
                  const SizedBox(height: 32),
                  
                  // Card Actions
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildCardAction(CupertinoIcons.snow, AppTranslations.get('freeze_card'), const Color(0xFFE2E8F0), isDark, textColor),
                      _buildCardAction(CupertinoIcons.lock_rotation, AppTranslations.get('change_pin'), const Color(0xFFFFE4D6), isDark, textColor),
                      _buildCardAction(CupertinoIcons.slider_horizontal_3, AppTranslations.get('limits'), const Color(0xFFE3F0D3), isDark, textColor),
                      _buildCardAction(CupertinoIcons.info_circle, AppTranslations.get('card_details'), const Color(0xFFF3E8FF), isDark, textColor),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Virtual Card Widget
                  LiquidGlassCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF4A3424),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(CupertinoIcons.creditcard, color: Colors.white),
                              ),
                              const SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppTranslations.get('virtual_card'),
                                    style: AppStyle.font(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: textColor,
                                    ),
                                  ),
                                  Text(
                                    'Ready to use online',
                                    style: AppStyle.font(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: textColor.withOpacity(0.5),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Icon(CupertinoIcons.chevron_right, color: textColor.withOpacity(0.3), size: 20),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 100), // Bottom padding for navbar
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCreditCard(bool isDark) {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF333333),
            Color(0xFF1E1E1E),
            Color(0xFF000000),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(CupertinoIcons.wifi, color: Colors.white, size: 28),
              Text(
                'VISA',
                style: AppStyle.font(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
          Text(
            '**** **** **** 4281',
            style: AppStyle.font(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 4,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Card Holder',
                    style: AppStyle.font(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withOpacity(0.5),
                    ),
                  ),
                  Text(
                    'JOHN DOE',
                    style: AppStyle.font(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Expires',
                    style: AppStyle.font(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withOpacity(0.5),
                    ),
                  ),
                  Text(
                    '12/28',
                    style: AppStyle.font(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardAction(IconData icon, String label, Color pastelColor, bool isDark, Color textColor) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2C2C2C) : pastelColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(icon, color: isDark ? pastelColor : const Color(0xFF3E3229), size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: AppStyle.font(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
      ],
    );
  }
}
