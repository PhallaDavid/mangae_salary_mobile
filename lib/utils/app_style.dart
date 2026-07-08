import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Global state for language
final ValueNotifier<String> languageNotifier = ValueNotifier('en');

class AppStyle {
  static TextStyle font({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    if (languageNotifier.value == 'km') {
      return GoogleFonts.hanuman(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        letterSpacing: letterSpacing,
        height: height,
      );
    } else {
      return GoogleFonts.nunito(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        letterSpacing: letterSpacing,
        height: height,
      );
    }
  }
}

class AppTranslations {
  static final Map<String, Map<String, String>> _translations = {
    'en': {
      'profile': 'Profile',
      'settings': 'Settings',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'notifications': 'Notifications',
      'security': 'Security',
      'help_support': 'Help & Support',
      'log_out': 'Log Out',
      'home': 'Home',
      'chart': 'Chart',
      'cards': 'Cards',
      'total_balance': 'Total Balance',
      'this_month': 'this month',
      'quick_actions': 'Quick Actions',
      'transfer': 'Transfer',
      'scan': 'Scan',
      'budget': 'Budget',
      'top_up': 'Top Up',
      'recent_transactions': 'Recent Transactions',
      'see_all': 'See All',
      'english': 'English',
      'khmer': 'ខ្មែរ',
      'good_morning': 'Good Morning,',
      'statistics': 'Statistics',
      'expenses_breakdown': 'Expenses Breakdown',
      'weekly_spending': 'Weekly Spending',
      'food': 'Food',
      'transport': 'Transport',
      'shopping': 'Shopping',
      'entertainment': 'Entertainment',
      'bills': 'Bills',
      'my_cards': 'My Cards',
      'freeze_card': 'Freeze Card',
      'change_pin': 'Change PIN',
      'limits': 'Limits',
      'card_details': 'Card Details',
      'virtual_card': 'Virtual Card',
    },
    'km': {
      'profile': 'គណនី',
      'settings': 'ការកំណត់',
      'dark_mode': 'រចនាប័ទ្មងងឹត',
      'language': 'ភាសា',
      'notifications': 'ការជូនដំណឹង',
      'security': 'សុវត្ថិភាព',
      'help_support': 'ជំនួយ',
      'log_out': 'ចាកចេញ',
      'home': 'ទំព័រដើម',
      'chart': 'តារាង',
      'cards': 'កាត',
      'total_balance': 'សមតុល្យសរុប',
      'this_month': 'ខែនេះ',
      'quick_actions': 'សកម្មភាពរហ័ស',
      'transfer': 'ផ្ទេរប្រាក់',
      'scan': 'ស្កេន',
      'budget': 'ថវិកា',
      'top_up': 'បញ្ចូលប្រាក់',
      'recent_transactions': 'ប្រតិបត្តិការថ្មីៗ',
      'see_all': 'មើលទាំងអស់',
      'english': 'English',
      'khmer': 'ខ្មែរ',
      'good_morning': 'អរុណសួស្តី,',
      'statistics': 'ស្ថិតិ',
      'expenses_breakdown': 'ការបែងចែកចំណាយ',
      'weekly_spending': 'ការចំណាយប្រចាំសប្តាហ៍',
      'food': 'អាហារ',
      'transport': 'ការធ្វើដំណើរ',
      'shopping': 'ទិញទំនិញ',
      'entertainment': 'ការកម្សាន្ត',
      'bills': 'វិក័យប័ត្រ',
      'my_cards': 'កាតរបស់ខ្ញុំ',
      'freeze_card': 'បង្កកកាត',
      'change_pin': 'ប្តូរលេខកូដ',
      'limits': 'កំណត់',
      'card_details': 'ព័ត៌មានលម្អិតកាត',
      'virtual_card': 'កាតនិម្មិត',
    }
  };

  static String get(String key) {
    return _translations[languageNotifier.value]?[key] ?? key;
  }
}
