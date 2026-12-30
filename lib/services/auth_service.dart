import 'package:oidc/oidc.dart';
import 'package:oidc_default_store/oidc_default_store.dart';

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  static const String clientId =
      'd3d57002-1e5d-4fe5-a72a-58f261db3976';

  static const String discoveryUrl =
      'https://87593350-6d69-4565-b265-cff974f22234.ciamlogin.com/'
      '87593350-6d69-4565-b265-cff974f22234/'
      'v2.0/.well-known/openid-configuration';

  static const String redirectUrl =
    'https://ashy-bush-049eebf0f.6.azurestaticapps.net/redirect.html';
    
  static const String apiScope =
      'api://c3043dfa-9de2-41c9-b949-eebfc770c3c5/'
      'access_as_user';

  late final OidcUserManager manager;

  bool _initialised = false;

  Future<void> initialise() async {
    if (_initialised) return;

    manager = OidcUserManager.lazy(
      discoveryDocumentUri: Uri.parse(discoveryUrl),

      clientCredentials:
          const OidcClientAuthentication.none(
        clientId: clientId,
      ),

      store: OidcDefaultStore(),

      settings: OidcUserManagerSettings(
        redirectUri: Uri.parse(redirectUrl),

        scope: const [
          'openid',
          'profile',
          'email',
          'offline_access',
          apiScope,
        ],
      ),
    );

    await manager.init();

    _initialised = true;
  }

  bool get isAuthenticated =>
      _initialised && manager.currentUser != null;

  Future<void> signIn() async {
    await initialise();

    await manager.loginAuthorizationCodeFlow();
  }

  Future<void> signOut() async {
    await initialise();

    await manager.logout();
  }

  Future<String?> getAccessToken() async {
    await initialise();

    return manager.getAccessToken();
  }
}