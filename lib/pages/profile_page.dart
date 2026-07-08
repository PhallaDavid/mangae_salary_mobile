import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import '../widgets/liquid_glass_card.dart';
import 'edit_profile_page.dart';
import 'notifications_page.dart';
import '../utils/app_style.dart';
import 'welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final Color primaryTextColor = const Color(0xFF3E3229);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: languageNotifier,
      builder: (context, lang, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final textColor = isDark ? Colors.white : primaryTextColor;

        return Scaffold(
      backgroundColor: Colors.transparent, // Handled by MainNavigation's IndexedStack if needed, but it's extendBody
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                AppTranslations.get('profile'),
                style: AppStyle.font(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 24),
              
              // Profile Card
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const EditProfilePage()),
                  );
                },
                child: LiquidGlassCard(
                  child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          image: const DecorationImage(
                            image: NetworkImage('https://ui-avatars.com/api/?name=John+Doe&background=4A3424&color=fff&size=150'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'John Doe',
                              style: AppStyle.font(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: isDark ? Colors.white : primaryTextColor,
                              ),
                            ),
                            Text(
                              'john.doe@example.com',
                              style: AppStyle.font(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: (isDark ? Colors.white : primaryTextColor).withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Settings Title
              Text(
                AppTranslations.get('settings'),
                style: AppStyle.font(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 16),
              
              // Dark Mode Toggle
              Container(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF424242) : const Color(0xFFF4F3F0),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isDark ? CupertinoIcons.moon_stars_fill : CupertinoIcons.sun_max_fill,
                            color: textColor,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          AppTranslations.get('dark_mode'),
                          style: AppStyle.font(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                    ValueListenableBuilder<ThemeMode>(
                      valueListenable: themeNotifier,
                      builder: (_, ThemeMode currentMode, __) {
                        bool isSystemDark = MediaQuery.of(context).platformBrightness == Brightness.dark;
                        bool isActuallyDark = currentMode == ThemeMode.system ? isSystemDark : currentMode == ThemeMode.dark;
                        return CupertinoSwitch(
                          value: isActuallyDark,
                          activeColor: const Color(0xFFE57373),
                          onChanged: (value) {
                            themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Language Toggle
              GestureDetector(
                onTap: () {
                  showCupertinoModalPopup(
                    context: context,
                    builder: (BuildContext context) => CupertinoActionSheet(
                      title: Text(
                        AppTranslations.get('language'),
                        style: AppStyle.font(fontSize: 14),
                      ),
                      actions: <CupertinoActionSheetAction>[
                        CupertinoActionSheetAction(
                          onPressed: () {
                            languageNotifier.value = 'en';
                            Navigator.pop(context);
                          },
                          child: Text('English', style: AppStyle.font(color: CupertinoColors.activeBlue)),
                        ),
                        CupertinoActionSheetAction(
                          onPressed: () {
                            languageNotifier.value = 'km';
                            Navigator.pop(context);
                          },
                          child: Text('ខ្មែរ', style: AppStyle.font(color: CupertinoColors.activeBlue)),
                        ),
                      ],
                      cancelButton: CupertinoActionSheetAction(
                        isDefaultAction: true,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          languageNotifier.value == 'km' ? 'បោះបង់' : 'Cancel', 
                          style: AppStyle.font(color: CupertinoColors.activeBlue, fontWeight: FontWeight.w700)
                        ),
                      ),
                    ),
                  );
                },
                behavior: HitTestBehavior.opaque,
                child: Container(
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF424242) : const Color(0xFFF4F3F0),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              CupertinoIcons.globe,
                              color: textColor,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            AppTranslations.get('language'),
                            style: AppStyle.font(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            languageNotifier.value == 'km' ? 'ខ្មែរ' : 'English',
                            style: AppStyle.font(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: textColor.withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Icon(CupertinoIcons.chevron_down, color: textColor.withOpacity(0.5), size: 16),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Other Settings Placeholders
              _buildSettingItem(
                AppTranslations.get('notifications'), 
                CupertinoIcons.bell_fill, 
                isDark, 
                textColor,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NotificationsPage()),
                  );
                },
              ),
              const SizedBox(height: 16),
              _buildSettingItem(AppTranslations.get('security'), CupertinoIcons.lock_fill, isDark, textColor),
              const SizedBox(height: 16),
              _buildSettingItem(AppTranslations.get('help_support'), CupertinoIcons.question_circle_fill, isDark, textColor),
              
              const SizedBox(height: 48),
              
              // Logout Button
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const WelcomePage()),
                    (Route<dynamic> route) => false,
                  );
                },
                child: Center(
                  child: Text(
                    AppTranslations.get('log_out'),
                    style: AppStyle.font(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFFE57373),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 100), // spacing for bottom nav
            ],
          ),
        ),
      ),
    );
      },
    );
  }

  Widget _buildSettingItem(String title, IconData icon, bool isDark, Color textColor, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF424242) : const Color(0xFFF4F3F0),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: textColor,
                  size: 20,
                ),
              ),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: AppStyle.font(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
            ],
          ),
          Icon(CupertinoIcons.chevron_right, color: textColor.withOpacity(0.3), size: 20),
        ],
      ),
    ));
  }
}
