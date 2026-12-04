package com.bartkepl.partdb_scanner

import android.util.Base64
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.security.KeyStore
import java.security.MessageDigest
import java.security.cert.CertificateFactory
import java.security.cert.X509Certificate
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
     * Packages every root Android can trust as PEM strings.
     *
     * Three sources are merged because no single one covers all devices:
     *  - TrustManagerFactory (AndroidCAStore: system + user/MDM CAs),
     *  - AndroidCAStore directly (some OEM builds hide user aliases from the
     *    trust manager, but the KeyStore itself lists them),
     *  - the filesystem stores. Android 14 uses the updatable Conscrypt APEX
     *    directory and ignores extra certs copied to /system on some ROMs;
     *    reading both lets a CA installed with a Magisk/system module work.
     */
    private fun trustedCertificates(): List<String> {
        val certificates = LinkedHashMap<String, String>()
        val digest = MessageDigest.getInstance("SHA-256")

        fun add(certificate: X509Certificate) {
            try {
                val der = certificate.encoded
                val id = Base64.encodeToString(digest.digest(der), Base64.NO_WRAP)
                if (!certificates.containsKey(id)) {
                    certificates[id] = toPem(der)
                }
            } catch (_: Exception) {
                // Ignore a single malformed certificate.
            }
        }

        try {
            val factory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm())
            factory.init(null as KeyStore?)
            for (manager in factory.trustManagers) {
                if (manager is X509TrustManager) {
                    for (certificate in manager.acceptedIssuers) add(certificate)
                }
            }
        } catch (_: Exception) {
        }

        try {
            val store = KeyStore.getInstance("AndroidCAStore")
            store.load(null, null)
            val aliases = store.aliases()
            while (aliases.hasMoreElements()) {
                val certificate = store.getCertificate(aliases.nextElement())
                if (certificate is X509Certificate) add(certificate)
            }
        } catch (_: Exception) {
        }

        try {
            val certificateFactory = CertificateFactory.getInstance("X.509")
            val certificateDirs = listOf(
                "/system/etc/security/cacerts",
                "/apex/com.android.conscrypt/cacerts",
                "/apex/com.android.conscrypt/cacerts_updated",
                "/data/misc/keychain/cacerts-added",
            )
            for (dir in certificateDirs) {
                val files = File(dir).listFiles() ?: continue
                for (file in files) {
                    try {
                        file.inputStream().use { input ->
                            val certificate = certificateFactory.generateCertificate(input)
                            if (certificate is X509Certificate) add(certificate)
                        }
                    } catch (_: Exception) {
                        // Not a certificate file or not readable on this device.
                    }
                }
            }
        } catch (_: Exception) {
        }

        return certificates.values.toList()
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
