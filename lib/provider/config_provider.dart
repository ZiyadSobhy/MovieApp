import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConfigProvider extends ChangeNotifier {
  ConfigProvider() {
    loadLanguageFromPrefs();
    loadBoardingFromPrefs();
  }

  String currentLanguage = 'en';
  bool onBoarding = true;

  bool get isEnglish => currentLanguage == 'en';

  Future<void> saveLanguageToPrefs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', currentLanguage);
  }

  Future<void> loadLanguageFromPrefs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? languageString = prefs.getString('language');
    currentLanguage = languageString ?? 'en';
    notifyListeners();
  }

  Future<void> saveBoardingToPrefs(bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onBoarding', value);
    onBoarding = value;
    notifyListeners();
  }

  Future<void> loadBoardingFromPrefs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    onBoarding = prefs.getBool('onBoarding') ?? true;
    notifyListeners();
  }

  void changeLanguageApp(String newLanguage) {
    if (newLanguage == currentLanguage) return;
    currentLanguage = newLanguage;
    saveLanguageToPrefs();
    notifyListeners();
  }
}
