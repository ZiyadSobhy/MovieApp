import 'package:shared_preferences/shared_preferences.dart';

import '../assets_manger/assets_manger.dart';

class ConstantManager {
  static List<String> imagesOfBrowse = [
    AssetsManger.browse1,
    AssetsManger.joker,
    AssetsManger.joker,
    AssetsManger.browse1,
    AssetsManger.browse1,
    AssetsManger.browse1,
    AssetsManger.browse1,
    AssetsManger.browse1,
  ];
  static int avatarId = 1;
  static List<int> watchList = [];
  static List<int> historyList = [];

  static Future<void> saveWatchList() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = watchList.map((e) => e.toString()).toList();
    await prefs.setStringList('watch_list', ids);
  }

  static Future<void> loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList('watch_list');
    if (ids != null) {
      watchList = ids.map(int.parse).toList();
    }
  }

  static Future<void> saveHistoryList() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        'history_list', historyList.map((e) => e.toString()).toList());
  }
}