import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/io_client.dart';
import 'package:partdb_scanner/services/system_http_client.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('com.bartkepl.partdb_scanner/system_ca');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('adds Android trust anchors to the HTTP client', () async {
    var calls = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      calls++;
      expect(call.method, 'getTrustedCertificates');
      // Invalid entries must be skipped rather than aborting client creation.
      return ['not a certificate'];
    });

    final client = await SystemHttpClient.create();

    expect(calls, 1);
    expect(SystemHttpClient.receivedCertificateCount, 1);
    expect(client, isA<IOClient>());
    client.close();
  });

  test('falls back to the default client without a platform channel', () async {
    final client = await SystemHttpClient.create();
    expect(SystemHttpClient.lastError, isNotNull);
    expect(client, isA<IOClient>());
    client.close();
  });
}
