package com.bartkepl.partdb_scanner

import android.util.Base64
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.KeyStore
import javax.net.ssl.TrustManagerFactory
import javax.net.ssl.X509TrustManager

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SYSTEM_CA_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getTrustedCertificates" -> {
                        try {
                            result.success(trustedCertificates())
                        } catch (e: Exception) {
                            result.error("TRUST_STORE_ERROR", e.message, null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    /**
     * Packages the roots trusted by Android as PEM strings. TrustManagerFactory
     * reads the platform store (AndroidCAStore), which also contains CAs
     * installed by the user or an MDM/enterprise profile — exactly the ones
     * dart:io does not know about. Dart adds these to its own trust store.
     */
    private fun trustedCertificates(): List<String> {
        val factory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm())
        factory.init(null as KeyStore?)

        val certificates = mutableListOf<String>()
        for (manager in factory.trustManagers) {
            if (manager is X509TrustManager) {
                for (certificate in manager.acceptedIssuers) {
                    certificates.add(toPem(certificate.encoded))
                }
            }
        }
        return certificates
    }

    private fun toPem(der: ByteArray): String {
        val base64 = Base64.encodeToString(der, Base64.NO_WRAP)
        return buildString {
            append("-----BEGIN CERTIFICATE-----\n")
            var offset = 0
            while (offset < base64.length) {
                val end = minOf(offset + 64, base64.length)
                append(base64, offset, end)
                append('\n')
                offset = end
            }
            append("-----END CERTIFICATE-----\n")
        }
    }

    companion object {
        private const val SYSTEM_CA_CHANNEL = "com.bartkepl.partdb_scanner/system_ca"
    }
}
