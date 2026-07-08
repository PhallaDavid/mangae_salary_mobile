import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/liquid_glass_card.dart';
import '../utils/app_style.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  final Color primaryTextColor = const Color(0xFF3E3229);
  final Color backgroundColor = const Color(0xFFF4F3F0);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: languageNotifier,
      builder: (context, lang, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final currentBgColor = isDark ? const Color(0xFF1E1E1E) : backgroundColor;
        final currentTextColor = isDark ? Colors.white : primaryTextColor;

        return Scaffold(
          backgroundColor: currentBgColor,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Custom Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppTranslations.get('good_morning'),
                        style: AppStyle.font(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: currentTextColor.withOpacity(0.6),
                        ),
                      ),
                      Text(
                        'John Doe 👋',
                        style: AppStyle.font(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: currentTextColor,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      image: const DecorationImage(
                        image: NetworkImage('https://ui-avatars.com/api/?name=John+Doe&background=4A3424&color=fff&size=150'),
                        fit: BoxFit.cover,
                      )
                    ),
                  )
                ],
              ),
              const SizedBox(height: 32),

              // Main Balance Card using Liquid Glass styling
              ClipRRect(
                borderRadius: BorderRadius.circular(36),
                child: Stack(
                  children: [
                  // Background blob for the glass effect
                  Positioned(
                    top: -20,
                    right: -20,
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFB471),
                        borderRadius: BorderRadius.circular(75),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -30,
                    left: -20,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: const Color(0xFF8BA673),
                        borderRadius: BorderRadius.circular(60),
                      ),
                    ),
                  ),
                  
                  // The Card
                  LiquidGlassCard(
                    borderRadius: 36,
                    blurSigma: 16,
                    child: Container(
                      padding: const EdgeInsets.all(28.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
                        borderRadius: BorderRadius.circular(36),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppTranslations.get('total_balance'),
                                style: AppStyle.font(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: primaryTextColor.withOpacity(0.8),
                                ),
                              ),
                              Icon(
                                CupertinoIcons.ellipsis,
                                color: primaryTextColor.withOpacity(0.8),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            '\$24,562.00',
                            style: AppStyle.font(
                              fontSize: 42,
                              fontWeight: FontWeight.w900,
                              color: primaryTextColor,
                              letterSpacing: -1.0,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.6),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(CupertinoIcons.arrow_up_right, color: Color(0xFF6B9F51), size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      '+\$2,400',
                                      style: AppStyle.font(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w900,
                                        color: const Color(0xFF6B9F51),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                AppTranslations.get('this_month'),
                                style: AppStyle.font(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: primaryTextColor.withOpacity(0.6),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              ),
              const SizedBox(height: 36),

              // Quick Actions
              Text(
                AppTranslations.get('quick_actions'),
                style: AppStyle.font(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: currentTextColor,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildActionIcon(CupertinoIcons.arrow_right_arrow_left, AppTranslations.get('transfer'), const Color(0xFFE2E8F0), isDark, currentTextColor),
                  _buildActionIcon(CupertinoIcons.qrcode_viewfinder, AppTranslations.get('scan'), const Color(0xFFFFE4D6), isDark, currentTextColor),
                  _buildActionIcon(CupertinoIcons.chart_pie, AppTranslations.get('budget'), const Color(0xFFE3F0D3), isDark, currentTextColor),
                  _buildActionIcon(CupertinoIcons.add, AppTranslations.get('top_up'), const Color(0xFFF3E8FF), isDark, currentTextColor),
                ],
              ),
              
              const SizedBox(height: 36),
              
              // Recent Transactions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppTranslations.get('recent_transactions'),
                    style: AppStyle.font(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: currentTextColor,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    AppTranslations.get('see_all'),
                    style: AppStyle.font(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFFE57373),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTransaction('Netflix Subscription', 'Entertainment', '-\$15.99', CupertinoIcons.play_rectangle_fill, const Color(0xFFFFCDD2), isDark, currentTextColor),
              _buildTransaction('Salary Deposit', 'Income', '+\$4,200.00', CupertinoIcons.money_dollar, const Color(0xFFC8E6C9), isDark, currentTextColor, isPositive: true),
              _buildTransaction('Coffee Shop', 'Food & Drink', '-\$5.40', Icons.local_cafe, const Color(0xFFD7CCC8), isDark, currentTextColor),
            ],
          ),
        ),
      ),
    );
      },
    );
  }

  Widget _buildActionIcon(IconData icon, String label, Color pastelColor, bool isDark, Color textColor) {
    final bgColor = isDark ? pastelColor.withOpacity(0.15) : pastelColor;
    final iconColor = isDark ? pastelColor : primaryTextColor;

    return Column(
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Icon(icon, color: iconColor, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: AppStyle.font(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
      ],
    );
  }

  Widget _buildTransaction(String title, String subtitle, String amount, IconData icon, Color pastelColor, bool isDark, Color textColor, {bool isPositive = false}) {
    final iconBgColor = isDark ? pastelColor.withOpacity(0.15) : pastelColor;
    final iconColor = isDark ? pastelColor : primaryTextColor.withOpacity(0.8);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppStyle.font(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                Text(
                  subtitle,
                  style: AppStyle.font(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textColor.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: AppStyle.font(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: isPositive ? const Color(0xFF6B9F51) : textColor,
            ),
          ),
        ],
      ),
    );
  }
}
