import 'package:drift/drift.dart';
import '../database.dart';

part 'user_dao.g.dart';

@DriftAccessor(tables: [Users])
class UserDao extends DatabaseAccessor<AppDatabase> with _$UserDaoMixin {
  UserDao(AppDatabase db) : super(db);

  // Create a new user
  Future<int> createUser(UsersCompanion user) {
    return into(users).insert(user);
  }

  // Update a user
  Future<bool> updateUser(Insertable<User> user) {
    return update(users).replace(user);
  }

  // Get user by ID
  Future<User?> getUserById(int id) {
    return (select(users)..where((u) => u.id.equals(id))).getSingleOrNull();
  }

  // Get user by username
  Future<User?> getUserByUsername(String username) {
    return (select(
      users,
    )..where((u) => u.username.equals(username))).getSingleOrNull();
  }

  // Authenticate user
  Future<User?> authenticateUser(String username, String password) {
    return (select(users)..where(
          (u) =>
              u.username.equals(username) &
              u.password.equals(password) &
              u.isActive.equals(true),
        ))
        .getSingleOrNull();
  }

  // Get all active users
  Future<List<User>> getActiveUsers() {
    return (select(users)
          ..where((u) => u.isActive.equals(true))
          ..orderBy([(u) => OrderingTerm.asc(u.fullName)]))
        .get();
  }

  // Get all users
  Future<List<User>> getAllUsers() {
    return (select(
      users,
    )..orderBy([(u) => OrderingTerm.asc(u.username)])).get();
  }

  // Watch all users
  Stream<List<User>> watchAllUsers() {
    return (select(
      users,
    )..orderBy([(u) => OrderingTerm.asc(u.username)])).watch();
  }

  // Get users by role
  Future<List<User>> getUsersByRole(String role) {
    return (select(users)
          ..where((u) => u.role.equals(role))
          ..orderBy([(u) => OrderingTerm.asc(u.fullName)]))
        .get();
  }

  // Search users
  Future<List<User>> searchUsers(String query) {
    return (select(users)
          ..where(
            (u) =>
                u.username.like('%$query%') |
                u.fullName.like('%$query%') |
                u.email.like('%$query%'),
          )
          ..orderBy([(u) => OrderingTerm.asc(u.fullName)]))
        .get();
  }

  // Delete user
  Future<int> deleteUser(int id) {
    return (delete(users)..where((u) => u.id.equals(id))).go();
  }

  // Deactivate user
  Future<bool> deactivateUser(int id) async {
    final user = await getUserById(id);
    if (user == null) return false;

    return update(
      users,
    ).replace(user.copyWith(isActive: false, updatedAt: DateTime.now()));
  }

  // Activate user
  Future<bool> activateUser(int id) async {
    final user = await getUserById(id);
    if (user == null) return false;

    return update(
      users,
    ).replace(user.copyWith(isActive: true, updatedAt: DateTime.now()));
  }

  // Change password
  Future<bool> changePassword(int id, String newPassword) async {
    final user = await getUserById(id);
    if (user == null) return false;

    return update(
      users,
    ).replace(user.copyWith(password: newPassword, updatedAt: DateTime.now()));
  }
}
