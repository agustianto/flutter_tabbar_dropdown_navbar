import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/custom_dropdown.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pencarian'),
      ),
      body: Container(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari sesuatu...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: AppConstants.surfaceColor,
              ),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            const Text(
              'Pilih Negara',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppConstants.textDark,
              ),
            ),
            const SizedBox(height: 8),
            const CustomDropdown(),
            const SizedBox(height: AppConstants.defaultPadding),
            const Text(
              'Filter Populer',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppConstants.textDark,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildFilterChip('Terbaru'),
                _buildFilterChip('Terpopuler'),
                _buildFilterChip('Harga Terendah'),
                _buildFilterChip('Harga Tertinggi'),
                _buildFilterChip('Rating Tertinggi'),
              ],
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.defaultPadding,
                vertical: AppConstants.smallPadding,
              ),
              decoration: BoxDecoration(
                color: AppConstants.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 16,
                    color: AppConstants.primaryColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Ditemukan 24 hasil pencarian',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppConstants.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return FilterChip(
      label: Text(label),
      onSelected: (bool selected) {},
      backgroundColor: AppConstants.surfaceColor,
      selectedColor: AppConstants.primaryColor.withValues(alpha: 0.2),
      checkmarkColor: AppConstants.primaryColor,
      side: BorderSide(color: AppConstants.textLight.withValues(alpha: 0.3)),
    );
  }
}