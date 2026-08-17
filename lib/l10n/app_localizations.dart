import 'package:flutter/material.dart';

/// Lightweight, codegen-free i18n supporting English, French and Arabic.
/// Arabic automatically flips layout direction via the Directionality wrapper
/// applied in [StokrafiApp].
class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const supported = [Locale('en'), Locale('fr'), Locale('ar')];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    DefaultMaterialLocalizations.delegate,
    DefaultWidgetsLocalizations.delegate,
  ];

  static AppLocalizations of(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations)!;

  static final Map<String, Map<String, String>> _strings = {
    'en': {
      'appTitle': 'Stokrafi',
      'tagline': 'Inventory, simply done.',
      'login': 'Log in',
      'register': 'Create your business',
      'email': 'Email',
      'password': 'Password',
      'name': 'Full name',
      'firstName': 'First name',
      'lastName': 'Last name',
      'businessName': 'Business name',
      'businessType': 'Business type',
      'dashboard': 'Dashboard',
      'products': 'Products',
      'stock': 'Stock',
      'reports': 'Reports',
      'workers': 'Workers',
      'chat': 'Chat',
      'settings': 'Settings',
      'logout': 'Log out',
      'theme': 'Theme',
      'language': 'Language',
      'light': 'Light',
      'dark': 'Dark',
      'system': 'System',
      'continue': 'Continue',
      'managerSignup': 'You are creating the manager (owner) account.',
      'lowStock': 'Low stock',
      'totalProducts': 'Products',
      'stockValue': 'Stock value',
      'today': 'Today',
      'noData': 'Nothing here yet.',
    },
    'fr': {
      'appTitle': 'Stokrafi',
      'tagline': 'L\'inventaire, simplement.',
      'login': 'Se connecter',
      'register': 'Créer votre entreprise',
      'email': 'E-mail',
      'password': 'Mot de passe',
      'name': 'Nom complet',
      'firstName': 'Prénom',
      'lastName': 'Nom',
      'businessName': 'Nom de l\'entreprise',
      'businessType': 'Type d\'entreprise',
      'dashboard': 'Tableau de bord',
      'products': 'Produits',
      'stock': 'Stock',
      'reports': 'Rapports',
      'workers': 'Employés',
      'chat': 'Messagerie',
      'settings': 'Paramètres',
      'logout': 'Déconnexion',
      'theme': 'Thème',
      'language': 'Langue',
      'light': 'Clair',
      'dark': 'Sombre',
      'system': 'Système',
      'continue': 'Continuer',
      'managerSignup': 'Vous créez le compte gérant (propriétaire).',
      'lowStock': 'Stock faible',
      'totalProducts': 'Produits',
      'stockValue': 'Valeur du stock',
      'today': 'Aujourd\'hui',
      'noData': 'Rien à afficher pour le moment.',
    },
    'ar': {
      'appTitle': 'ستوكرافي',
      'tagline': 'المخزون ببساطة.',
      'login': 'تسجيل الدخول',
      'register': 'أنشئ متجرك',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'name': 'الاسم الكامل',
      'firstName': 'الاسم الأول',
      'lastName': 'اسم العائلة',
      'businessName': 'اسم العمل',
      'businessType': 'نوع العمل',
      'dashboard': 'لوحة التحكم',
      'products': 'المنتجات',
      'stock': 'المخزون',
      'reports': 'التقارير',
      'workers': 'الموظفون',
      'chat': 'المحادثة',
      'settings': 'الإعدادات',
      'logout': 'تسجيل الخروج',
      'theme': 'السمة',
      'language': 'اللغة',
      'light': 'فاتح',
      'dark': 'داكن',
      'system': 'النظام',
      'continue': 'متابعة',
      'managerSignup': 'أنت تنشئ حساب المدير (المالك).',
      'lowStock': 'مخزون منخفض',
      'totalProducts': 'المنتجات',
      'stockValue': 'قيمة المخزون',
      'today': 'اليوم',
      'noData': 'لا يوجد شيء بعد.',
    },
  };

  String text(String key) =>
      _strings[locale.languageCode]?[key] ?? _strings['en']![key] ?? key;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supported.any((l) => l.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(covariant _AppLocalizationsDelegate old) => false;
}
