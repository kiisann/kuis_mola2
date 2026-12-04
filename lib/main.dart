import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';
import 'services/user_service.dart';
import 'views/user_list_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.userService = const UserService()});

  final UserService userService;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider(userService)..fetchUsers(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Daftar Pengguna',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2353A5)),
          scaffoldBackgroundColor: const Color(0xFFF8FAFD),
          fontFamily: 'Roboto',
        ),
        home: const UserListView(),
      ),
    );
  }
}
