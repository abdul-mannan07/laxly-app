import 'package:hive_flutter/hive_flutter.dart';

class HiveServices {
  static final Map<String, Box> _boxCache = {};

  /// Initialize Hive
  static Future<void> init() async {
    await Hive.initFlutter();
  }

  /// Open a box of type T
  static Future<Box<T>> openBox<T>(String boxName) async {
    if (_boxCache.containsKey(boxName)) {
      return _boxCache[boxName]! as Box<T>;
    }
    final box = await Hive.openBox<T>(boxName);
    _boxCache[boxName] = box;
    return box;
  }

  /// Get an already opened box
  static Box<T> getBox<T>(String boxName) {
    if (!_boxCache.containsKey(boxName)) {
      throw Exception('Box $boxName is not open. Call openBox first.');
    }
    return _boxCache[boxName]! as Box<T>;
  }

  /// Save a value by key
  static Future<void> put<T>(String boxName, String key, T value) async {
    if (key.isEmpty) {
      throw Exception('Key cannot be empty');
    }
    final box = getBox<T>(boxName);
    await box.put(key, value);
  }

  /// Get a value by key
  static T? get<T>(String boxName, String key) {
    if (key.isEmpty) return null;
    final box = getBox<T>(boxName);
    return box.get(key);
  }

  /// Delete a value by key
  static Future<void> delete<T>(String boxName, String key) async {
    if (key.isEmpty) return;
    final box = getBox<T>(boxName);
    await box.delete(key);
  }

  /// Delete all values in a box
  static Future<void> deleteAll<T>(String boxName) async {
    final box = getBox<T>(boxName);
    await box.clear();
  }

  /// Get all values in a box
  static List<T> getAll<T>(String boxName) {
    final box = getBox<T>(boxName);
    return box.values.toList();
  }

  /// Check if a key exists
  static bool containsKey(String boxName, String key) {
    if (key.isEmpty) return false;
    final box = getBox(boxName);
    return box.containsKey(key);
  }

  /// Count of items in a box
  static int count(String boxName) {
    final box = getBox(boxName);
    return box.length;
  }

  /// Close a single box
  static Future<void> closeBox(String boxName) async {
    if (_boxCache.containsKey(boxName)) {
      final box = _boxCache[boxName];
      await box?.close();
      _boxCache.remove(boxName);
    }
  }

  /// Close all boxes
  static Future<void> closeAllBoxes() async {
    for (final box in _boxCache.values) {
      await box.close();
    }
    _boxCache.clear();
    await Hive.close();
  }
}
