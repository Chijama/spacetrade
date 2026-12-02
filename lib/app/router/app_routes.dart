/// Route paths in one place, so screens never hard-code strings.
abstract final class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const signup = '/signup';
  static const login = '/login';
  static const dashboard = '/dashboard';

  // TapTag transfer flow.
  static const send = '/send';
  static const sendRecipient = '/send/recipient';
  static const sendAmount = '/send/amount';
  static const sendPin = '/send/pin';
  static const sendResult = '/send/result';
}
