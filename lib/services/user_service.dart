import 'package:flutter/foundation.dart';

// Lớp User chứa thông tin người dùng (model)
class User {
  final String id;
  final String username;
  final String password;
  final String fullName;
  final String email;
  final String avatar;
  final String address;

  User({
    required this.id,
    required this.username,
    required this.password,
    required this.fullName,
    required this.email,
    required this.avatar,
    required this.address,
  });

  // Hàm copyWith để tạo user mới từ user cũ (chỉ sửa các trường cho phép)
  User copyWith({
    String? fullName,
    String? email,
    String? address,
  }) {
    return User(
      id: id,
      username: username,
      password: password,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      avatar: avatar,
      address: address ?? this.address,
    );
  }
}

// Service quản lý user (dữ liệu mẫu)
class UserService extends ChangeNotifier {
  final List<User> _users = [];
  User? _currentUser;

  UserService() {
    _initSampleData();
  }

  // Tạo dữ liệu mẫu
  void _initSampleData() {
    _users.addAll([
      User(
        id: 'U001',
        username: '1',
        password: '1',
        fullName: 'Nguyen Van A',
        email: 'user1@gmail.com',
        avatar: 'assets/images/default_avatar.png',
        address: 'Ha Noi',
      ),
      User(
        id: 'U002',
        username: '2',
        password: '2',
        fullName: 'Tran Thi B',
        email: 'user2@gmail.com',
        avatar: 'assets/images/default_avatar.png',
        address: 'Da Nang',
      ),
    ]);
  }

  // Lấy user hiện tại
  User? get currentUser => _currentUser;

  // Đăng nhập
  String login(String username, String password) {
    try {
      final user = _users.firstWhere((u) => u.username == username);

      if (user.password == password) {
        _currentUser = user;
        notifyListeners();
        return "success";
      } else {
        return "Sai mật khẩu!";
      }
    } catch (e) {
      return "Tài khoản không tồn tại!";
    }
  }

  // Đăng xuất
  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  // 🧩 Hàm chỉnh sửa thông tin user (chỉ cho sửa tên, email, địa chỉ)
  void updateUserInfo({
    required String fullName,
    required String email,
    required String address,
  }) {
    if (_currentUser == null) return;

    final updatedUser = _currentUser!.copyWith(
      fullName: fullName,
      email: email,
      address: address,
    );

    // Cập nhật trong danh sách
    final index = _users.indexWhere((u) => u.id == _currentUser!.id);
    if (index != -1) {
      _users[index] = updatedUser;
    }

    _currentUser = updatedUser;
    notifyListeners();
  }
}

