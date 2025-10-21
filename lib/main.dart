import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/user_service.dart';
import 'models/app_settings.dart';
import 'login/welcome.dart';
import 'services/item_service.dart';
import 'services/supplier_service.dart';
import 'services/customer_service.dart';
import 'services/oder_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserService()),
        ChangeNotifierProvider(create: (_) => AppSettings()),
        ChangeNotifierProvider(create: (_) => ItemService()),
        ChangeNotifierProvider(create: (_) => SupplierService()),
        ChangeNotifierProvider(create: (_) => CustomerService()),
        ChangeNotifierProvider(create: (_) => OrderService()),
      ],
      child: Consumer<AppSettings>(
        builder: (context, settings, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Library Manager',

            // Chủ đề sáng
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
              useMaterial3: true,
            ),

            // Chủ đề tối
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.lightBlueAccent,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),

            // Đổi theme theo cài đặt
            themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,

            // Cỡ chữ toàn app
            builder: (context, child) {
              final textScaleFactor = settings.fontSize / 14.0;
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(textScaleFactor),
                ),
                child: child!,
              );
            },
            home: const WelcomePage(),
          );
        },
      ),
    );
  }
}
