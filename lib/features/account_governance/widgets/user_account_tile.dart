import 'package:alu_walla/core/models/user_account.dart';
import 'package:alu_walla/core/session/app_session.dart';
import 'package:flutter/material.dart';

class UserAccountTile extends StatelessWidget {
  const UserAccountTile({
    super.key,
    required this.user,
    required this.onToggleStatus,
    this.onArchive,
    this.onRestore,
  });

  final UserAccount user;
  final ValueChanged<UserAccount> onToggleStatus;
  final ValueChanged<UserAccount>? onArchive;
  final ValueChanged<UserAccount>? onRestore;

  bool get _isArchived => user.status == UserStatus.archived;

  bool get _canManageArchive {
    final current = AppSession.currentUser;
    if (current == null || current.role != UserRole.admin) return false;
    if (user.role == UserRole.admin) return false;
    if (user.id == current.id) return false;
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isActive = user.status == UserStatus.active;
    final statusLabel = user.status.name.toUpperCase();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _isArchived
              ? Colors.grey.shade300
              : isActive
                  ? Colors.indigo.shade100
                  : Colors.red.shade100,
          child: Icon(
            switch (user.role) {
              UserRole.admin => Icons.shield,
              UserRole.distributor => Icons.local_shipping,
              UserRole.farmer => Icons.agriculture,
              UserRole.stall => Icons.storefront,
            },
            color: _isArchived
                ? Colors.grey
                : isActive
                    ? Colors.indigo
                    : Colors.red,
          ),
        ),
        title: Text(
          user.name,
          style: TextStyle(
            decoration: isActive && !_isArchived
                ? TextDecoration.none
                : TextDecoration.lineThrough,
            color: _isArchived || !isActive ? Colors.grey : Colors.black,
          ),
        ),
        subtitle: Text(
          '${user.role.name.toUpperCase()} • ${user.phone}'
          '${_isArchived ? ' • $statusLabel' : ''}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_canManageArchive) ...[
              if (_isArchived)
                IconButton(
                  tooltip: 'Restore from archive',
                  icon: const Icon(Icons.unarchive, color: Colors.green),
                  onPressed: onRestore == null ? null : () => onRestore!(user),
                )
              else
                IconButton(
                  tooltip: 'Archive user',
                  icon: Icon(Icons.archive_outlined, color: Colors.red.shade400),
                  onPressed: onArchive == null ? null : () => onArchive!(user),
                ),
            ],
            if (!_isArchived)
              Switch(
                value: isActive,
                activeThumbColor: Colors.green,
                inactiveThumbColor: Colors.red,
                onChanged: (_) => onToggleStatus(user),
              ),
          ],
        ),
      ),
    );
  }
}
