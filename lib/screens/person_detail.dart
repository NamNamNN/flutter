import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/user_service.dart';

class UserDetailPage extends StatelessWidget {
  const UserDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserService>().currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text("Không có thông tin người dùng!"),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông tin chi tiết"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage(user.avatar),
              ),
            ),
            const SizedBox(height: 20),
            _buildInfoRow("Họ và tên", user.fullName),
            _buildInfoRow("Mã người dùng (ID)", user.id),
            _buildInfoRow("Email", user.email),
            _buildInfoRow("Địa chỉ", user.address),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: () {
                // sau này có thể chuyển sang trang EditUserPage
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Chức năng đang được phát triển!"),
                  ),
                );
              },
              icon: const Icon(Icons.edit),
              label: const Text(
                "Chỉnh sửa thông tin người dùng",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Divider(height: 20),
      ],
    );
  }
}
