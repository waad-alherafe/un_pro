import 'package:flutter/material.dart';
import '../model/pending_user_model.dart';
import '../services/admin_service.dart';

class PendingUsersScreen extends StatefulWidget {
  const PendingUsersScreen({super.key});

  @override
  State<PendingUsersScreen> createState() => _PendingUsersScreenState();
}

class _PendingUsersScreenState extends State<PendingUsersScreen> {
  List<PendingUser> pendingUsers = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchPendingUsers();
  }

  Future<void> fetchPendingUsers() async {
    try {
      final users = await AdminService.getPendingUsers();
      setState(() {
        pendingUsers = users;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load users';
        isLoading = false;
      });
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> approveUser(int userId) async {
    try {
      await AdminService.approveUser(userId);
      setState(() {
        pendingUsers.removeWhere((u) => u.id == userId);
      });
      _showSnack('User approved successfully');
    } catch (e) {
      _showSnack('Approve failed');
    }
  }

  Future<void> rejectUser(int userId) async {
    try {
      await AdminService.rejectUser(userId);
      setState(() {
        pendingUsers.removeWhere((u) => u.id == userId);
      });
      _showSnack('User rejected');
    } catch (e) {
      _showSnack('Reject failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage != null) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: Text(errorMessage!)),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Pending Users',
          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
        ),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      body: pendingUsers.isEmpty
          ? const Center(child: Text('No pending users'))
          : ListView.builder(
              itemCount: pendingUsers.length,
              itemBuilder: (context, index) {
                final user = pendingUsers[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  color: const Color.fromARGB(255, 234, 248, 255),

                  child: ListTile(
                    title: Text('${user.firstName} ${user.lastName}'),
                    subtitle: Text('Birth date: ${user.birthDate}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextButton(
                          onPressed: () => approveUser(user.id),
                          child: const Text(
                            'Approve',
                            style: TextStyle(color: Colors.green),
                          ),
                        ),
                        TextButton(
                          onPressed: () => rejectUser(user.id),
                          child: const Text(
                            'Reject',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
