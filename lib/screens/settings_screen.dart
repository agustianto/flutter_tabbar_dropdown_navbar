import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        children: [
          _buildSectionTitle('Akun'),
          _buildSwitchTile('Notifikasi Push', true),
          _buildSwitchTile('Mode Gelap', false),
          _buildSwitchTile('Hemat Data', true),
          
          const SizedBox(height: AppConstants.defaultPadding),
          _buildSectionTitle('Privasi'),
          _buildSwitchTile('Profil Publik', true),
          _buildSwitchTile('Tampilkan Status Online', true),
          _buildListTile('Blokir Kontak', Icons.block),
          
          const SizedBox(height: AppConstants.defaultPadding),
          _buildSectionTitle('Tentang'),
          _buildListTile('Versi Aplikasi', Icons.info_outline, trailing: '1.0.0'),
          _buildListTile('Kebijakan Privasi', Icons.privacy_tip_outlined),
          _buildListTile('Syarat dan Ketentuan', Icons.description_outlined),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.smallPadding),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppConstants.primaryColor,
        ),
      ),
    );
  }

  Widget _buildSwitchTile(String title, bool value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: AppConstants.surfaceColor,
        borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
      ),
      child: SwitchListTile(
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            color: AppConstants.textDark,
          ),
        ),
        value: value,
        onChanged: (bool newValue) {},
        activeColor: AppConstants.primaryColor,
      ),
    );
  }

  Widget _buildListTile(String title, IconData icon, {String? trailing}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: AppConstants.surfaceColor,
        borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppConstants.primaryColor),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            color: AppConstants.textDark,
          ),
        ),
        trailing: trailing != null
            ? Text(
                trailing,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppConstants.textMedium,
                ),
              )
            : const Icon(Icons.chevron_right, color: AppConstants.textLight),
        onTap: () {},
      ),
    );
  }
}