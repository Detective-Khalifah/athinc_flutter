import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

class OpportunityCard extends StatelessWidget {
  final Map<String, dynamic> opportunity;
  final VoidCallback onTap;

  const OpportunityCard({
    super.key,
    required this.opportunity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final title = opportunity['title'] ?? '';
    final source = opportunity['source'] ?? '';
    final type = opportunity['type'] ?? '';
    final region = opportunity['region'] ?? '';
    final deadline = opportunity['deadline'];

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getTypeColor(type).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      type.toUpperCase(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _getTypeColor(type),
                      ),
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Color(AppConstants.textSecondaryColorValue),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(AppConstants.textPrimaryColorValue),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.business,
                    size: 16,
                    color: const Color(AppConstants.textSecondaryColorValue),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    source,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(AppConstants.textSecondaryColorValue),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 16,
                    color: const Color(AppConstants.textSecondaryColorValue),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    region,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(AppConstants.textSecondaryColorValue),
                    ),
                  ),
                ],
              ),
              if (deadline != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.schedule,
                      size: 16,
                      color: const Color(AppConstants.textSecondaryColorValue),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Deadline: ${_formatDeadline(deadline)}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(AppConstants.textSecondaryColorValue),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'internship':
        return Colors.blue;
      case 'event':
        return Colors.green;
      case 'siwes':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _formatDeadline(dynamic deadline) {
    if (deadline is DateTime) {
      return '${deadline.day}/${deadline.month}/${deadline.year}';
    } else if (deadline is String) {
      return deadline;
    }
    return 'TBD';
  }
}
