import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

class SettingsSection extends StatefulWidget {
  const SettingsSection({super.key});

  @override
  State<SettingsSection> createState() => _SettingsSectionState();
}

class _SettingsSectionState extends State<SettingsSection> {
  bool _notificationsEnabled = true;
  bool _offlineMode = false;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          _buildSectionHeader('Settings'),
          _buildSettingItem(
            icon: Icons.notifications,
            title: 'Notifications',
            subtitle: 'Get updates about opportunities and progress',
            trailing: Switch(
              value: _notificationsEnabled,
              onChanged: (value) {
                setState(() {
                  _notificationsEnabled = value;
                });
              },
              activeColor: const Color(AppConstants.accentColorValue),
            ),
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.offline_bolt,
            title: 'Offline Mode',
            subtitle: 'Use app without internet connection',
            trailing: Switch(
              value: _offlineMode,
              onChanged: (value) {
                setState(() {
                  _offlineMode = value;
                });
              },
              activeColor: const Color(AppConstants.accentColorValue),
            ),
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.dark_mode,
            title: 'Dark Mode',
            subtitle: 'Switch to dark theme',
            trailing: Switch(
              value: _darkMode,
              onChanged: (value) {
                setState(() {
                  _darkMode = value;
                });
              },
              activeColor: const Color(AppConstants.accentColorValue),
            ),
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.help_outline,
            title: 'Help & Support',
            subtitle: 'Get help and contact support',
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(AppConstants.textSecondaryColorValue),
            ),
            onTap: () {
              // TODO: Navigate to help page
            },
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.privacy_tip,
            title: 'Privacy Policy',
            subtitle: 'Read our privacy policy',
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(AppConstants.textSecondaryColorValue),
            ),
            onTap: () {
              // TODO: Navigate to privacy policy
            },
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.info_outline,
            title: 'About',
            subtitle: 'App version and information',
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(AppConstants.textSecondaryColorValue),
            ),
            onTap: () {
              // TODO: Navigate to about page
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(AppConstants.textPrimaryColorValue),
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(AppConstants.accentColorValue)),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(AppConstants.textPrimaryColorValue),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 14,
          color: Color(AppConstants.textSecondaryColorValue),
        ),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, indent: 56, endIndent: 16);
  }
}
