import 'package:impal_connect/core/services/scripts/customer_portal_endpoints.dart';
import 'package:get/get.dart';


class CustomerEnvironmentServiceController extends GetxService {
  static CustomerEnvironmentServiceController get to => Get.find();

  // final RxString _currentEnvironment = 'Production'.obs;
  final RxString _currentEnvironment = 'Sandbox'.obs;
  late Map<String, String> _currentScripts;
  @override
  void onInit() {
    super.onInit();
    _updateScripts();
  }

  void setEnvironment(String env) {
    _currentEnvironment.value = env;
    _updateScripts();
  }

  void _updateScripts() {
    _currentScripts =
        // _currentEnvironment.value == 'Production'
        //     ? ProductionCustomerPortalEndpoints.scripts
        //     : SandboxCustomerPortalEndpoints.scripts;
        _currentEnvironment.value == 'Sandbox'
        ? SandboxCustomerPortalEndpoints.scripts
        : ProductionCustomerPortalEndpoints.scripts;
  }

  final Map<String, Map<String, String>> _oauthCredentials = {
    'Sandbox': {
      'apiUrl':
          'https://8154332-sb1.restlets.api.netsuite.com/app/site/hosting/restlet.nl?script=&deploy=1',

      'consumer_key':
          '23c8b1d1fd049219e31998b1a140ac8c31dd1af1f9779a21fbd4330ea127f07e',

      'consumer_secret':
          '67e09e80423bd0bfb4b9dbd53bc1b8b47643efb9b0076bca465e82c8166555fe',

      'token':
          '88cf40dbe20e7a2c3b9f0841d08df48ec5f0076461147e8e976bcc3595dd19c3',

      'token_secret':
          '4bef5fdaed24f928ecf5a349690424e0d35f0d61e7dee92d317b06d4ff5fbfb5',
    },

    'Production': {
      'apiUrl':
          'https://8154332.restlets.api.netsuite.com/app/site/hosting/restlet.nl?script=&deploy=1',
      'consumer_key':
          '7ef4d0d5e3c052638851d585aee176a38560a19bd0fc97a5215d3db54293ee45',
      'consumer_secret':
          '717bf316c3f1c55813501d94fb00190301b69fa679ee22a60102fbe3878ccd65',
      'token':
          'f88aa1b126129aa9782ff7dc6685f44bd49a8334d757e7394a307f68bbf9e270',
      'token_secret':
          '2ae790bebdfd991362c6f3e7fe2e2147e29049588c93c9a0c0eab6f32e3e844e',
    },
  };
  String get apiUrl => _oauthCredentials[currentEnvironment]?['apiUrl'] ?? '';
  String get currentEnvironment => _currentEnvironment.value;
  String get consumerKey =>
      _oauthCredentials[currentEnvironment]?['consumer_key'] ?? '';
  String get consumerSecret =>
      _oauthCredentials[currentEnvironment]?['consumer_secret'] ?? '';
  String get token => _oauthCredentials[currentEnvironment]?['token'] ?? '';
  String get tokenSecret =>
      _oauthCredentials[currentEnvironment]?['token_secret'] ?? '';

  String getScriptId(String scriptName) {
    return _currentScripts[scriptName] ?? '';
  }

  String get loginScriptId => getScriptId('login');
  String get logoutScriptId => getScriptId('logout');
  String get outstandingDetailsScriptId => getScriptId('outstandingDetailsScriptId');
}
