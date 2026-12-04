import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class UserService {
  const UserService();

  static final _usersUrl = Uri.https('jsonplaceholder.typicode.com', '/users');

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http
          .get(_usersUrl)
          .timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) {
        throw UserServiceException(
          'Server mengembalikan HTTP ${response.statusCode}.',
        );
      }

      final data = jsonDecode(utf8.decode(response.bodyBytes));
      if (data is! List) {
        throw const FormatException('Respons API harus berupa daftar.');
      }

      final users = data
          .map((item) {
            if (item is! Map<String, dynamic>) {
              throw const FormatException('Data pengguna tidak valid.');
            }
            return UserModel.fromJson(item);
          })
          .toList(growable: false);

      developer.log(
        'Berhasil mengambil ${users.length} pengguna.',
        name: 'UserService',
      );
      return users;
    } catch (error, stackTrace) {
      developer.log(
        'Gagal mengambil daftar pengguna.',
        name: 'UserService',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
      if (error is UserServiceException) rethrow;
      if (error is TimeoutException) {
        throw const UserServiceException(
          'Waktu permintaan habis. Silakan coba lagi.',
        );
      }
      if (error is FormatException) {
        throw const UserServiceException(
          'Format data dari server tidak sesuai.',
        );
      }
      throw const UserServiceException(
        'Periksa koneksi internet Anda, lalu coba lagi.',
      );
    }
  }
}

class UserServiceException implements Exception {
  const UserServiceException(this.message);
  final String message;
}
