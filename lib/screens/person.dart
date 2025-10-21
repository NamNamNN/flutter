import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/user_service.dart';
import '../widget/custom_button.dart';
import 'person_detail.dart';
import 'setting.dart';
import '../login/login.dart';

class PersonPage extends StatelessWidget {
  const PersonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserService>().currentUser;
    final Color mainBlue = Colors.blueAccent;
    final Color lightBlue = Colors.lightBlueAccent;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            height: MediaQuery.of(context).size.height * 0.3,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [mainBlue, lightBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage(
                    user?.avatar ?? 'assets/images/default_avatar.png',
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  user?.fullName ?? "Người dùng",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  user != null ? "ID: ${user.id}" : "ID: ---",
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // Các tùy chọn
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ListView(
                children: [
                  OptionCard(
                    icon: Icons.info_outline,
                    title: 'Xem chi tiết thông tin',
                    color: mainBlue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const UserDetailPage(),
                        ),
                      );
                    },
                  ),
                  OptionCard(
                    icon: Icons.lock_outline,
                    title: 'Đổi mật khẩu',
                    color: Colors.lightBlueAccent,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Tính năng đang được phát triển...'),
                        ),
                      );
                    },
                  ),
                  OptionCard(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Chính sách bảo mật',
                    color: Colors.blueAccent,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Đang cập nhật....')),
                      );
                    },
                  ),
                  OptionCard(
                    icon: Icons.settings_outlined,
                    title: 'Cài đặt',
                    color: Colors.lightBlue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SettingPage()),
                      );
                    },
                  ),
                  OptionCard(
                    icon: Icons.logout,
                    title: 'Đăng xuất',
                    color: Colors.redAccent,
                    onTap: () {
                      // Gọi hàm logout từ UserService
                      context.read<UserService>().logout();

                      // Quay lại màn hình login
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => const LoginPage(),
                        ),
                      );

                      // Hiện thông báo
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Bạn đã đăng xuất'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
