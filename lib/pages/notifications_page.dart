import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  final Color primaryTextColor = const Color(0xFF3E3229);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : primaryTextColor;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF4F3F0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(CupertinoIcons.back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Notifications',
          style: GoogleFonts.nunito(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(CupertinoIcons.checkmark_seal_fill, color: const Color(0xFF8BA673).withOpacity(0.8)),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          children: [
            _buildDateHeader('Today', textColor),
            _buildNotificationItem(
              'Salary Received',
              'Your salary of \$4,200.00 has been credited to your account.',
              '10:30 AM',
              CupertinoIcons.money_dollar,
              const Color(0xFFC8E6C9),
              isDark,
              textColor,
              isUnread: true,
            ),
            _buildNotificationItem(
              'Netflix Subscription',
              'Automatic payment of \$15.99 was successful.',
              '09:00 AM',
              CupertinoIcons.play_rectangle_fill,
              const Color(0xFFFFCDD2),
              isDark,
              textColor,
              isUnread: true,
            ),
            const SizedBox(height: 16),
            _buildDateHeader('Yesterday', textColor),
            _buildNotificationItem(
              'New Login',
              'We noticed a new login from an unrecognized device.',
              '08:45 PM',
              CupertinoIcons.exclamationmark_triangle_fill,
              const Color(0xFFFFE4D6),
              isDark,
              textColor,
            ),
            _buildNotificationItem(
              'Transfer Successful',
              'You transferred \$150.00 to Alex.',
              '02:15 PM',
              CupertinoIcons.arrow_right_arrow_left,
              const Color(0xFFE2E8F0),
              isDark,
              textColor,
            ),
            const SizedBox(height: 16),
            _buildDateHeader('Last Week', textColor),
            _buildNotificationItem(
              'Monthly Budget Alert',
              'You have reached 80% of your budget for this month.',
              'May 12',
              CupertinoIcons.chart_pie_fill,
              const Color(0xFFE3F0D3),
              isDark,
              textColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateHeader(String title, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
      child: Text(
        title,
        style: GoogleFonts.nunito(
          fontSize: 18,
          fontWeight: FontWeight.w900,
          color: textColor,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  Widget _buildNotificationItem(String title, String message, String time, IconData icon, Color pastelColor, bool isDark, Color textColor, {bool isUnread = false}) {
    final iconBgColor = isDark ? pastelColor.withOpacity(0.15) : pastelColor;
    final iconColor = isDark ? pastelColor : primaryTextColor.withOpacity(0.8);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: isUnread ? Border.all(color: const Color(0xFFE57373).withOpacity(0.3), width: 1.5) : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: GoogleFonts.nunito(
                          fontSize: 16,
                          fontWeight: isUnread ? FontWeight.w900 : FontWeight.w800,
                          color: textColor,
                        ),
                      ),
                    ),
                    if (isUnread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE57373),
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textColor.withOpacity(0.6),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: GoogleFonts.nunito(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: textColor.withOpacity(0.4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
