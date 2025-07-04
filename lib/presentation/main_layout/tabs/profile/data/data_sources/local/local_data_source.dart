import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageManager {
  static const String watchListKey = 'watch_list';
  static const String historyListKey = 'history_list';

  static Future<void> saveWatchList(List<int> watchList) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> stringList = watchList.map((e) => e.toString()).toList();
    await prefs.setStringList(watchListKey, stringList);
  }

  static Future<List<int>> getWatchList() async {
    final prefs = await SharedPreferences.getInstance();
    final stringList = prefs.getStringList(watchListKey) ?? [];
    return stringList.map((e) => int.tryParse(e) ?? 0).where((e) => e != 0).toList();
  }

  static Future<void> saveHistoryList(List<int> historyList) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> stringList = historyList.map((e) => e.toString()).toList();
    await prefs.setStringList(historyListKey, stringList);
  }
  static Future<List<int>> getHistoryList() async {
    final prefs = await SharedPreferences.getInstance();
    final stringList = prefs.getStringList(historyListKey) ?? [];
    return stringList.map((e) => int.tryParse(e) ?? 0).where((e) => e != 0).toList();
  }
}
