import 'package:flutter/material.dart';
import 'utils/constants.dart';
import 'widgets/custom_bottom_nav.dart';
import 'widgets/custom_tab_bar.dart';
import 'widgets/custom_dropdown.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Navigation Mastery',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigator(),
    );
  }
}

class MainNavigator extends StatelessWidget {
  const MainNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Navigation Demo'),
        elevation: 0,
      ),
      body: Container(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppConstants.primaryColor,
                    AppConstants.secondaryColor,
                  ],
                ),
                borderRadius: BorderRadius.circular(AppConstants.largeRadius),
              ),
              child: const Column(
                children: [
                  Text(
                    'Flutter Navigation',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'TabBar • Dropdown • Bottom Navigation',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildMenuButton(
              context,
              title: 'TabBar Demo',
              subtitle: 'Navigasi dengan swipe (Chat/Status/Call)',
              icon: Icons.tab,
              color: AppConstants.secondaryColor,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CustomTabBar()),
                );
              },
            ),
            const SizedBox(height: 12),
            _buildMenuButton(
              context,
              title: 'Dropdown Demo',
              subtitle: 'Pilih negara dengan search',
              icon: Icons.arrow_drop_down_circle,
              color: AppConstants.accentColor,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Scaffold(
                      appBar: AppBar(title: const Text('Dropdown Demo')),
                      body: const Padding(
                        padding: EdgeInsets.all(16),
                        child: CustomDropdown(),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            _buildMenuButton(
              context,
              title: 'Bottom Navigation Demo',
              subtitle: 'Navigasi utama (Beranda/Cari/Profil/Setelan)',
              icon: Icons.navigation,
              color: AppConstants.primaryColor,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CustomBottomNav()),
                );
              },
            ),
            const SizedBox(height: 12),
            _buildMenuButton(
              context,
              title: 'Tab di Bawah Demo',
              subtitle: 'TabBar diletakkan di bottomNavigationBar',
              icon: Icons.view_agenda,
              color: AppConstants.warningColor,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BottomTabBar()),
                );
              },
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              decoration: BoxDecoration(
                color: AppConstants.primaryLight,
                borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: AppConstants.primaryColor,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Best Practice: ThemeData • IndexedStack • Material 3',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppConstants.primaryDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.surfaceColor,
        borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppConstants.textDark,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: AppConstants.textMedium,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppConstants.textLight,
        ),
      ),
    );
  }
}