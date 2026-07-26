import 'package:alu_walla/core/models/user_account.dart';
import 'package:flutter/material.dart';

class UserAccountTile extends StatelessWidget {
  const UserAccountTile({
    super.key,
    required this.user,
    required this.onToggleStatus,
  });

  final UserAccount user;
  final ValueChanged<UserAccount> onToggleStatus;

  @override
  Widget build(BuildContext context) {
    final isActive = user.status == UserStatus.active;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              isActive ? Colors.indigo.shade100 : Colors.red.shade100,
          child: Icon(
            switch (user.role) {
              UserRole.admin => Icons.shield,
              UserRole.distributor => Icons.local_shipping,
              UserRole.farmer => Icons.agriculture,
              UserRole.stall => Icons.storefront,
            },
            color: isActive ? Colors.indigo : Colors.red,
          ),
        ),
        title: Text(
          user.name,
          style: TextStyle(
            decoration:
                isActive ? TextDecoration.none : TextDecoration.lineThrough,
            color: isActive ? Colors.black : Colors.grey,
          ),
        ),
        subtitle: Text('${user.role.name.toUpperCase()} • ${user.phone}'),
        trailing: Switch(
          value: isActive,
          activeThumbColor: Colors.green,
          inactiveThumbColor: Colors.red,
          onChanged: (_) => onToggleStatus(user),
        ),
      ),
    );
  }
}
