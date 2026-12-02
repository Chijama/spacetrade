/// Currencies the app holds wallets in. Pure Dart: flags and other visuals
/// are mapped in the presentation layer.
enum Currency {
  ngn(code: 'NGN', displayName: 'Nigerian Naira', symbol: '₦'),
  usd(code: 'USD', displayName: 'United States Dollar', symbol: r'$'),
  gbp(code: 'GBP', displayName: 'Great Britain Pound', symbol: '£'),
  eur(code: 'EUR', displayName: 'Euro', symbol: '€'),
  kes(code: 'KES', displayName: 'Kenyan Shillings', symbol: 'KSh');

  const Currency({
    required this.code,
    required this.displayName,
    required this.symbol,
  });

  /// ISO 4217 code, e.g. NGN.
  final String code;
  final String displayName;
  final String symbol;
}
