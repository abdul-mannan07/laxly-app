import 'package:laxly_app/data/models/user_model.dart';
import 'package:laxly_app/data/services/hive_service.dart';

class UserRepository {
  static const String boxName = 'users';

  /// Initialize Hive box
  static Future<void> init() async {
    await HiveServices.openBox<UserModel>(boxName);
  }

  /// Save a user (overwrites if the same id exists)
  static Future<bool> saveUser(UserModel user) async {
    try {
      await HiveServices.put(boxName, user.id, user);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Get a user by id
  static UserModel? getUserById(String id) {
    return HiveServices.get<UserModel>(boxName, id);
  }

  /// Get a user by email
static UserModel? getUserByEmail(String email) {
  final users = getAllUsers();
  try {
    return users.firstWhere((user) => user.email == email);
  } catch (e) {
    return null; // If not found, catch the exception and return null
  }
}


  /// Check if an email already exists
  static bool emailExists(String email) {
    return getUserByEmail(email) != null;
  }

  /// Get all users
  static List<UserModel> getAllUsers() {
    return HiveServices.getAll<UserModel>(boxName);
  }

  /// Delete a user by id
  static Future<bool> deleteUser(String id) async {
    try {
      await HiveServices.delete<UserModel>(boxName, id);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Delete all users
  static Future<bool> deleteAllUsers() async {
    try {
      await HiveServices.deleteAll<UserModel>(boxName);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Get user count
  static int getUserCount() {
    return HiveServices.count(boxName);
  }

  /// Check if there is at least one user
  static bool hasUser() {
    return getUserCount() > 0;
  }

  /// Get the latest added user (based on insertion order)
  static UserModel? getLatestUser() {
    final users = getAllUsers();
    if (users.isEmpty) return null;
    return users.last; // Hive preserves insertion order
  }
}
