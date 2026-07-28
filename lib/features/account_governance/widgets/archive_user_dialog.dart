import 'package:alu_walla/core/models/user_account.dart';
import 'package:alu_walla/core/repositories/user_repository.dart';
import 'package:alu_walla/core/session/app_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ArchiveUserDialog extends StatefulWidget {
  const ArchiveUserDialog({
    super.key,
    required this.user,
    required this.userRepo,
    this.farmCount = 0,
  });

  final UserAccount user;
  final UserRepository userRepo;
  final int farmCount;

  @override
  State<ArchiveUserDialog> createState() => _ArchiveUserDialogState();
}

class _ArchiveUserDialogState extends State<ArchiveUserDialog> {
  final _phoneCtrl = TextEditingController();
  bool _isSubmitting = false;

  bool get _phoneMatches =>
      _phoneCtrl.text.trim() == widget.user.phone;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _archive() async {
    if (!_phoneMatches || _isSubmitting) return;

    setState(() => _isSubmitting = true);
    try {
      await widget.userRepo.archiveUser(
        userId: widget.user.id,
        confirmedPhone: _phoneCtrl.text.trim(),
        actorPerformingAction: AppSession.currentUser?.name ?? 'Unknown',
      );

      if (!mounted) return;
      Navigator.pop(context, true);
    } on ArgumentError catch (e) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? 'Could not archive user.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;
    final isFarmer = user.role == UserRole.farmer;

    return AlertDialog(
      title: const Text('Archive user?'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'You are about to archive ${user.name} '
            '(${user.role.name.toUpperCase()}).',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          const Text(
            'Archived accounts cannot log in. This can be undone later by an '
            'admin, but the account will be removed from normal operations.',
          ),
          if (isFarmer) ...[
            const SizedBox(height: 8),
            Text(
              widget.farmCount == 0
                  ? 'This farmer has no registered farms.'
                  : '${widget.farmCount} farm(s) will be deactivated.',
              style: TextStyle(
                color: Colors.red.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text(
            'Type ${user.phone} to confirm:',
            style: const TextStyle(fontSize: 13),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _phoneCtrl,
            decoration: const InputDecoration(
              labelText: 'Mobile number',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (_) => setState(() {}),
            enabled: !_isSubmitting,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _isSubmitting ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _phoneMatches && !_isSubmitting ? _archive : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          child: _isSubmitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Archive'),
        ),
      ],
    );
  }
}
