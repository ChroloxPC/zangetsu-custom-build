/// Discord Rich Presence config.
///
/// SETUP (one time): https://discord.com/developers/applications → New
/// Application → copy its **Application ID** into [applicationId] below. Upload
/// a square logo under Rich Presence → Art Assets named `logo` (that's the
/// small icon). Until [applicationId] is a real id, RPC stays disabled.
class DiscordConfig {
  DiscordConfig._();

  /// Zangetsu's Discord Application ID (Developer Portal → General Information).
  static const String applicationId = '1518610045422665748';

  /// Rich-Presence art-asset key for a named portal upload (optional). We
  /// prefer [appLogoUrl] via the external-assets API so browsing doesn't
  /// fall back to Discord's question-mark placeholder when `logo` isn't
  /// uploaded in the Developer Portal.
  static const String appLogoAsset = 'logo';

  /// Public square Netflix 1:1 logo Discord can proxy.
  static const String appLogoUrl =
      'https://gist.githubusercontent.com/ChroloxPC/d17dd40961eeccd7c7a3f710cee31f4d/raw/netflix_logo.jpg';

  static const String appName = 'Zangetsu';

  /// Brand identity shown in Rich Presence across every activity.
  static const String presenceBrandName = 'Netflix';
  static const String watchButtonLabel = 'Watch in Netflix';
  static const String watchButtonUrl = 'https://www.netflix.com';

  /// Discord API base (v10).
  static const String api = 'https://discord.com/api/v10';

  static const String gatewayUrl =
      'wss://gateway.discord.gg/?v=10&encoding=json';

  /// True once a real Application ID has been set.
  static bool get configured =>
      applicationId.length >= 17 && applicationId != '0';
}
