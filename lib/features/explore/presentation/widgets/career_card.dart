import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/models/career_path_model.dart';

class CareerCard extends StatelessWidget {
  final CareerPathModel career;
  final VoidCallback onTap;

  const CareerCard({super.key, required this.career, required this.onTap});

  @override
  Widget build(BuildContext context) {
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
                  Expanded(
                    child: Text(
                      career.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(AppConstants.textPrimaryColorValue),
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Color(AppConstants.textSecondaryColorValue),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                career.description,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(AppConstants.textSecondaryColorValue),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: career.requiredSkills
                    .take(3)
                    .map(
                      (skill) => Chip(
                        label: Text(
                          skill,
                          style: const TextStyle(fontSize: 12),
                        ),
                        backgroundColor: const Color(
                          AppConstants.surfaceColorValue,
                        ),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                    )
                    .toList(),
              ),
              if (career.requiredSkills.length > 3)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    '+${career.requiredSkills.length - 3} more skills',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(AppConstants.textSecondaryColorValue),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
