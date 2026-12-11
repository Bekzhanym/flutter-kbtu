import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kbtu_canteen/core/api/api_client.dart';
import 'package:kbtu_canteen/core/storage/secure_store.dart';

Future<Map<String, String>> _sent({SecureStore? store}) async {
  late Map<String, String> headers;
  final api = ApiClient(
    MockClient((r) async {
      headers = r.headers;
      return http.Response('[]', 200);
    }),
    host: 'x.mockapi.io',
    store: store,
  );
  await api.get('/orders');
  return headers;
}

void main() {
  test('a stored token → Authorization: Bearer …', () async {
    FlutterSecureStorage.setMockInitialValues({'token': 'tok_42'});
    expect(
      (await _sent(store: SecureStore()))['Authorization'],
      'Bearer tok_42',
    );
  });

  test('no token stored → no Authorization header', () async {
    FlutterSecureStorage.setMockInitialValues({});
    expect(
      (await _sent(store: SecureStore())).containsKey('Authorization'),
      isFalse,
    );
  });

  test('a client without a store never sends a token', () async {
    FlutterSecureStorage.setMockInitialValues({'token': 'tok_42'});
    expect((await _sent()).containsKey('Authorization'), isFalse);
  });
}
