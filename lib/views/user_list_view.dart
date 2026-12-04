import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../helper.dart';
import '../providers/user_provider.dart';

class UserListView extends StatelessWidget {
  const UserListView({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Daftar Pengguna'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang daftar',
            onPressed: provider.status == UserStatus.loading
                ? null
                : provider.fetchUsers,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _GreetingCard(),
                  const SizedBox(height: 20),
                  Expanded(child: _buildContent(provider)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(UserProvider provider) {
    switch (provider.status) {
      case UserStatus.loading:
        return const Center(
          child: CircularProgressIndicator(
            semanticsLabel: 'Memuat daftar pengguna',
          ),
        );
      case UserStatus.error:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_outlined, size: 36),
              const SizedBox(height: 12),
              const Text(
                'Daftar pengguna gagal dimuat',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(provider.errorMessage, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: provider.fetchUsers,
                child: const Text('Coba lagi'),
              ),
            ],
          ),
        );
      case UserStatus.loaded:
        final users = provider.users;
        if (users.isEmpty) {
          return const Center(child: Text('Belum ada pengguna.'));
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Semua pengguna (${users.length})',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF3D4D64),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: users.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final user = users[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFFDDE4ED)),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFFE4EDFC),
                        foregroundColor: const Color(0xFF234F96),
                        child: Text(
                          user.name.trim().characters.first.toUpperCase(),
                        ),
                      ),
                      title: Text(
                        user.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(user.email),
                    ),
                  );
                },
              ),
            ),
          ],
        );
    }
  }
}

class _GreetingCard extends StatelessWidget {
  const _GreetingCard();

  @override
  Widget build(BuildContext context) {
    final tanggal = DateFormat(
      'EEEE, d MMMM y',
      'id_ID',
    ).format(DateTime.now());
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFFE9F1FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFC5D9FA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            formatSalam('Fiki'),
            style: const TextStyle(
              fontSize: 23,
              height: 1.2,
              fontWeight: FontWeight.bold,
              color: Color(0xFF173B78),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 16,
                color: Color(0xFF45618C),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  tanggal,
                  style: const TextStyle(color: Color(0xFF334E77)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
