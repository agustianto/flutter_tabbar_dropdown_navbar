class Country {
  final String code;
  final String name;
  final String flag;

  const Country({
    required this.code,
    required this.name,
    required this.flag,
  });

  static const List<Country> countries = [
    Country(code: 'ID', name: 'Indonesia', flag: '🇮🇩'),
    Country(code: 'MY', name: 'Malaysia', flag: '🇲🇾'),
    Country(code: 'SG', name: 'Singapura', flag: '🇸🇬'),
    Country(code: 'TH', name: 'Thailand', flag: '🇹🇭'),
    Country(code: 'VN', name: 'Vietnam', flag: '🇻🇳'),
    Country(code: 'PH', name: 'Filipina', flag: '🇵🇭'),
    Country(code: 'US', name: 'Amerika Serikat', flag: '🇺🇸'),
    Country(code: 'JP', name: 'Jepang', flag: '🇯🇵'),
    Country(code: 'KR', name: 'Korea Selatan', flag: '🇰🇷'),
    Country(code: 'AU', name: 'Australia', flag: '🇦🇺'),
  ];
}