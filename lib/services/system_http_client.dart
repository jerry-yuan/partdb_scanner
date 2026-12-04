import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

/// Builds an [http.Client] whose TLS trust store also contains the CA
/// certificates managed by Android.
///
/// Dart's [HttpClient] verifies TLS against the roots compiled into the
/// Flutter engine and does not consult Android's certificate store. A private
/// CA installed on the device — by the user, an MDM or an enterprise profile —
/// is therefore rejected even though the Android system trusts it. Part-DB
/// servers are commonly hosted with exactly such a certificate.
///
/// The Android side exposes the platform's trusted root certificates over a
/// method channel; they are added to Dart's default roots, so normal chain and
/// hostname validation remains enabled.
class SystemHttpClient {
  SystemHttpClient._();

  static const MethodChannel _channel =
      MethodChannel('com.bartkepl.partdb_scanner/system_ca');

  /// Diagnostics for the configuration screen while private CA support is
  /// being verified on a device.
  static int receivedCertificateCount = 0;
  static int trustedCertificateCount = 0;
  static String? lastError;
  static X509Certificate? lastRejectedCertificate;

  static String get diagnostic {
    final base = lastError != null
        ? 'System CA: $lastError'
        : 'System CA: $trustedCertificateCount/$receivedCertificateCount added';
    final rejected = lastRejectedCertificate;
    return rejected == null ? base : '$base\nRejected issuer: ${rejected.issuer}';
  }

  /// Returns a client that trusts Dart's built-in roots plus Android's.
  ///
  /// Falls back to the plain client when the platform channel is unavailable
  /// (e.g. tests or a non-Android host) or the trust store cannot be read.
  static Future<http.Client> create() async {
    receivedCertificateCount = 0;
    trustedCertificateCount = 0;
    lastError = null;
    lastRejectedCertificate = null;
    try {
      final context = SecurityContext(withTrustedRoots: true);
      final certificates =
          await _channel.invokeListMethod<String>('getTrustedCertificates') ??
              const <String>[];
      receivedCertificateCount = certificates.length;

      for (final pem in certificates) {
        try {
          context.setTrustedCertificatesBytes(utf8.encode(pem));
          trustedCertificateCount++;
        } catch (_) {
          // A certificate already present in Dart's bundle or otherwise
          // rejected: skip it rather than losing the remaining Android roots.
        }
      }
      final httpClient = HttpClient(context: context)
        ..badCertificateCallback = (certificate, host, port) {
          // Keep the rejected leaf for diagnostics; returning false preserves
          // the normal handshake failure and hostname/chain validation.
          lastRejectedCertificate = certificate;
          return false;
        };
      return IOClient(httpClient);
    } catch (e) {
      // MissingPluginException/PlatformException or an unavailable trust
      // store: keep the default client and its compiled-in roots.
      lastError = e.toString();
      return http.Client();
    }
  }
}
