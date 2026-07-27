import 'package:alu_walla/core/models/farm.dart';
import 'package:flutter/material.dart';

class FarmerFarmTile extends StatelessWidget {
  const FarmerFarmTile({super.key, required this.farm});

  final Farm farm;

  Color _statusColor(ApprovalStatus status) {
    return switch (status) {
      ApprovalStatus.pending => Colors.orange,
      ApprovalStatus.approved => Colors.green,
      ApprovalStatus.declined => Colors.red,
    };
  }

  @override
  Widget build(BuildContext context) {
    final crops = farm.crops.map((c) => c.name).join(', ');
    final location = farm.location?.isNotEmpty == true
        ? farm.location!
        : 'No location set';

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              _statusColor(farm.approvalStatus).withValues(alpha: 0.15),
          child: Icon(
            Icons.landscape,
            color: _statusColor(farm.approvalStatus),
          ),
        ),
        title: Text(farm.name),
        subtitle: Text(
          '$location\n$crops • ${farm.approvalStatus.name}',
        ),
        isThreeLine: true,
      ),
    );
  }
}
