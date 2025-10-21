import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_settings.dart';
import '../widget/custom_button.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettings>(context);
    final Color mainBlue = Colors.blueAccent;
    final Color lightBlue = Colors.lightBlueAccent;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cài đặt'),
        centerTitle: true,
        backgroundColor: mainBlue,
        elevation: 4,
      ),
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        children: [
          _buildSectionTitle('GIAO DIỆN'),

          // 🔹 Chế độ tối
          _buildCard(
            child: SwitchListTile(
              title: const Text('Chế độ tối'),
              subtitle: Text(settings.isDarkMode ? 'Đang bật' : 'Đang tắt'),
              activeColor: mainBlue,
              value: settings.isDarkMode,
              onChanged: (value) => settings.toggleTheme(),
              secondary: const Icon(Icons.dark_mode, color: Colors.blueAccent),
            ),
          ),

          // 🔹 Cỡ chữ
          _buildCard(
            child: ListTile(
              leading: const Icon(Icons.text_fields, color: Colors.blueAccent),
              title: const Text('Cỡ chữ'),
              subtitle: Text(_getFontSizeLabel(settings.fontSize)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () => _showFontSizeDialog(context, settings),
            ),
          ),

          const SizedBox(height: 20),
          _buildSectionTitle('THÔNG TIN'),

          // 🔹 Phiên bản
          _buildCard(
            child: const ListTile(
              leading: Icon(Icons.info, color: Colors.blueAccent),
              title: Text('Phiên bản'),
              subtitle: Text('1.0.0'),
            ),
          ),

          // 🔹 Tác giả
          _buildCard(
            child: const ListTile(
              leading: Icon(Icons.person, color: Colors.blueAccent),
              title: Text('Phát triển bởi'),
              subtitle: Text('Nam Nam'),
            ),
          ),

          const SizedBox(height: 30),

          // 🔹 Nút Đặt lại mặc định
          CustomButton(
            text: 'Đặt lại mặc định',
            color: lightBlue,
            onPressed: () {
              settings.resetToDefault();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Đã đặt lại cài đặt mặc định')),
              );
            },
          ),
        ],
      ),
    );
  }

  // Card nền nhẹ
  Widget _buildCard({required Widget child}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      shadowColor: Colors.blueAccent.withOpacity(0.2),
      margin: const EdgeInsets.only(bottom: 12),
      child: child,
    );
  }

  // Tiêu đề nhóm
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  // 📏 Nhãn cỡ chữ
  String _getFontSizeLabel(double size) {
    if (size < 14) return 'Nhỏ';
    if (size < 16) return 'Trung bình';
    if (size < 18) return 'Lớn';
    return 'Rất lớn';
  }

  // 🪟 Hộp thoại chọn cỡ chữ
  void _showFontSizeDialog(BuildContext context, AppSettings settings) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chọn cỡ chữ'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildFontOption(context, settings, 12, 'Nhỏ'),
            _buildFontOption(context, settings, 14, 'Trung bình'),
            _buildFontOption(context, settings, 16, 'Lớn'),
            _buildFontOption(context, settings, 18, 'Rất lớn'),
          ],
        ),
      ),
    );
  }

  // Widget chọn cỡ chữ
  Widget _buildFontOption(
      BuildContext context, AppSettings settings, double size, String label) {
    return RadioListTile<double>(
      title: Text(label, style: TextStyle(fontSize: size)),
      value: size,
      groupValue: settings.fontSize,
      activeColor: Colors.blueAccent,
      onChanged: (value) {
        settings.setFontSize(value!);
        Navigator.pop(context);
      },
    );
  }
}
