import 'country_model.dart';

/// Countries offered in Sign Up (Nationality + phone code). Egypt first,
/// then the most common visitor countries.
const List<CountryModel> kCountries = [
  CountryModel(code: 'EG', name: 'Egypt', dialCode: '+20', flag: '🇪🇬'),
  CountryModel(code: 'DE', name: 'Germany', dialCode: '+49', flag: '🇩🇪'),
  CountryModel(
    code: 'GB',
    name: 'United Kingdom',
    dialCode: '+44',
    flag: '🇬🇧',
  ),
  CountryModel(code: 'US', name: 'United States', dialCode: '+1', flag: '🇺🇸'),
  CountryModel(code: 'FR', name: 'France', dialCode: '+33', flag: '🇫🇷'),
  CountryModel(code: 'IT', name: 'Italy', dialCode: '+39', flag: '🇮🇹'),
  CountryModel(code: 'ES', name: 'Spain', dialCode: '+34', flag: '🇪🇸'),
  CountryModel(code: 'NL', name: 'Netherlands', dialCode: '+31', flag: '🇳🇱'),
  CountryModel(code: 'RU', name: 'Russia', dialCode: '+7', flag: '🇷🇺'),
  CountryModel(
    code: 'SA',
    name: 'Saudi Arabia',
    dialCode: '+966',
    flag: '🇸🇦',
  ),
  CountryModel(
    code: 'AE',
    name: 'United Arab Emirates',
    dialCode: '+971',
    flag: '🇦🇪',
  ),
  CountryModel(code: 'CN', name: 'China', dialCode: '+86', flag: '🇨🇳'),
  CountryModel(code: 'JP', name: 'Japan', dialCode: '+81', flag: '🇯🇵'),
  CountryModel(code: 'IN', name: 'India', dialCode: '+91', flag: '🇮🇳'),
  CountryModel(code: 'CA', name: 'Canada', dialCode: '+1', flag: '🇨🇦'),
  CountryModel(code: 'AU', name: 'Australia', dialCode: '+61', flag: '🇦🇺'),
  CountryModel(code: 'BR', name: 'Brazil', dialCode: '+55', flag: '🇧🇷'),
];
