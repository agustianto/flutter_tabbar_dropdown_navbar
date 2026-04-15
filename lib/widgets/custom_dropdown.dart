import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../models/country_model.dart';

class CustomDropdown extends StatefulWidget {
  const CustomDropdown({super.key});

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  String? _selectedCountry;
  final List<Country> _countries = Country.countries;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ===== DROPDOWN MENU (Material 3) - REKOMENDASI =====
        DropdownMenu<String>(
          width: MediaQuery.of(context).size.width - 64,
          label: const Text('Pilih Negara'),
          hintText: 'Ketik atau pilih negara',
          enableSearch: true,
          requestFocusOnTap: true,
          helperText: 'Pilih negara asal Anda',
          initialSelection: _selectedCountry,
          textStyle: const TextStyle(
            color: AppConstants.textDark,
            fontSize: 14,
          ),
          menuStyle: MenuStyle(
            backgroundColor: WidgetStateProperty.all(AppConstants.surfaceColor),
            elevation: WidgetStateProperty.all(8),
            maximumSize: WidgetStateProperty.all(
              const Size.fromHeight(300),
            ),
          ),
          dropdownMenuEntries: _countries.map((country) {
            return DropdownMenuEntry<String>(
              value: country.code,
              label: '${country.flag}  ${country.name}',
              leadingIcon: const Icon(
                Icons.flag_outlined,
                size: 18,
              ),
              style: ButtonStyle(
                textStyle: WidgetStateProperty.all(
                  const TextStyle(fontSize: 14),
                ),
              ),
            );
          }).toList(),
          onSelected: (String? newValue) {
            setState(() {
              _selectedCountry = newValue;
            });
            
            if (newValue != null) {
              final selected = _countries.firstWhere((c) => c.code == newValue);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Dipilih: ${selected.flag} ${selected.name}'),
                  duration: const Duration(seconds: 2),
                  backgroundColor: AppConstants.successColor,
                ),
              );
            }
          },
        ),
        
        const SizedBox(height: 16),
        
        // Tampilkan nilai yang dipilih
        if (_selectedCountry != null) ...[
          Container(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            decoration: BoxDecoration(
              color: AppConstants.successLight, 
              borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
              border: Border.all(color: AppConstants.successColor),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.check_circle,
                  color: AppConstants.successColor,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text(
                  'Terpilih: ${_countries.firstWhere((c) => c.code == _selectedCountry).flag} '
                  '${_countries.firstWhere((c) => c.code == _selectedCountry).name}',
                  style: TextStyle(
                    color: AppConstants.successColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
        
        const SizedBox(height: 24),
        
        // ===== DROPDOWN BUTTON (Material 2) - LEGACY =====
        const Text(
          'DropdownButton (Legacy - Material 2)',
          style: TextStyle(
            fontSize: 12,
            color: AppConstants.textLight,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppConstants.textLight.withValues(alpha: 0.3)),
            borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          ),
          child: DropdownButton<String>(
            value: _selectedCountry,
            hint: const Text('Pilih Negara (Legacy)'),
            isExpanded: true,
            underline: const SizedBox(),
            items: _countries.map((country) {
              return DropdownMenuItem<String>(
                value: country.code,
                child: Text('${country.flag}  ${country.name}'),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                _selectedCountry = newValue;
              });
            },
          ),
        ),
      ],
    );
  }
}

// Contoh Dropdown dengan Form Validation
class DropdownWithValidation extends StatefulWidget {
  const DropdownWithValidation({super.key});

  @override
  State<DropdownWithValidation> createState() => _DropdownWithValidationState();
}

class _DropdownWithValidationState extends State<DropdownWithValidation> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedCountry;
  final List<Country> _countries = Country.countries;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          DropdownMenu<String>(
            width: double.infinity,
            label: const Text('Pilih Negara'),
            hintText: 'Wajib diisi',
            enableSearch: true,
            errorText: _selectedCountry == null ? 'Negara harus dipilih' : null,
            dropdownMenuEntries: _countries.map((country) {
              return DropdownMenuEntry<String>(
                value: country.code,
                label: '${country.flag}  ${country.name}',
              );
            }).toList(),
            onSelected: (String? newValue) {
              setState(() {
                _selectedCountry = newValue;
              });
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              if (_selectedCountry != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Form valid!'),
                    backgroundColor: AppConstants.successColor,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Pilih negara terlebih dahulu!'),
                    backgroundColor: AppConstants.errorColor,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
              minimumSize: const Size(double.infinity, 48),
            ),
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}