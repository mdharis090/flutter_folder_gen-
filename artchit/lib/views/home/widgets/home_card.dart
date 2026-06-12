import 'package:flutter/material.dart';
import '../../../models/user_model.dart';

class HomeCard extends StatelessWidget {
  final UserModel user;

  const HomeCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(child: Text(user.name[0])),
        title: Text(user.name),
        subtitle: Text(user.email),
      ),
    );
  }
}
