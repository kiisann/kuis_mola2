import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:kuis_mola2/main.dart';
import 'package:kuis_mola2/models/user_model.dart';
import 'package:kuis_mola2/services/user_service.dart';

class _TestUserService extends UserService {
  final result = Completer<List<UserModel>>();

  @override
  Future<List<UserModel>> fetchUsers() => result.future;
}

void main() {
  testWidgets('Menampilkan sapaan, tanggal, lalu nama dan email pengguna', (
    tester,
  ) async {
    await initializeDateFormatting('id_ID');
    final service = _TestUserService();
    await tester.pumpWidget(MyApp(userService: service));

    final tanggal = DateFormat(
      'EEEE, d MMMM y',
      'id_ID',
    ).format(DateTime.now());
    expect(find.text('Halo, Fiki'), findsOneWidget);
    expect(find.text(tanggal), findsOneWidget);
    expect(
      tester.getTopLeft(find.text(tanggal)).dy,
      greaterThan(tester.getTopLeft(find.text('Halo, Fiki')).dy),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    service.result.complete([
      const UserModel(name: 'Rina', email: 'rina@example.com'),
    ]);
    await tester.pumpAndSettle();

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Rina'), findsOneWidget);
    expect(find.text('rina@example.com'), findsOneWidget);
  });
}
